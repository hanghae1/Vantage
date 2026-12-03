import SwiftUI
import AppKit
import CryptoKit
import Combine

// MARK: - 1. 디스크 + 메모리 이미지 캐시 (오프라인/학교 와이파이 대응)
actor ImageDiskCache {
    static let shared = ImageDiskCache()

    private let memoryCache = NSCache<NSString, NSData>()
    private let cacheDir: URL
    private let session: URLSession

    init() {
        let caches = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask).first!
        self.cacheDir = caches.appendingPathComponent("DraftImageCache", isDirectory: true)
        try? FileManager.default.createDirectory(at: cacheDir, withIntermediateDirectories: true)

        let config = URLSessionConfiguration.default
        config.timeoutIntervalForRequest = 8
        config.timeoutIntervalForResource = 15
        self.session = URLSession(configuration: config)
        self.memoryCache.countLimit = 400
    }

    private func fileURL(for url: URL) -> URL {
        let hash = SHA256.hash(data: Data(url.absoluteString.utf8))
            .map { String(format: "%02x", $0) }
            .joined()
        return cacheDir.appendingPathComponent(hash)
    }

    func imageData(for url: URL) async -> Data? {
        let key = url.absoluteString as NSString

        // 1) 메모리 캐시 확인
        if let cached = memoryCache.object(forKey: key) {
            return cached as Data
        }

        // 2) 맥 로컬 디스크 캐시 확인 (오프라인에서도 즉시 반환)
        let path = fileURL(for: url)
        if let diskData = try? Data(contentsOf: path) {
            memoryCache.setObject(diskData as NSData, forKey: key)
            return diskData
        }

        // 3) 네트워크 다운로드 후 디스크에 영구 저장
        do {
            let (data, response) = try await session.data(from: url)
            guard let http = response as? HTTPURLResponse, (200...299).contains(http.statusCode),
                  !data.isEmpty else { return nil }
            memoryCache.setObject(data as NSData, forKey: key)
            try? data.write(to: path, options: .atomic)
            return data
        } catch {
            return nil
        }
    }

    /// 집 와이파이에서 173명 초상화를 백그라운드로 미리 디스크에 저장
    func prefetch(urls: [URL]) async {
        await withTaskGroup(of: Void.self) { group in
            for url in urls {
                group.addTask {
                    _ = await self.imageData(for: url)
                }
            }
        }
    }
}

// MARK: - 2. 기존 AsyncImage를 대체하는 캐시 이미지 뷰
struct CachedAsyncImage<Content: View, Placeholder: View>: View {
    let url: URL?
    @ViewBuilder let content: (Image) -> Content
    @ViewBuilder let placeholder: () -> Placeholder

    @State private var loadedImage: NSImage?

    var body: some View {
        Group {
            if let nsImage = loadedImage {
                content(Image(nsImage: nsImage))
            } else {
                placeholder()
            }
        }
        .task(id: url) {
            guard let url else {
                loadedImage = nil
                return
            }
            if let data = await ImageDiskCache.shared.imageData(for: url),
               let image = NSImage(data: data) {
                loadedImage = image
            }
        }
    }
}

// MARK: - 3. 패치 버전 · 신챔프 감지 · 원격 matchups.json 동기화 매니저
struct RiotChampionSummary: Codable, Identifiable {
    let id: String       // 영문 ID (예: "Mel", "Ambessa")
    let name: String     // 한글 이름 (예: "멜", "암베사")
    let title: String
    let tags: [String]
}

private struct RiotChampionListResponse: Codable {
    let data: [String: RiotChampionSummary]
}

@MainActor
final class PatchSyncManager: ObservableObject {
    static let shared = PatchSyncManager()

    enum SyncState: Equatable {
        case idle
        case syncing
        case synced
        case offline
    }

    // 나중에 GitHub Raw URL을 여기에 넣으면 재빌드 없이 공략 JSON 자동 업데이트됨
    // 예: "https://raw.githubusercontent.com/아이디/저장소/main/matchups.json"
    var remoteMatchupsURLString: String = "https://raw.githubusercontent.com/hanghae1/draft-patch-data/main/matchups.json"

    @Published private(set) var ddragonVersion: String
    @Published private(set) var detectedNewChampions: [RiotChampionSummary] = []
    @Published private(set) var syncState: SyncState = .idle
    @Published private(set) var lastUpdated: Date?

    private let versionKey = "saved_ddragon_version"
    private let supportDir: URL

    var liveMatchupsURL: URL {
        supportDir.appendingPathComponent("matchups_live.json")
    }

    private var cachedRiotChampsURL: URL {
        supportDir.appendingPathComponent("riot_champions_ko.json")
    }

