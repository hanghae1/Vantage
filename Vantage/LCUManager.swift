import Combine
import Foundation
import SwiftUI

enum LCUConnectionState: Equatable {
    case disabled
    case disconnected
    case connected
    case inChampSelect
}

struct LCUDraftSnapshot: Equatable {
    let signature: String
    let myRole: Role?
    let allySlots: [Role: Champion]
    let enemyPicks: [Champion]
    let laneOpponent: Champion?
}

private final class LCULocalhostSessionDelegate: NSObject, URLSessionDelegate {
    func urlSession(
        _ session: URLSession,
        didReceive challenge: URLAuthenticationChallenge,
        completionHandler: @escaping (URLSession.AuthChallengeDisposition, URLCredential?) -> Void
    ) {
        let host = challenge.protectionSpace.host
        if challenge.protectionSpace.authenticationMethod == NSURLAuthenticationMethodServerTrust,
           (host == "127.0.0.1" || host == "localhost"),
           let trust = challenge.protectionSpace.serverTrust {
            completionHandler(.useCredential, URLCredential(trust: trust))
        } else {
            completionHandler(.performDefaultHandling, nil)
        }
    }
}

@MainActor
final class LCUManager: ObservableObject {
    static let shared = LCUManager()

    @Published var state: LCUConnectionState = .disconnected
    @Published var latestSnapshot: LCUDraftSnapshot? = nil
    @Published var isEnabled: Bool {
        didSet {
            UserDefaults.standard.set(isEnabled, forKey: "vantage_lcu_enabled")
            if isEnabled {
                startPolling()
            } else {
                stopPolling()
                state = .disabled
            }
        }
    }

    private var pollTask: Task<Void, Never>? = nil
    private var lastSignature: String = ""
    private var cachedPort: Int? = nil
    private var cachedToken: String? = nil

    private let session: URLSession

    private init() {
        if UserDefaults.standard.object(forKey: "vantage_lcu_enabled") == nil {
            self.isEnabled = true
        } else {
            self.isEnabled = UserDefaults.standard.bool(forKey: "vantage_lcu_enabled")
        }
        let cfg = URLSessionConfiguration.ephemeral
        cfg.timeoutIntervalForRequest = 2.0
        cfg.timeoutIntervalForResource = 3.0
        self.session = URLSession(configuration: cfg, delegate: LCULocalhostSessionDelegate(), delegateQueue: nil)
    }

    func startPolling() {
        guard isEnabled else {
            state = .disabled
            return
        }
        pollTask?.cancel()
        pollTask = Task { [weak self] in
            while !Task.isCancelled {
                guard let self else { break }
                await self.pollOnce()
                try? await Task.sleep(nanoseconds: 1_200_000_000)
            }
        }
    }

    func stopPolling() {
        pollTask?.cancel()
        pollTask = nil
    }

    private func pollOnce() async {
        guard isEnabled else {
            state = .disabled
            return
        }

        guard let creds = await resolveCredentials() else {
            cachedPort = nil
            cachedToken = nil
            if state != .disconnected { state = .disconnected }
            return
        }

        guard let url = URL(string: "https://127.0.0.1:\(creds.port)/lol-champ-select/v1/session") else { return }
        var req = URLRequest(url: url)
        let authRaw = "riot:\(creds.token)"
        if let authData = authRaw.data(using: .utf8) {
            req.setValue("Basic \(authData.base64EncodedString())", forHTTPHeaderField: "Authorization")
        }
        req.setValue("application/json", forHTTPHeaderField: "Accept")

        do {
            let (data, response) = try await session.data(for: req)
            guard let http = response as? HTTPURLResponse else { return }

            if http.statusCode == 200 {
                if state != .inChampSelect { state = .inChampSelect }
                if let snapshot = parseSession(data: data), snapshot.signature != lastSignature {
                    lastSignature = snapshot.signature
                    latestSnapshot = snapshot
                }
            } else if http.statusCode == 404 {
                if state != .connected { state = .connected }
            } else {
                cachedPort = nil
                cachedToken = nil
                if state != .disconnected { state = .disconnected }
            }
        } catch {
            cachedPort = nil
            cachedToken = nil
            if state != .disconnected { state = .disconnected }
        }
    }