    /// UI 헤더용 패치 표기 (예: "16.23.1" -> "Patch 26.23")
    var displayPatch: String {
        let parts = ddragonVersion.split(separator: ".")
        guard parts.count >= 2, let major = Int(parts[0]) else {
            return "Patch \(ddragonVersion)"
        }
        let seasonMajor = major < 20 ? major + 10 : major
        return "Patch \(seasonMajor).\(parts[1])"
    }

    private init() {
        self.ddragonVersion = UserDefaults.standard.string(forKey: versionKey) ?? "16.23.1"
        let appSupport = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask).first!
        self.supportDir = appSupport.appendingPathComponent("CraftPatchData", isDirectory: true)
        try? FileManager.default.createDirectory(at: supportDir, withIntermediateDirectories: true)
    }

    /// 앱 시작 시 또는 새로고침 버튼 클릭 시 호출
    func syncAll(existingEnglishNames: Set<String>) async {
        syncState = .syncing
        var reachedNetwork = false

        // 1) 최신 패치 버전 확인
        if let latest = await fetchLatestVersion() {
            reachedNetwork = true
            if latest != ddragonVersion {
                ddragonVersion = latest
                UserDefaults.standard.set(latest, forKey: versionKey)
            }
        }

        // 2) 라이엇 전체 챔피언 목록 대조 → 신챔프 자동 감지
        if let riotChamps = await fetchRiotChampions(version: ddragonVersion) {
            reachedNetwork = true
            let lowerExisting = Set(existingEnglishNames.map { $0.lowercased() })
            detectedNewChampions = riotChamps
                .filter { !lowerExisting.contains($0.id.lowercased()) }
                .sorted { $0.name < $1.name }
        }

        // 3) 원격 matchups.json 동기화 (URL이 설정되어 있을 때만)
        if await syncRemoteMatchups() {
            reachedNetwork = true
        }

        if reachedNetwork {
            lastUpdated = Date()
            syncState = .synced
        } else {
            syncState = .offline
        }
    }

    /// 원격 캐시 우선 -> 없으면 앱 번들의 기본 matchups.json 반환
    func loadBestMatchupsData() -> Data? {
        if let liveData = try? Data(contentsOf: liveMatchupsURL) {
            return liveData
        }
        if let bundleURL = Bundle.main.url(forResource: "matchups", withExtension: "json"),
           let bundleData = try? Data(contentsOf: bundleURL) {
            return bundleData
        }
        return nil
    }

    /// 백그라운드에서 전 챔피언 초상화를 로컬 디스크에 미리 캐싱
    func prefetchAllPortraits(englishNames: [String]) {
        let ver = ddragonVersion
        let urls = englishNames.compactMap {
            URL(string: "https://ddragon.leagueoflegends.com/cdn/\(ver)/img/champion/\($0).png")
        }
        Task.detached(priority: .utility) {
            await ImageDiskCache.shared.prefetch(urls: urls)
        }
    }

    // MARK: - Private Network Helpers

    private func fetchData(from url: URL, timeout: TimeInterval = 8) async -> Data? {
        var req = URLRequest(url: url)
        req.timeoutInterval = timeout
        req.cachePolicy = .reloadIgnoringLocalCacheData
        guard let (data, response) = try? await URLSession.shared.data(for: req),
              let http = response as? HTTPURLResponse,
              (200...299).contains(http.statusCode) else {
            return nil
        }
        return data
    }

    private func fetchLatestVersion() async -> String? {
        guard let url = URL(string: "https://ddragon.leagueoflegends.com/api/versions.json"),
              let data = await fetchData(from: url),
              let versions = try? JSONDecoder().decode([String].self, from: data) else {
            return nil
        }
        return versions.first
    }

    private func fetchRiotChampions(version: String) async -> [RiotChampionSummary]? {
        let urlString = "https://ddragon.leagueoflegends.com/cdn/\(version)/data/ko_KR/champion.json"
        if let url = URL(string: urlString),
           let data = await fetchData(from: url, timeout: 10),
           let decoded = try? JSONDecoder().decode(RiotChampionListResponse.self, from: data) {
            try? data.write(to: cachedRiotChampsURL, options: .atomic)
            return Array(decoded.data.values)
        }
        // 오프라인이면 마지막 저장본 사용
        if let cached = try? Data(contentsOf: cachedRiotChampsURL),
           let decoded = try? JSONDecoder().decode(RiotChampionListResponse.self, from: cached) {
            return Array(decoded.data.values)
        }
        return nil
    }

    private func syncRemoteMatchups() async -> Bool {
        let trimmed = remoteMatchupsURLString.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty, let url = URL(string: trimmed),
              let data = await fetchData(from: url, timeout: 10),
              (try? JSONSerialization.jsonObject(with: data)) != nil else {
            return false
        }
        try? data.write(to: liveMatchupsURL, options: .atomic)
        return true
    }
}