    private func resolveCredentials() async -> (port: Int, token: String)? {
        let prevPort = cachedPort
        let prevToken = cachedToken
        let resolved = await Task.detached(priority: .utility) { () -> (Int, String)? in
            let home = FileManager.default.homeDirectoryForCurrentUser.path
            let candidatePaths = [
                "/tmp/vantage_mock_lcu_lockfile",
                "/Applications/League of Legends.app/Contents/LoL/lockfile",
                "\(home)/Applications/League of Legends.app/Contents/LoL/lockfile",
                "/Users/Shared/Riot Games/League of Legends.app/Contents/LoL/lockfile"
            ]

            for path in candidatePaths {
                if let text = try? String(contentsOfFile: path, encoding: .utf8) {
                    let parts = text.trimmingCharacters(in: .whitespacesAndNewlines).split(separator: ":")
                    if parts.count >= 4, let port = Int(parts[2]) {
                        return (port, String(parts[3]))
                    }
                }
            }

            if let port = prevPort, let token = prevToken {
                return (port, token)
            }

            let proc = Process()
            proc.executableURL = URL(fileURLWithPath: "/bin/ps")
            proc.arguments = ["-ax", "-o", "args="]
            let pipe = Pipe()
            proc.standardOutput = pipe
            proc.standardError = FileHandle.nullDevice
            do {
                try proc.run()
                let data = pipe.fileHandleForReading.readDataToEndOfFile()
                proc.waitUntilExit()
                if let output = String(data: data, encoding: .utf8) {
                    for line in output.split(separator: "\n") where line.contains("LeagueClientUx") {
                        let s = String(line)
                        if let portStr = LCUManager.firstMatchStatic(in: s, pattern: "--app-port=(\\d+)"),
                           let token = LCUManager.firstMatchStatic(in: s, pattern: "--remoting-auth-token=([A-Za-z0-9_-]+)"),
                           let port = Int(portStr) {
                            return (port, token)
                        }
                    }
                }
            } catch {
                return nil
            }
            return nil
        }.value

        if let resolved {
            cachedPort = resolved.0
            cachedToken = resolved.1
            return (resolved.0, resolved.1)
        }
        return nil
    }

    private nonisolated static func firstMatchStatic(in text: String, pattern: String) -> String? {
        guard let regex = try? NSRegularExpression(pattern: pattern),
              let match = regex.firstMatch(in: text, range: NSRange(text.startIndex..., in: text)),
              match.numberOfRanges > 1,
              let range = Range(match.range(at: 1), in: text) else {
            return nil
        }
        return String(text[range])
    }

    private func parseSession(data: Data) -> LCUDraftSnapshot? {
        guard let root = try? JSONSerialization.jsonObject(with: data) as? [String: Any] else {
            return nil
        }

        let localCellId = root["localPlayerCellId"] as? Int ?? -1
        let myTeam = root["myTeam"] as? [[String: Any]] ?? []
        let theirTeam = root["theirTeam"] as? [[String: Any]] ?? []
        let actionGroups = root["actions"] as? [[[String: Any]]] ?? []

        var actionPickByCell: [Int: Int] = [:]
        for group in actionGroups {
            for act in group {
                let type = act["type"] as? String ?? ""
                let cellId = act["actorCellId"] as? Int ?? -1
                let cid = act["championId"] as? Int ?? 0
                if type == "pick" && cellId >= 0 && cid > 0 {
                    actionPickByCell[cellId] = cid
                }
            }
        }

        var myRole: Role? = nil
        var allySlots: [Role: Champion] = [:]
        var allyUnassigned: [Champion] = []

        for member in myTeam {
            let cellId = member["cellId"] as? Int ?? -1
            let pos = (member["assignedPosition"] as? String ?? "").lowercased()
            let role = mapPosition(pos)
            if cellId == localCellId, let role {
                myRole = role
            }

            let rawId = (member["championId"] as? Int ?? 0)
            let intentId = (member["championPickIntent"] as? Int ?? 0)
            let actId = actionPickByCell[cellId] ?? 0
            let chosenId = rawId > 0 ? rawId : (actId > 0 ? actId : intentId)

            if let champ = champion(forNumericId: chosenId) {
                if let role, allySlots[role] == nil {
                    allySlots[role] = champ
                } else {
                    allyUnassigned.append(champ)
                }
            }
        }

        for champ in allyUnassigned {
            if let openPref = champ.roles.first(where: { allySlots[$0] == nil }) {
                allySlots[openPref] = champ
            } else if let openAny = Role.allCases.first(where: { allySlots[$0] == nil }) {
                allySlots[openAny] = champ
            }
        }

        var enemyPicks: [Champion] = []
        var laneOpponent: Champion? = nil

        for member in theirTeam {
            let cellId = member["cellId"] as? Int ?? -1
            let pos = (member["assignedPosition"] as? String ?? "").lowercased()
            let role = mapPosition(pos)
            let rawId = (member["championId"] as? Int ?? 0)
            let actId = actionPickByCell[cellId] ?? 0
            let chosenId = rawId > 0 ? rawId : actId

            if let champ = champion(forNumericId: chosenId) {
                if !enemyPicks.contains(where: { $0.id == champ.id }) {
                    enemyPicks.append(champ)
                }
                if let myRole, role == myRole {
                    laneOpponent = champ
                }
            }
        }

        if laneOpponent == nil, let myRole {
            laneOpponent = enemyPicks.first(where: { $0.roles.contains(myRole) })
        }

        let allySig = Role.allCases.map { "\($0):\(allySlots[$0]?.id ?? "-")" }.joined(separator: ",")
        let enemySig = enemyPicks.map(\.id).joined(separator: ",")
        let sig = "\(myRole.map { "\($0)" } ?? "nil")|\(allySig)|\(enemySig)|\(laneOpponent?.id ?? "-")"

        return LCUDraftSnapshot(
            signature: sig,
            myRole: myRole,
            allySlots: allySlots,
            enemyPicks: enemyPicks,
            laneOpponent: laneOpponent
        )
    }

    private func mapPosition(_ pos: String) -> Role? {
        switch pos {
        case "top": return .top
        case "jungle": return .jungle
        case "middle", "mid": return .mid
        case "bottom", "bot", "adc": return .adc
        case "utility", "support", "sup": return .sup
        default: return nil
        }
    }

    private func champion(forNumericId numericId: Int) -> Champion? {
        guard numericId > 0, let appId = Self.ddragonNumericIDToChampID[numericId] else { return nil }
        return ChampionDatabase.all.first(where: { $0.id == appId })
    }

    private static let ddragonNumericIDToChampID: [Int: String] = [
        1: "annie",
        2: "olaf",
        3: "galio",
        4: "twistedfate",
        5: "xinzhao",
        6: "urgot",
        7: "leblanc",
        8: "vladimir",
        9: "fiddlesticks",
        10: "kayle",
        11: "masteryi",
        12: "alistar",
        13: "ryze",
        14: "sion",
        15: "sivir",
        16: "soraka",
        17: "teemo",
        18: "tristana",
        19: "warwick",
        20: "nunu",
        21: "missfortune",
        22: "ashe",
        23: "tryndamere",
        24: "jax",
        25: "morgana",
        26: "zilean",
        27: "singed",
        28: "evelynn",
        29: "twitch",
        30: "karthus",
        31: "chogath",
        32: "amumu",
        33: "rammus",
        34: "anivia",
        35: "shaco",
        36: "drmundo",
        37: "sona",
        38: "kassadin",
        39: "irelia",
        40: "janna",
        41: "gangplank",
        42: "corki",
        43: "karma",
        44: "taric",
        45: "veigar",
        48: "trundle",
        50: "swain",
        51: "caitlyn",
        53: "blitzcrank",
        54: "malphite",
        55: "katarina",
        56: "nocturne",
        57: "maokai",
        58: "renekton",
        59: "jarvaniv",
        60: "elise",
        61: "orianna",
        62: "wukong",
        63: "brand",
        64: "leesin",
        67: "vayne",
        68: "rumble",
        69: "cassiopeia",
        72: "skarner",
        74: "heimerdinger",
        75: "nasus",
        76: "nidalee",
        77: "udyr",
        78: "poppy",
        79: "gragas",
        80: "pantheon",
        81: "ezreal",
        82: "mordekaiser",
        83: "yorick",
        84: "akali",
        85: "kennen",
        86: "garen",
        89: "leona",
        90: "malzahar",
        91: "talon",
        92: "riven",
        96: "kogmaw",
        98: "shen",
        99: "lux",
        101: "xerath",
        102: "shyvana",
        103: "ahri",
        104: "graves",
        105: "fizz",
        106: "volibear",
        107: "rengar",
        110: "varus",
        111: "nautilus",
        112: "viktor",
        113: "sejuani",
        114: "fiora",
        115: "ziggs",
        117: "lulu",
        119: "draven",
        120: "hecarim",
        121: "khazix",
        122: "darius",
        126: "jayce",
        127: "lissandra",
        131: "diana",
        133: "quinn",
        134: "syndra",
        136: "aurelionsol",
        141: "kayn",
        142: "zoe",
        143: "zyra",
        145: "kaisa",
        147: "seraphine",
        150: "gnar",
        154: "zac",
        157: "yasuo",
        161: "velkoz",
        163: "taliyah",
        164: "camille",
        166: "akshan",
        200: "belveth",
        201: "braum",
        202: "jhin",
        203: "kindred",
        221: "zeri",
        222: "jinx",
        223: "tahmkench",
        233: "briar",
        234: "viego",
        235: "senna",
        236: "lucian",
        238: "zed",
        240: "kled",
        245: "ekko",
        246: "qiyana",
        254: "vi",
        266: "aatrox",
        267: "nami",
        268: "azir",
        350: "yuumi",
        360: "samira",
        412: "thresh",
        420: "illaoi",
        421: "reksai",
        427: "ivern",
        429: "kalista",
        432: "bard",
        497: "rakan",
        498: "xayah",
        516: "ornn",
        517: "sylas",
        518: "neeko",
        523: "aphelios",
        526: "rell",
        555: "pyke",
        711: "vex",
        777: "yone",
        799: "ambessa",
        800: "mel",
        804: "yunara",
        805: "locke",
        875: "sett",
        876: "lillia",
        887: "gwen",
        888: "renata",
        893: "aurora",
        895: "nilah",
        897: "ksante",
        901: "smolder",
        902: "milio",
        904: "zaahen",
        910: "hwei",
        950: "naafiri",
    ]
}
