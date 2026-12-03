import SwiftUI
import Combine

// ============================================================================
// MARK: - 1. 데이터 모델 및 검색 유틸리티
// ============================================================================

enum DraftTab: String, CaseIterable, Identifiable {
    case laneCounter = "라인전 카운터"
    case teamDraft = "팀 조합 설계"
    case matchupAnalysis = "매치업 분석"
    var id: String { rawValue }

    var sfSymbol: String {
        switch self {
        case .laneCounter: return "bolt.horizontal.fill"
        case .teamDraft: return "square.stack.3d.up.fill"
        case .matchupAnalysis: return "chart.bar.xaxis"
        }
    }
}

enum Role: String, CaseIterable, Identifiable, Hashable {
    case top = "탑"
    case jungle = "정글"
    case mid = "미드"
    case adc = "원딜"
    case sup = "서폿"

    var id: String { rawValue }

    var sfSymbol: String {
        switch self {
        case .top: return "shield.lefthalf.filled"
        case .jungle: return "leaf.fill"
        case .mid: return "bolt.fill"
        case .adc: return "scope"
        case .sup: return "cross.case.fill"
        }
    }
}

enum CompTag: String, Hashable {
    case frontline = "앞라인"
    case bruiser = "브루저"
    case assassin = "암살"
    case burst = "폭딜"
    case hypercarry = "후반 캐리"
    case engage = "이니시"
    case peel = "아군 보호"
    case pick = "변수 창출"
}

struct CoreBuild: Hashable {
    let keystoneRune: String
    let runeTree: String
    let coreItems: [String]
    let boots: String
    let spells: [String]
    let skillMasterOrder: [String]
}

struct Champion: Identifiable, Hashable {
    let id: String
    let name: String
    let englishName: String
    let initial: String
    let accentHex: UInt
    let roles: [Role]
    let tier: String
    let baseScore: Double
    let tags: Set<CompTag>
    let build: CoreBuild
    let counters: [String: Double]
    let synergies: [String: Double]
    let specificMatchupNotes: [String: String]
    let tips: [String]

    var accentColor: Color { Color(hex: accentHex) }

    static func == (lhs: Champion, rhs: Champion) -> Bool { lhs.id == rhs.id }
    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}

/// 한글 · 영문 · 초성 검색 및 가나다순 정렬 유틸리티
enum ChampionSearchHelper {
    private static let koLocale = Locale(identifier: "ko_KR")
    private static let chosung: [Character] = [
        "ㄱ", "ㄲ", "ㄴ", "ㄷ", "ㄸ", "ㄹ", "ㅁ", "ㅂ", "ㅃ",
        "ㅅ", "ㅆ", "ㅇ", "ㅈ", "ㅉ", "ㅊ", "ㅋ", "ㅌ", "ㅍ", "ㅎ"
    ]
    private static let chosungSet = Set(chosung)

    static func matches(_ champion: Champion, query: String) -> Bool {
        if GameDataL10n.matchesChinese(championID: champion.id, query: query) { return true }
        let q = normalize(query)
        guard !q.isEmpty else { return true }
        return bestRank(for: champion, normalizedQuery: q) != nil
    }

    static func filter(_ champions: [Champion], query: String) -> [Champion] {
        let q = normalize(query)
        guard !q.isEmpty else {
            return champions.sorted { compareKorean($0.name, $1.name) }
        }

        return champions
            .compactMap { champ -> (champion: Champion, rank: Int)? in
                guard let rank = bestRank(for: champ, normalizedQuery: q) else { return nil }
                return (champ, rank)
            }
            .sorted { lhs, rhs in
                if lhs.rank != rhs.rank { return lhs.rank < rhs.rank }
                return compareKorean(lhs.champion.name, rhs.champion.name)
            }
            .map(\.champion)
    }

    private static func compareKorean(_ lhs: String, _ rhs: String) -> Bool {
        lhs.compare(rhs, locale: koLocale) == .orderedAscending
    }

    private static func normalize(_ text: String) -> String {
        text.precomposedStringWithCanonicalMapping
            .replacingOccurrences(of: " ", with: "")
            .lowercased()
    }

    private static func bestRank(for champion: Champion, normalizedQuery: String) -> Int? {
        let kr = matchRank(query: normalizedQuery, target: normalize(champion.name))
        let en = matchRank(query: normalizedQuery, target: normalize(champion.englishName))
        let id = matchRank(query: normalizedQuery, target: normalize(champion.id))
        return [kr, en, id].compactMap { $0 }.min()
    }

    private static func matchRank(query: String, target: String) -> Int? {
        let qChars = Array(query)
        let tChars = Array(target)
        guard !qChars.isEmpty, qChars.count <= tChars.count else { return nil }

        for start in 0...(tChars.count - qChars.count) {
            var matched = true
            for i in 0..<qChars.count {
                let isLast = (i == qChars.count - 1)
                if !charMatches(queryChar: qChars[i], targetChar: tChars[start + i], isLastQueryChar: isLast) {
                    matched = false
                    break
                }
            }
            if matched { return start == 0 ? 0 : 1 }
        }
        return nil
    }

    private static func charMatches(queryChar: Character, targetChar: Character, isLastQueryChar: Bool) -> Bool {
        if queryChar == targetChar { return true }
        if chosungSet.contains(queryChar) {
            return extractChosungChar(from: targetChar) == queryChar
        }
        if isLastQueryChar,
           let q = decompose(queryChar),
           let t = decompose(targetChar),
           q.jong == 0 {
            return q.cho == t.cho && q.jung == t.jung
        }
        return false
    }

    private static func extractChosungChar(from char: Character) -> Character? {
        guard let parts = decompose(char) else { return nil }
        return chosung[parts.cho]
    }

    private static func decompose(_ char: Character) -> (cho: Int, jung: Int, jong: Int)? {
        guard let scalar = char.unicodeScalars.first?.value,
              (0xAC00...0xD7A3).contains(scalar) else {
            return nil
        }
        let idx = Int(scalar - 0xAC00)
        return (cho: idx / 588, jung: (idx % 588) / 28, jong: idx % 28)
    }
}

// ============================================================================
// MARK: - 1.4. 매치업 전용 공략 JSON 로더 (matchups.json)
// ============================================================================

struct MatchupOverride: Codable, Hashable {
    let enemyId: String
    let counterId: String
    let keystoneRune: String
    let runeTree: String
    let coreItems: [String]
    let boots: String
    let spells: [String]
    let earlyComponent: String?
    let tip: String
    var tipEn: String? = nil
    var tipZh: String? = nil

    func localizedTip(_ lang: AppLanguage = .current) -> String {
        switch lang {
        case .ko:
            return tip
        case .en:
            if let en = tipEn, !en.isEmpty { return en }
            return tip
        case .zhHans:
            if let zh = tipZh, !zh.isEmpty { return zh }
            return tip
        }
    }
}

enum MatchupDatabase {
    private final class Store: @unchecked Sendable {
        private let lock = NSLock()
        private var cache: [String: MatchupOverride]

        init() {
            self.cache = Self.loadFromDisk()
        }

        func find(_ key: String) -> MatchupOverride? {
            lock.lock()
            defer { lock.unlock() }
            return cache[key]
        }

        func reload() {
            let fresh = Self.loadFromDisk()
            lock.lock()
            cache = fresh
            lock.unlock()
        }

        private static func loadFromDisk() -> [String: MatchupOverride] {
            let appSupport = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask).first
            let liveURL = appSupport?.appendingPathComponent("CraftPatchData/matchups_live.json")
            let bundleData = Bundle.main.url(forResource: "matchups", withExtension: "json").flatMap { try? Data(contentsOf: $0) }
            let liveData = liveURL.flatMap { try? Data(contentsOf: $0) }

            let bundleList = bundleData.flatMap { try? JSONDecoder().decode([MatchupOverride].self, from: $0) } ?? []
            let liveList = liveData.flatMap { try? JSONDecoder().decode([MatchupOverride].self, from: $0) } ?? []

            var merged: [String: MatchupOverride] = [:]
            for item in bundleList {
                merged["\(item.enemyId):\(item.counterId)"] = item
            }
            let liveHasI18n = liveList.contains { ($0.tipEn?.isEmpty == false) }
            if !liveList.isEmpty && (liveList.count >= bundleList.count || liveHasI18n) {
                for item in liveList {
                    let key = "\(item.enemyId):\(item.counterId)"
                    if item.tipEn != nil || merged[key]?.tipEn == nil {
                        merged[key] = item
                    }
                }
            }
            return merged
        }
    }

    private static let store = Store()

    static func reload() {
        store.reload()
    }

    static func find(enemyId: String, counterId: String) -> MatchupOverride? {
        store.find("\(enemyId):\(counterId)")
    }
}

// ============================================================================
// MARK: - 1.5. 상대 맞춤형 빌드 & 조합 분석 엔진
// ============================================================================

struct AdaptiveBuild: Hashable {
    let keystoneRune: String
    let runeTree: String
    let coreItems: [String]
    let swappedItemIndex: Int?
    let boots: String
    let bootsSwapped: Bool
    let spells: [String]
    let earlyComponent: String?
    let spellSuggestion: String?
    let situationalTags: [String]
    let generatedTip: String?
    let isCustomMatchup: Bool
}

struct TeamCompProfile {
    let adCount: Int
    let apCount: Int
    let tankCount: Int
    let engageCount: Int
    let peelCount: Int
    let assassinCount: Int
    let healScore: Int
    let ccCount: Int
    let coveredRoles: Set<Role>
    let missingRoles: [Role]
    let allyBadges: [(text: String, tint: Color)]
    let enemyBadges: [(text: String, tint: Color)]
}

enum AdaptiveBuildEngine {
    private enum Archetype {
        case pureTank, apBruiser, adBruiser, apCarry, adAssassin, adc, tankSup, enchanterSup
    }

    private static let majorHealIDs: Set<String> = [
        "aatrox", "illaoi", "vladimir", "sylas", "volibear", "fiora", "gwen", "kayn",
        "drmundo", "olaf", "zaahen", "nasus", "warwick", "zac", "briar", "soraka", "swain"
    ]
    private static let moderateHealIDs: Set<String> = [
        "darius", "maokai", "yorick", "draven", "samira", "nami", "milio", "irelia",
        "gangplank", "seraphine", "yuumi", "taric", "senna", "tryndamere", "trundle",
        "hecarim", "nilah", "nunu", "udyr", "belveth", "fiddlesticks", "sona"
    ]
    private static let suppressionIDs: Set<String> = [
        "malzahar", "warwick", "skarner"
    ]
    private static let heavyCCIDs: Set<String> = [
        "lissandra", "leona", "nautilus", "alistar", "rell", "maokai", "sejuani",
        "thresh", "twistedfate", "lux", "vex", "ashe", "varus", "vi", "galio",
        "braum", "rakan", "blitzcrank", "pantheon", "poppy", "ornn", "bard",
        "amumu", "morgana", "seraphine", "sion", "chogath", "mel",
        "veigar", "anivia", "taric", "kennen", "fiddlesticks", "zac", "rammus",
        "nunu", "skarner", "annie", "neeko", "qiyana", "sona", "swain", "zoe", "zyra", "zilean"
    ]
    private static let shieldHeavyIDs: Set<String> = [
        "lulu", "karma", "janna", "milio", "sett", "tahmkench",
        "mordekaiser", "shen", "riven", "ambessa", "yone", "yasuo", "lux", "orianna", "viktor",
        "seraphine", "morgana", "sion", "yuumi", "taric", "senna", "ivern",
        "diana", "udyr", "skarner", "urgot", "sona", "annie", "nilah"
    ]
    private static let autoAttackerIDs: Set<String> = [
        "yasuo", "yone", "irelia", "jax", "fiora", "vayne", "jinx", "caitlyn",
        "draven", "tristana", "aphelios", "zeri", "ashe", "kaisa", "kindred", "viego", "xayah",
        "yunara", "masteryi", "olaf", "kalista", "kayle", "senna", "tryndamere", "trundle",
        "warwick", "nilah", "belveth", "briar", "kogmaw", "quinn", "akshan", "corki", "twitch"
    ]
    private static let splitPusherIDs: Set<String> = [
        "yorick", "fiora", "jax", "camille", "irelia", "gwen", "illaoi", "heimerdinger", "tristana",
        "sion", "drmundo", "nasus", "kayle", "tryndamere", "trundle", "urgot", "kled", "singed", "ziggs"
    ]
    private static let antiDashIDs: Set<String> = [
        "poppy", "taliyah", "cassiopeia", "vex", "singed"
    ]
    private static let pureTankIDs: Set<String> = [
        "ornn", "malphite", "ksante", "shen", "poppy", "tahmkench",
        "sejuani", "maokai", "galio", "sion", "chogath", "drmundo", "amumu",
        "zac", "rammus", "nunu", "skarner"
    ]
    private static let apBruiserIDs: Set<String> = [
        "mordekaiser", "gwen", "rumble", "gragas", "sylas", "vladimir", "lillia", "volibear",
        "diana", "udyr", "shyvana", "singed", "swain"
    ]
    private static let adAssassinIDs: Set<String> = [
        "zed", "talon", "khazix", "pyke", "jayce", "naafiri",
        "shaco", "rengar", "quinn", "qiyana"
    ]
    private static let adcIDs: Set<String> = [
        "jinx", "kaisa", "ezreal", "caitlyn", "jhin", "lucian", "xayah", "ashe",
        "vayne", "varus", "sivir", "missfortune", "draven", "aphelios", "zeri",
        "samira", "tristana", "graves", "kindred", "yunara",
        "kalista", "senna", "smolder", "nilah", "kogmaw", "akshan", "corki", "twitch"
    ]
    private static let tankSupIDs: Set<String> = [
        "thresh", "nautilus", "leona", "blitzcrank", "rakan", "braum", "alistar", "rell", "taric"
    ]
    private static let enchanterSupIDs: Set<String> = [
        "lulu", "nami", "karma", "milio", "renata", "janna", "bard", "seraphine", "morgana",
        "yuumi", "soraka", "zilean", "ivern", "sona"
    ]
    private static let tankShredderIDs: Set<String> = [
        "vayne", "kogmaw", "fiora", "gwen", "trundle", "lillia", "brand", "velkoz",
        "masteryi", "varus", "cassiopeia", "camille", "mordekaiser", "kayn",
        "aurelionsol", "smolder", "udyr", "illaoi", "redkayn"
    ]
    private static let antiPhysicalIDs: Set<String> = [
        "malphite", "rammus", "ornn", "ksante", "taric", "braum", "poppy", "shen", "jax", "nilah"
    ]
    private static let antiMagicIDs: Set<String> = [
        "galio", "kassadin", "drmundo", "ornn", "maokai", "chogath", "olaf", "morgana"
    ]

    private static func archetype(of champ: Champion) -> Archetype {
        if adcIDs.contains(champ.id) { return .adc }
        if tankSupIDs.contains(champ.id) { return .tankSup }
        if enchanterSupIDs.contains(champ.id) { return .enchanterSup }
        if pureTankIDs.contains(champ.id) { return .pureTank }
        if apBruiserIDs.contains(champ.id) { return .apBruiser }
        if adAssassinIDs.contains(champ.id) { return .adAssassin }
        if isMagicDamage(champ) { return .apCarry }
        return .adBruiser
    }

    static func isMagicDamage(_ champ: Champion) -> Bool {
        if adcIDs.contains(champ.id) { return false }
        if apBruiserIDs.contains(champ.id) || enchanterSupIDs.contains(champ.id) { return true }
        if ["galio", "maokai", "malphite", "blitzcrank", "leona", "nautilus", "alistar", "amumu", "chogath", "teemo", "zac", "rammus", "nunu", "kayle", "anivia", "veigar", "neeko"].contains(champ.id) {
            return true
        }
        if champ.build.boots.contains("마법사의 신발") { return true }
        let apKeywords = [
            "루덴", "리안드리", "라바돈", "리치베인", "어둠불꽃", "악의",
            "대천사", "그림자불꽃", "폭풍 쇄도", "로켓 벨트", "우주의 추진력"
        ]
        return champ.build.coreItems.contains { item in
            apKeywords.contains { item.contains($0) }
        }
    }

    static func isDurableFrontline(_ champ: Champion) -> Bool {
        let type = archetype(of: champ)
        return type == .pureTank || type == .tankSup ||
            ["mordekaiser", "volibear", "illaoi"].contains(champ.id)
    }

    static func isTankShredder(_ champ: Champion) -> Bool { tankShredderIDs.contains(champ.id) }
    static func isAntiPhysical(_ champ: Champion) -> Bool { antiPhysicalIDs.contains(champ.id) }
    static func isAntiMagic(_ champ: Champion) -> Bool { antiMagicIDs.contains(champ.id) }
    static func isAntiDash(_ champ: Champion) -> Bool { antiDashIDs.contains(champ.id) }

    static func analyzeTeam(_ champions: [Champion]) -> TeamCompProfile {
        let apCount = champions.filter { isMagicDamage($0) }.count
        let adCount = champions.count - apCount
        let tankCount = champions.filter { isDurableFrontline($0) }.count
        let engageCount = champions.filter { $0.tags.contains(.engage) }.count
        let peelCount = champions.filter { $0.tags.contains(.peel) }.count
        let assassinCount = champions.filter { $0.tags.contains(.assassin) }.count
        let ccCount = champions.filter { heavyCCIDs.contains($0.id) }.count
        let healScore = champions.reduce(0) { total, champ in
            total + (majorHealIDs.contains(champ.id) ? 2 : (moderateHealIDs.contains(champ.id) ? 1 : 0))
        }
        let tags = Set(champions.flatMap(\.tags))

        var covered = Set<Role>()
        for champ in champions.sorted(by: { $0.roles.count < $1.roles.count }) {
            if let openRole = champ.roles.first(where: { !covered.contains($0) }) {
                covered.insert(openRole)
            } else if let primary = champ.roles.first {
                covered.insert(primary)
            }
        }
        let missing = Role.allCases.filter { !covered.contains($0) }

        var allyBadges: [(String, Color)] = []
        var enemyBadges: [(String, Color)] = []

        if !champions.isEmpty {
            allyBadges.append(("AD \(adCount) · AP \(apCount)", .secondary))
            enemyBadges.append(("AD \(adCount) · AP \(apCount)", .secondary))

            if champions.count >= 3 && apCount == 0 {
                allyBadges.append((L10n.t("올 AD 주의", "Full AD Risk", "全 AD 警告"), .orange))
                enemyBadges.append((L10n.t("올 AD 조합", "Full AD Comp", "全 AD 阵容"), .orange))
            } else if champions.count >= 3 && adCount == 0 {
                allyBadges.append((L10n.t("올 AP 주의", "Full AP Risk", "全 AP 警告"), .purple))
                enemyBadges.append((L10n.t("올 AP 조합", "Full AP Comp", "全 AP 阵容"), .purple))
            }

            if champions.count >= 2 && tankCount == 0 && !tags.contains(.frontline) {
                allyBadges.append((L10n.t("앞라인 부족", "No Frontline", "缺乏前排"), .red))
            }
            if champions.count >= 2 && engageCount == 0 {
                allyBadges.append((L10n.t("이니시 부족", "Low Engage", "缺乏开团"), .orange))
            }
            if champions.count >= 3 && !tags.contains(.hypercarry) && !tags.contains(.burst) {
                allyBadges.append((L10n.t("화력 부족", "Low Damage", "输出不足"), .orange))
            }

            if tankCount >= 2 { enemyBadges.append((L10n.t("탱커 다수", "Heavy Tanks", "多坦阵容"), .blue)) }
            if healScore >= 3 { enemyBadges.append((L10n.t("회복 높음", "Heavy Healing", "高回复阵容"), .green)) }
            if assassinCount >= 2 || (engageCount >= 2 && assassinCount >= 1) {
                enemyBadges.append((L10n.t("돌진·암살 조합", "Dive / Assassin", "突进刺客阵容"), .red))
            }
            if ccCount >= 3 { enemyBadges.append((L10n.t("CC 과다", "Heavy CC", "多控阵容"), .orange)) }
        }

        return TeamCompProfile(
            adCount: adCount,
            apCount: apCount,
            tankCount: tankCount,
            engageCount: engageCount,
            peelCount: peelCount,
            assassinCount: assassinCount,
            healScore: healScore,
            ccCount: ccCount,
            coveredRoles: covered,
            missingRoles: missing,
            allyBadges: allyBadges,
            enemyBadges: enemyBadges
        )
    }

    static func teamPlayTips(allies: [Champion], enemies: [Champion]) -> [String] {
        guard allies.count + enemies.count >= 2 else { return [] }

        let ally = analyzeTeam(allies)
        let enemy = analyzeTeam(enemies)
        let allyTags = Set(allies.flatMap(\.tags))
        var tips: [String] = []

        if ally.engageCount >= 2 {
            tips.append(L10n.t("우리 팀 이니시가 강하니 오브젝트 타이밍에 먼저 시야를 잡고 과감하게 한타를 여세요.", "Your comp has strong hard engage. Secure objective vision early and force decisive teamfights.", "我方开团能力很强，提前布控资源视野并果断先手开团。"))
        } else if allyTags.contains(.hypercarry) && ally.peelCount >= 1 {
            tips.append(L10n.t("후반 캐리력이 높은 조합이니 무리한 교전보다 원딜을 지키며 받아치는 한타를 설계하세요.", "Your comp outscales late. Avoid forced skirmishes and play front-to-back protecting your carry.", "我方后期大核强势，避免无谓接团，围绕保护后排打反手团战。"))
        } else if allies.contains(where: { splitPusherIDs.contains($0.id) }) {
            tips.append(L10n.t("사이드 운영 강점이 크니 1-3-1 구도로 상대 인원을 분산시키며 오브젝트를 챙기세요.", "Leverage your sidelane pressure with 1-3-1 splits to pull enemies apart before objectives.", "发挥边线单带优势，通过 1-3-1 分推拉扯敌方阵型再控资源。"))
        } else if ally.assassinCount >= 2 {
            tips.append(L10n.t("정면 5:5 한타보다 시야를 지우고 잘라먹기로 수적 우위를 먼저 만드세요.", "Deny vision and look for picks to create numbers advantages instead of forcing straight 5v5s.", "与其正面 5v5 硬碰硬，不如排空视野抓单制造人数优势。"))
        }

        if enemies.count >= 3 && enemy.apCount == 0 {
            tips.append(L10n.t("상대가 올 AD 조합이니 앞라인과 브루저 모두 방어력 아이템을 빠르게 올리면 한타가 크게 유리합니다.", "Enemy is full AD. Rush armor items on frontline and bruisers to dominate mid-game teamfights.", "敌方为全 AD 阵容，前排和战士尽早补护甲装即可在团战中占据绝对优势。"))
        } else if enemies.count >= 3 && enemy.adCount == 0 {
            tips.append(L10n.t("상대가 올 AP 조합이니 헤르메스의 발걸음과 마법 저항력 코어를 우선 챙기세요.", "Enemy is full AP. Prioritize Mercury\'s Treads and early MR cores to neutralize their burst.", "敌方为全 AP 阵容，优先做出水银之靴和魔抗核心装来化解爆发。"))
        } else if enemy.assassinCount >= 2 || (enemy.engageCount >= 2 && enemy.assassinCount >= 1) {
            tips.append(L10n.t("상대 돌진·암살 화력이 매섭습니다. 아군 딜러 옆에서 CC기를 아껴두었다가 진입을 받아치세요.", "Enemy dive and burst are lethal. Hold CC near your carries to shut down their engage.", "敌方突进刺杀火力凶猛，留好控制技能守在后排身旁打反手。"))
        } else if enemy.healScore >= 3 {
            tips.append(L10n.t("상대 회복량이 높으니 팀 차원에서 치감 하위템을 빠르게 챙기고 한 명씩 점사해 끊어내세요.", "Enemy has heavy sustain. Grab early anti-heal components and focus targets down one by one.", "敌方回复量极高，全队尽早补重伤小件并集火逐个击破。"))
        } else if enemy.tankCount >= 2 {
            tips.append(L10n.t("상대 앞라인이 단단하니 무리하게 뒷라인을 노리기보다 관통 템을 갖춰 앞라인부터 녹이세요.", "Enemy frontline is very tanky. Build penetration early and shred front-to-back instead of over-diving.", "敌方前排极肉，不要强行切后排，尽早补穿透装从前排逐个融化。"))
        }

        if allies.count >= 3 && ally.tankCount == 0 && !allyTags.contains(.frontline) {
            tips.append(L10n.t("우리 팀 앞라인이 부족하니 좁은 정글 통로 싸움을 피하고 넓은 공간에서 거리 조절로 싸우세요.", "Your team lacks frontline. Avoid tight jungle chokes and kite out fights in open lanes.", "我方缺乏前排，避开狭窄野区地形，在开阔地带拉开距离拉扯输出。"))
        } else if allies.count >= 3 && ally.apCount == 0 {
            tips.append(L10n.t("우리 팀이 올 AD라 상대 방어력 효율이 높습니다. 방어구 관통 아이템 타이밍을 앞당기세요.", "Your team is full AD so enemies will stack armor. Accelerate your armor penetration spike.", "我方为全 AD 阵容，敌方护甲收益极高，务必提前做出穿甲装。"))
        }

        return Array(tips.prefix(3))
    }

    static func generate(for champ: Champion, against enemies: [Champion], preferredRole: Role? = nil) -> AdaptiveBuild {
        guard !enemies.isEmpty else {
            return AdaptiveBuild(
                keystoneRune: champ.build.keystoneRune,
                runeTree: champ.build.runeTree,
                coreItems: champ.build.coreItems,
                swappedItemIndex: nil,
                boots: champ.build.boots,
                bootsSwapped: false,
                spells: champ.build.spells,
                earlyComponent: nil,
                spellSuggestion: nil,
                situationalTags: [],
                generatedTip: nil,
                isCustomMatchup: false
            )
        }

        let primaryEnemy: Champion = {
            if let preferredRole,
               let sameRoleEnemy = enemies.first(where: { $0.roles.contains(preferredRole) }) {
                return sameRoleEnemy
            }
            return enemies.first(where: { enemy in
                !Set(champ.roles).isDisjoint(with: Set(enemy.roles))
            }) ?? enemies[0]
        }()

        if let custom = MatchupDatabase.find(enemyId: primaryEnemy.id, counterId: champ.id) {
            return AdaptiveBuild(
                keystoneRune: custom.keystoneRune,
                runeTree: custom.runeTree,
                coreItems: custom.coreItems,
                swappedItemIndex: nil,
                boots: custom.boots,
                bootsSwapped: custom.boots != champ.build.boots,
                spells: custom.spells,
                earlyComponent: custom.earlyComponent,
                spellSuggestion: nil,
                situationalTags: [L10n.t("전용 공략", "Matchup Guide", "专属攻略")],
                generatedTip: enemies.count > 1 ? L10n.t("\(primaryEnemy.localizedName()) 상대: \(custom.localizedTip())", "vs \(primaryEnemy.localizedName()): \(custom.localizedTip())", "对线\(primaryEnemy.localizedName())：\(custom.localizedTip())") : custom.localizedTip(),
                isCustomMatchup: true
            )
        }

        let me = archetype(of: champ)
        var items = champ.build.coreItems
        var swappedItemIndex: Int? = nil
        var boots = champ.build.boots
        var bootsSwapped = false
        var earlyComponent: String? = nil
        var spellSuggestion: String? = nil
        var tags: [String] = []

        let apCount = enemies.filter { isMagicDamage($0) }.count
        let adCount = enemies.count - apCount
        let healScore = enemies.reduce(0) { total, e in
            total + (majorHealIDs.contains(e.id) ? 2 : (moderateHealIDs.contains(e.id) ? 1 : 0))
        }
        let tankCount = enemies.filter { isDurableFrontline($0) }.count
        let ccCount = enemies.filter { heavyCCIDs.contains($0.id) }.count
        let hasSuppression = enemies.contains { suppressionIDs.contains($0.id) }
        let autoCount = enemies.filter { autoAttackerIDs.contains($0.id) }.count
        let assassinCount = enemies.filter { $0.tags.contains(.assassin) }.count
        let shieldCount = enemies.filter { shieldHeavyIDs.contains($0.id) }.count

        let is1v1 = (enemies.count == 1)
        let needsAntiHeal = is1v1 ? (healScore >= 2) : (healScore >= 3)
        let needsPen = is1v1 ? (tankCount >= 1) : (tankCount >= 2)
        let needsAntiAssassin = is1v1 ? (assassinCount >= 1) : (assassinCount >= 2)
        let needsAntiShield = is1v1 ? (shieldCount >= 1) : (shieldCount >= 2)

        if champ.id != "cassiopeia" && champ.id != "yuumi" && me != .adc {
            let canSwapBoots = (me == .pureTank || me == .adBruiser || me == .apBruiser || me == .tankSup)
            if canSwapBoots {
                var targetBoots = boots
                var bootReason: String? = nil

                if (apCount > adCount) || (ccCount >= (is1v1 ? 1 : 2) && apCount >= adCount) {
                    targetBoots = "헤르메스의 발걸음"
                    bootReason = ccCount > 0 ? L10n.t("CC·마저 신발", "Tenacity + MR", "韧性魔抗鞋") : L10n.t("마저 신발", "MR Boots", "魔抗鞋")
                } else if (adCount > apCount && autoCount >= 1) || adCount >= 3 {
                    targetBoots = "판금 장화"
                    bootReason = L10n.t("AD·평타 신발", "Armor Boots", "护甲鞋")
                }

                if targetBoots != boots {
                    boots = targetBoots
                    bootsSwapped = true
                    if let bootReason { tags.append(bootReason) }
                }
            }
        }

        if hasSuppression && (me == .adc || me == .adBruiser || me == .adAssassin) {
            earlyComponent = "수은 장식띠"
            tags.append(L10n.t("제압 해제 필수", "QSS Required", "必出水银解控"))
        } else if needsAntiHeal {
            switch me {
            case .pureTank, .tankSup: earlyComponent = "덤불 조끼"
            case .apCarry, .apBruiser, .enchanterSup: earlyComponent = "망각의 구"
            case .adBruiser, .adAssassin, .adc: earlyComponent = "처형인의 대검"
            }
        } else if is1v1 && apCount == 1 && (me == .adBruiser || me == .adAssassin) && enemies[0].tags.contains(.burst) {
            earlyComponent = "주문포식자"
        } else if is1v1 && autoCount == 1 && (me == .pureTank || me == .tankSup) {
            earlyComponent = "파수꾼의 갑옷"
        } else if needsAntiAssassin && me == .apCarry {
            earlyComponent = "추적자의 팔목 보호대"
        }

        if items.count >= 3 {
            var candidates: [(item: String, tag: String)] = []

            if needsAntiHeal {
                switch me {
                case .pureTank, .tankSup: candidates.append(("가시 갑옷", L10n.t("치감 필수", "Anti-Heal", "必出重伤")))
                case .apCarry, .apBruiser, .enchanterSup: candidates.append(("모렐로노미콘", L10n.t("치감 필수", "Anti-Heal", "必出重伤")))
                case .adc: candidates.append(("필멸자의 운명", L10n.t("치감+방관", "Anti-Heal + Pen", "重伤+穿甲")))
                case .adBruiser, .adAssassin: candidates.append(("화공펑크 사슬검", L10n.t("치감 필수", "Anti-Heal", "必出重伤")))
                }
            }

            if needsPen {
                switch me {
                case .apCarry, .apBruiser: candidates.append(("공허의 지팡이", L10n.t("탱커 마관", "Magic Pen", "法穿打坦")))
                case .adc: candidates.append(("도미닉 경의 인사", L10n.t("탱커 방관", "Armor Pen", "穿甲打坦")))
                case .adBruiser: candidates.append(("칠흑의 양날 도끼", L10n.t("방어력 깎기", "Armor Shred", "破甲削坦")))
                case .adAssassin: candidates.append(("세릴다의 원한", L10n.t("방어구 관통", "Armor Pen", "护甲穿透")))
                case .pureTank, .tankSup, .enchanterSup: break
                }
            }

            if needsAntiAssassin {
                switch me {
                case .apCarry, .apBruiser: candidates.append(("존야의 모래시계", L10n.t("암살 대응 존야", "Anti-Burst Stasis", "金身防刺杀")))
                case .adc: candidates.append(("수호 천사", L10n.t("생존용 수호천사", "Revive Safety", "复活甲保命")))
                case .adBruiser: candidates.append(("죽음의 무도", L10n.t("폭딜 버티기", "Anti-Burst", "防爆发续航")))
                case .adAssassin: candidates.append(("밤의 끝자락", L10n.t("스킬 차단", "Spell Shield", "法术护盾")))
                case .pureTank, .tankSup: candidates.append(("란두인의 예언", L10n.t("폭딜·치명타 억제", "Anti-Crit", "克制暴击")))
                case .enchanterSup: candidates.append(("강철의 솔라리 펜던트", L10n.t("아군 폭딜 보호", "Team Shield", "团队防爆发")))
                }
            }

            if needsAntiShield {
                switch me {
                case .adAssassin, .adBruiser: candidates.append(("독사의 송곳니", L10n.t("보호막 파괴", "Shield Break", "破盾专克")))
                case .apCarry: candidates.append(("그림자불꽃", L10n.t("보호막 대응", "Anti-Shield", "法穿破盾")))
                default: break
                }
            }

            if me == .enchanterSup && ccCount >= (is1v1 ? 1 : 2) {
                candidates.append(("미카엘의 축복", L10n.t("아군 CC 정화", "Ally Cleanse", "帮队友解控")))
            }

            if me == .pureTank && apCount >= (is1v1 ? 1 : 3) {
                candidates.append(("케이닉 루컨", L10n.t("AP 마저 탱킹", "Anti-AP Shield", "魔抗护盾")))
            }

            for candidate in candidates {
                if !items.contains(candidate.item) {
                    items[2] = candidate.item
                    swappedItemIndex = 2
                    tags.append(candidate.tag)
                    break
                }
            }
        }

        if (me == .adc || me == .apCarry) && (ccCount >= (is1v1 ? 1 : 2)) && !hasSuppression {
            if !champ.build.spells.contains("정화") { spellSuggestion = L10n.t("정화 고려", "Consider Cleanse", "建议带净化") }
        } else if (me == .adBruiser || me == .apBruiser) && is1v1 && healScore >= 2 {
            if !champ.build.spells.contains("점화") { spellSuggestion = L10n.t("점화 고려", "Consider Ignite", "建议带点燃") }
        } else if (me == .enchanterSup || me == .tankSup) && assassinCount >= 1 {
            if !champ.build.spells.contains("탈진") { spellSuggestion = L10n.t("탈진 고려", "Consider Exhaust", "建议带虚弱") }
        }

        let tip = buildMatchupTip(
            myChamp: champ,
            myArchetype: me,
            enemies: enemies,
            apCount: apCount,
            adCount: adCount,
            healScore: healScore,
            tankCount: tankCount
        )

        return AdaptiveBuild(
            keystoneRune: champ.build.keystoneRune,
            runeTree: champ.build.runeTree,
            coreItems: items,
            swappedItemIndex: swappedItemIndex,
            boots: boots,
            bootsSwapped: bootsSwapped,
            spells: champ.build.spells,
            earlyComponent: earlyComponent,
            spellSuggestion: spellSuggestion,
            situationalTags: Array(tags.uniqued().prefix(2)),
            generatedTip: tip,
            isCustomMatchup: false
        )
    }

    private static func buildMatchupTip(
        myChamp: Champion,
        myArchetype: Archetype,
        enemies: [Champion],
        apCount: Int,
        adCount: Int,
        healScore: Int,
        tankCount: Int
    ) -> String {
        let primaryEnemy = enemies.first(where: { enemy in
            !Set(myChamp.roles).isDisjoint(with: Set(enemy.roles))
        }) ?? enemies[0]

        if let handWritten = myChamp.specificMatchupNotes[primaryEnemy.id] {
            return enemies.count > 1 ? L10n.t("\(primaryEnemy.localizedName()) 상대: \(handWritten)", "vs \(primaryEnemy.localizedName()): \(handWritten)", "对线\(primaryEnemy.localizedName())：\(handWritten)") : handWritten
        }

        if enemies.count >= 3 {
            if apCount == 0 {
                return L10n.t("상대가 올 AD 조합입니다. 방어력 아이템(판금 장화·가시 갑옷·죽음의 무도) 효율이 극대화됩니다.", "Enemy is full AD. Armor items (Plated Steelcaps, Thornmail, Death\'s Dance) give massive value.", "敌方为全 AD 阵容，护甲装（铁板靴、荆棘之甲、死亡之舞）收益拉满。")
            }
            if adCount == 0 {
                return L10n.t("상대가 올 AP 조합입니다. 헤르메스의 발걸음과 마법 저항력 코어를 빠르게 올리면 한타가 크게 유리합니다.", "Enemy is full AP. Rushing Mercury\'s Treads and MR items swings mid-game fights heavily in your favor.", "敌方为全 AP 阵容，尽早补水银鞋和魔抗核心装可大幅提升团战胜率。")
            }
            if healScore >= 4 {
                return L10n.t("상대 조합의 회복량이 매우 높습니다. 팀 차원에서 치감 하위템을 빠르게 챙기고 짧은 포커싱으로 끊어내세요.", "Enemy healing is very high. Pick up early anti-heal components and burst down priority targets.", "敌方回复量极高，尽早补重伤小件并集火秒杀关键目标。")
            }
            if tankCount >= 3 {
                return L10n.t("상대 앞라인이 매우 단단합니다. 관통 아이템 타이밍을 앞당기고 앞라인부터 녹이는 구도로 한타를 설계하세요.", "Enemy frontline is extremely tanky. Build penetration early and melt fights front-to-back.", "敌方前排坦度极高，提前补穿透装并围绕融化前排打团。")
            }
        }

        switch primaryEnemy.id {
        case "malzahar":
            return L10n.t("말자하의 패시브 주문 방어막을 평타나 짧은 스킬로 먼저 벗긴 뒤 진입하고, 6레벨 이후 제압(R) 대비 수은 장식띠를 고려하세요.", "Pop Malzahar\'s passive spell shield with an auto or poke first, and consider QSS after level 6 for his R suppression.", "先用普攻或短技能破掉马尔扎哈的被动护盾再进场，6级后针对其R压制考虑出水银饰带。")
        case "illaoi":
            return L10n.t("일라오이의 영혼의 시험(E)을 미니언 뒤에서 피하는 것이 핵심입니다. 궁극기(R)를 쓰면 맞딜하지 말고 즉시 빠져나오세요.", "Stand behind minions to dodge Illaoi\'s E. Whenever she casts R, disengage immediately instead of fighting inside tentacles.", "站在小兵后面躲避俄洛伊的E是核心；她一旦开R立刻拉开，切忌硬拼。")
        case "yorick":
            return L10n.t("요릭의 안개 마녀(R)를 먼저 처치하면 전투력이 급감합니다. W 벽을 넘을 이동기를 아끼고 사이드 철거를 막으세요.", "Focus Yorick\'s Maiden (R) first to slash his combat power, and save your dash to escape his W cage.", "优先击杀约里克的迷雾室女(R)可大幅削弱其战力，留位移技能逃离W困墙。")
        case "heimerdinger":
            return L10n.t("하이머딩거의 포탑을 먼저 지워야 딜교가 성립합니다. 정글 갱킹 시 강화 포탑 역관광에 주의하고 E 수류탄을 피하세요.", "Clear Heimerdinger\'s turrets before trading. Watch for his empowered turret turn-around during ganks and dodge E.", "先清掉黑默丁格的炮台再换血；打野来抓时小心强化炮台反杀并躲好E眩晕。")
        case "mordekaiser":
            return L10n.t("모데카이저의 Q 단일 피해가 매우 강력하므로 미니언 옆에서 싸우고, 6레벨 이후 죽음의 세계(R) 1:1 킬각을 조심하세요.", "Fight near minions to avoid Mordekaiser\'s isolated Q bonus damage, and respect his level-6 R duel threshold.", "站在小兵附近规避莫德凯撒的孤立Q额外伤害，6级后提防被R拉进轮回绝境单杀。")
        default:
            break
        }

        if antiDashIDs.contains(primaryEnemy.id) && (myChamp.tags.contains(.assassin) || myChamp.tags.contains(.engage)) {
            return L10n.t("\(primaryEnemy.localizedName())의 이동기 봉쇄 스킬에 진입이 끊기면 치명적입니다. 해당 스킬이 빠진 것을 확인한 뒤 돌진하세요.", "Getting your dash interrupted by \(primaryEnemy.localizedName()) is fatal. Wait until their anti-dash ability is on cooldown before diving.", "突进被\(primaryEnemy.localizedName())的反位移技能打断非常致命，务必等该技能交出后再进场。")
        }
        if majorHealIDs.contains(primaryEnemy.id) {
            return L10n.t("\(primaryEnemy.localizedName())의 흡혈로 장기전이 불리하므로 치감 하위템을 빠르게 챙기고 핵심 스킬이 빠졌을 때 짧게 딜교하세요.", "Extended fights favor \(primaryEnemy.localizedName())\'s sustain. Rush anti-heal and take short trades when key cooldowns are down.", "\(primaryEnemy.localizedName())续航极强不利于持久战，尽早补重伤小件并趁其核心技能真空期打短换血。")
        }
        if splitPusherIDs.contains(primaryEnemy.id) {
            return L10n.t("\(primaryEnemy.localizedName())의 사이드 철거력이 위협적입니다. 웨이브를 먼저 정리해 포탑 압박을 차단하고 합류 턴을 잡으세요.", "\(primaryEnemy.localizedName()) threatens sidelane towers heavily. Clear waves first to deny push and earn roam timing.", "\(primaryEnemy.localizedName())边线拆塔威胁极大，先清兵线化解推塔压力再找支援回合。")
        }
        if primaryEnemy.tags.contains(.assassin) {
            if myArchetype == .apCarry || myArchetype == .adc {
                return L10n.t("\(primaryEnemy.localizedName())의 6레벨 암살 콤보를 경계하세요. 시야 없는 길목을 피하고 생존템·아군 보호 범위 안에서 딜하세요.", "Respect \(primaryEnemy.localizedName())\'s level-6 burst combo. Avoid unwarded paths and stay within defensive peel range.", "提防\(primaryEnemy.localizedName())的6级斩杀爆发，远离无视野草丛并在队友保护范围内输出。")
            }
            return L10n.t("\(primaryEnemy.localizedName())의 진입을 받아치면 맞딜에서 유리합니다. 로밍 시 즉시 미아 핑과 빠른 라인 푸쉬로 응수하세요.", "You win counter-trades when \(primaryEnemy.localizedName()) jumps in. Ping missing immediately and shove waves if they roam.", "反手接\(primaryEnemy.localizedName())的进场换血占优；一旦游走立刻打信号并快速推线止损。")
        }
        if heavyCCIDs.contains(primaryEnemy.id) {
            return L10n.t("\(primaryEnemy.localizedName())의 핵심 CC기를 피하거나 헤르메스·정화로 대응하면 교전 주도권을 쉽게 가져올 수 있습니다.", "Dodge \(primaryEnemy.localizedName())\'s key CC or counter it with Mercury\'s Treads / Cleanse to take full control of skirmishes.", "躲掉\(primaryEnemy.localizedName())的核心控制，或用水银鞋/净化反制即可轻松掌握主动权。")
        }
        if isDurableFrontline(primaryEnemy) {
            return L10n.t("\(primaryEnemy.localizedName()) 상대로 무리한 초반 킬각보다 라인 주도권과 관통 아이템 타이밍을 맞춰 중후반 화력으로 압도하세요.", "Avoid forcing low-odds early kills into \(primaryEnemy.localizedName()). Play for lane priority and outscale with penetration items.", "对线\(primaryEnemy.localizedName())不必强求前期单杀，掌控线权并围绕穿透装发力期在中后期压制。")
        }
        if shieldHeavyIDs.contains(primaryEnemy.id) {
            return L10n.t("\(primaryEnemy.localizedName())의 보호막이 빠진 직후 딜교를 이어가야 체력 교환에서 손해를 보지 않습니다.", "Wait out or bait \(primaryEnemy.localizedName())\'s shield first, then re-engage while it is on cooldown to win trades.", "先骗出或等\(primaryEnemy.localizedName())护盾消失后再继续换血，避免白亏血量。")
        }
        return L10n.t("\(primaryEnemy.localizedName())의 핵심 스킬 쿨타임을 체크하며 \(myChamp.localizedName())의 코어템·궁극기 타이밍에 맞춰 교전을 설계하세요.", "Track \(primaryEnemy.localizedName())\'s key cooldowns and play around \(myChamp.localizedName())\'s core item and ultimate spikes.", "盯紧\(primaryEnemy.localizedName())的核心技能冷却，围绕\(myChamp.localizedName())的核心装与大招发力期组织进攻。")
    }
}

// ============================================================================
// MARK: - 2. 추천 점수 계산 엔진
// ============================================================================

struct RecommendationItem: Identifiable, Hashable {
    let champion: Champion
    let totalScore: Double
    let counterDelta: Double
    let synergyDelta: Double
    let reasons: [String]
    let highlightTip: String?
    let adaptiveBuild: AdaptiveBuild

    var id: String { champion.id }
}

struct BanRecommendation: Identifiable, Hashable {
    let champion: Champion
    let reason: String
    let threatScore: Double

    var id: String { champion.id }
}

enum DraftEngine {
    static func recommendedBans(
        myRole: Role?,
        allies: [Champion],
        enemies: [Champion]
    ) -> [BanRecommendation] {
        guard allies.count >= 2 else { return [] }

        let pickedIDs = Set(allies.map(\.id) + enemies.map(\.id))
        let pool = ChampionDatabase.all.filter { !pickedIDs.contains($0.id) }
        let allyProfile = AdaptiveBuildEngine.analyzeTeam(allies)
        let allyTags = Set(allies.flatMap(\.tags))

        return pool.compactMap { cand -> BanRecommendation? in
            var compScore = 0.0
            var topReason: (priority: Double, text: String)? = nil

            func register(_ priority: Double, _ bonus: Double, _ reason: String) {
                compScore += bonus
                if topReason == nil || priority > topReason!.priority {
                    topReason = (priority, reason)
                }
            }

            if allyProfile.apCount == 0 && AdaptiveBuildEngine.isAntiPhysical(cand) {
                register(5.5, 4.2, L10n.t("올 AD 카운터", "Counters Full AD", "克制全 AD"))
            }
            if allyProfile.adCount == 0 && AdaptiveBuildEngine.isAntiMagic(cand) {
                register(5.5, 4.2, L10n.t("올 AP 카운터", "Counters Full AP", "克制全 AP"))
            }
            if allyProfile.tankCount >= 2 && AdaptiveBuildEngine.isTankShredder(cand) {
                register(4.8, 3.4, L10n.t("앞라인 파쇄", "Tank Shredder", "前排克星"))
            }
            if allyTags.contains(.hypercarry) && allyProfile.peelCount == 0 && cand.tags.contains(.assassin) {
                register(4.2, 2.8, L10n.t("원딜 암살 위험", "Carry Threat", "后排杀手"))
            }
            if (allyProfile.engageCount >= 2 || allyProfile.assassinCount >= 2) && AdaptiveBuildEngine.isAntiDash(cand) {
                register(4.4, 3.0, L10n.t("진입 차단 위험", "Anti-Engage", "反手克制开团"))
            }

            // 특정한 조합용 밴 사유가 없으면 아예 추천하지 않음
            guard let reason = topReason else { return nil }

            // 조합 카운터 후보 중 우리 팀 상성·티어·포지션 적합도로 우선순위 정렬
            var allyCounterBonus = 0.0
            for ally in allies {
                let counter = cand.counters[ally.id] ?? -(ally.counters[cand.id] ?? 0.0)
                if counter > 0 { allyCounterBonus += counter * 0.8 }
            }
            let roleBonus = (myRole.map { cand.roles.contains($0) } == true) ? 0.9 : 0.0
            let tierBonus = (cand.baseScore - 50.0) * 0.35
            let total = compScore + allyCounterBonus + roleBonus + tierBonus

            return BanRecommendation(champion: cand, reason: reason.text, threatScore: total)
        }
        .sorted { lhs, rhs in
            if lhs.threatScore != rhs.threatScore { return lhs.threatScore > rhs.threatScore }
            return lhs.champion.baseScore > rhs.champion.baseScore
        }
        .prefix(3)
        .map { $0 }
    }
    static func laneCounters(
        myRole: Role,
        enemy: Champion?,
        searchText: String
    ) -> [RecommendationItem] {
        let candidates = ChampionDatabase.all.filter { champ in
            guard champ.roles.contains(myRole) else { return false }
            if let enemy, champ.id == enemy.id { return false }
            return ChampionSearchHelper.matches(champ, query: searchText)
        }

        let enemyList = enemy.map { [$0] } ?? []

        return candidates.map { champ in
            var counterScore = 0.0
            var reasons: [String] = []
            var handWrittenTip: String? = nil

            if let enemy {
                let matrixDelta = FullCounterMatrix.delta(for: champ.id, against: enemy.id)
                let fallbackDelta = champ.counters[enemy.id] ?? enemy.counters[champ.id].map { -$0 }
                let direct = matrixDelta ?? fallbackDelta ?? 0.0
                let hasData = (matrixDelta != nil || fallbackDelta != nil)
                counterScore = direct

                if !hasData {
                    reasons.append(L10n.t("표본 부족 · 기본 승률 기준", "Low sample · Base WR", "样本不足 · 按基础胜率"))
                } else if direct >= 2.8 {
                    reasons.append(L10n.t("\(enemy.localizedName()) 하드 카운터", "Hard counter vs \(enemy.localizedName())", "强力克制 \(enemy.localizedName())"))
                } else if direct >= 1.2 {
                    reasons.append(L10n.t("\(enemy.localizedName()) 상성 우위", "Advantage vs \(enemy.localizedName())", "对线压制 \(enemy.localizedName())"))
                } else if direct > 0.3 {
                    reasons.append(L10n.t("소폭 유리한 매치업", "Slight edge in lane", "对线小优"))
                } else if direct <= -2.8 {
                    reasons.append(L10n.t("\(enemy.localizedName())에게 크게 불리", "Rough matchup vs \(enemy.localizedName())", "被 \(enemy.localizedName()) 严重克制"))
                } else if direct <= -1.2 {
                    reasons.append(L10n.t("라인전 불리 · 주의 필요", "Disadvantage · Play safe", "对线劣势 · 需谨慎"))
                } else {
                    reasons.append(L10n.t("손싸움 매치업", "Skill matchup", "均势拼操作"))
                }

                handWrittenTip = champ.specificMatchupNotes[enemy.id]
            } else {
                reasons.append(L10n.t("\(myRole.localizedName()) \(champ.localizedTier(.ko)) 픽", "\(myRole.localizedName()) \(champ.localizedTier(.en)) Pick", "\(myRole.localizedName()) \(champ.localizedTier(.zhHans)) 推荐"))
            }

            let adaptive = AdaptiveBuildEngine.generate(for: champ, against: enemyList)
            let total: Double
            if enemy != nil {
                let baseTerm = (champ.baseScore - 50.0) * 1.5
                let raw = baseTerm + counterScore * 9.0
                total = min(100.0, max(0.0, 50.0 + 50.0 * tanh(raw / 34.0)))
            } else {
                let raw = (champ.baseScore - 50.0) * 9.0
                total = min(100.0, max(0.0, 50.0 + 50.0 * tanh(raw / 35.0)))
            }

            return RecommendationItem(
                champion: champ,
                totalScore: total,
                counterDelta: counterScore,
                synergyDelta: 0,
                reasons: reasons,
                highlightTip: adaptive.isCustomMatchup ? adaptive.generatedTip : (handWrittenTip ?? adaptive.generatedTip),
                adaptiveBuild: adaptive
            )
        }
        .sorted { $0.totalScore > $1.totalScore }
    }

    static func teamRecommendations(
        myRole: Role?,
        allies: [Champion],
        enemies: [Champion],
        searchText: String
    ) -> [RecommendationItem] {
        let pickedIDs = Set(allies.map(\.id) + enemies.map(\.id))

        let candidates = ChampionDatabase.all.filter { champ in
            guard !pickedIDs.contains(champ.id) else { return false }
            if let myRole, !champ.roles.contains(myRole) { return false }
            return ChampionSearchHelper.matches(champ, query: searchText)
        }

        let allyProfile = AdaptiveBuildEngine.analyzeTeam(allies)
        let enemyProfile = AdaptiveBuildEngine.analyzeTeam(enemies)
        let allyTags = Set(allies.flatMap(\.tags))
        let enemyTags = Set(enemies.flatMap(\.tags))

        let laneOpponent: Champion? = myRole.flatMap { role in
            enemies.first(where: { $0.roles.first == role })
            ?? enemies.first(where: { $0.roles.contains(role) })
        }

        return candidates.map { champ in
            var synergyScore = 0.0
            var counterScore = 0.0
            var weightedReasons: [(priority: Double, text: String)] = []
            var bestEnemyNote: String? = nil
            var bestEnemyScore = -Double.infinity

            let champIsAP = AdaptiveBuildEngine.isMagicDamage(champ)

            if myRole == nil && !allies.isEmpty {
                if let fillRole = champ.roles.first(where: { allyProfile.missingRoles.contains($0) }) {
                    let roleBoost = (allyProfile.missingRoles.count <= 2) ? 2.6 : 1.6
                    synergyScore += roleBoost
                    weightedReasons.append((roleBoost + 2.5, L10n.t("빈 포지션(\(fillRole.localizedName())) 보충", "Fills open \(fillRole.localizedName())", "补足空缺位置(\(fillRole.localizedName()))")))
                } else {
                    synergyScore -= 2.8
                    weightedReasons.append((0.5, L10n.t("포지션 중복 주의", "Role overlap", "位置重叠注意")))
                }
            }

            for ally in allies {
                if let explicit = champ.synergies[ally.id] ?? ally.synergies[champ.id] {
                    let delta = explicit - 2.2
                    synergyScore += delta
                    if explicit >= 4.0 {
                        weightedReasons.append((explicit + 1.0, L10n.t("\(ally.localizedName())와 특급 시너지", "Top synergy with \(ally.localizedName())", "与 \(ally.localizedName()) 极佳配合")))
                    } else if explicit >= 3.5 {
                        weightedReasons.append((explicit, L10n.t("\(ally.localizedName())와 좋은 호흡", "Good synergy with \(ally.localizedName())", "与 \(ally.localizedName()) 配合良好")))
                    }
                }
            }

            if !allies.isEmpty {
                if allyProfile.tankCount == 0 && !allyTags.contains(.frontline) && champ.tags.contains(.frontline) {
                    let boost = allies.count >= 2 ? 2.4 : 1.4
                    synergyScore += boost
                    weightedReasons.append((boost + 2.0, L10n.t("부족한 앞라인 보강", "Adds needed frontline", "补足前排坦度")))
                }
                if allyProfile.engageCount == 0 && allies.count >= 2 && champ.tags.contains(.engage) {
                    synergyScore += 1.8
                    weightedReasons.append((3.6, L10n.t("부족한 이니시 확보", "Adds hard engage", "补足先手开团")))
                }
                if allyTags.contains(.hypercarry) && allyProfile.peelCount == 0 && champ.tags.contains(.peel) {
                    synergyScore += 2.2
                    weightedReasons.append((4.1, L10n.t("후반 캐리 보호 최적화", "Protects late hypercarry", "保护后期大核")))
                }
                if allyProfile.engageCount >= 2 && (champ.tags.contains(.hypercarry) || champ.tags.contains(.burst)) {
                    synergyScore += 1.6
                    weightedReasons.append((3.4, L10n.t("이니시 호응 화력 확보", "Strong engage follow-up", "衔接开团补足输出")))
                }

                if allyProfile.adCount >= 2 && allyProfile.apCount == 0 {
                    if champIsAP {
                        let boost = allyProfile.adCount >= 3 ? 3.0 : 1.6
                        synergyScore += boost
                        weightedReasons.append((boost + 2.2, L10n.t("AP 딜 밸런스 보강", "Balances AP damage", "补足 AP 伤害平衡")))
                    } else if allyProfile.adCount >= 3 {
                        synergyScore -= 1.8
                    }
                } else if allyProfile.apCount >= 2 && allyProfile.adCount == 0 {
                    if !champIsAP {
                        let boost = allyProfile.apCount >= 3 ? 3.0 : 1.6
                        synergyScore += boost
                        weightedReasons.append((boost + 2.2, L10n.t("AD 딜 밸런스 보강", "Balances AD damage", "补足 AD 伤害平衡")))
                    } else if allyProfile.apCount >= 3 {
                        synergyScore -= 1.8
                    }
                }
            }

            for enemy in enemies {
                let rawCounter = FullCounterMatrix.delta(for: champ.id, against: enemy.id)
                    ?? champ.counters[enemy.id]
                    ?? -(enemy.counters[champ.id] ?? 0.0)
                let isLaneOpponent = (enemy.id == laneOpponent?.id)
                let weighted = isLaneOpponent ? (rawCounter * 1.7) : rawCounter
                counterScore += weighted

                if weighted > bestEnemyScore, let note = champ.specificMatchupNotes[enemy.id] {
                    bestEnemyScore = weighted
                    bestEnemyNote = "\(enemy.name) 상대: \(note)"
                }

                if isLaneOpponent && rawCounter >= 2.0 {
                    weightedReasons.append((weighted + 3.5, L10n.t("맞라이너 \(enemy.localizedName()) 카운터", "Counters lane \(enemy.localizedName())", "克制对位 \(enemy.localizedName())")))
                } else if isLaneOpponent && rawCounter <= -2.5 {
                    weightedReasons.append((abs(weighted) + 2.5, L10n.t("맞라이너 \(enemy.localizedName()) 상성 불리", "Tough lane vs \(enemy.localizedName())", "对位 \(enemy.localizedName()) 劣势")))
                } else if rawCounter >= 3.0 {
                    weightedReasons.append((rawCounter + 1.5, L10n.t("\(enemy.localizedName()) 카운터", "Counters \(enemy.localizedName())", "克制 \(enemy.localizedName())")))
                }
            }

            if !enemies.isEmpty {
                if enemyProfile.tankCount >= 2 && AdaptiveBuildEngine.isTankShredder(champ) {
                    counterScore += 2.6
                    weightedReasons.append((5.0, L10n.t("탱커 조합 파쇄 특화", "Shreds tank comps", "专克多坦阵容")))
                }
                if enemyProfile.assassinCount >= 2 || (enemyProfile.engageCount >= 2 && enemyProfile.assassinCount >= 1) {
                    if AdaptiveBuildEngine.isAntiDash(champ) || champ.tags.contains(.peel) {
                        counterScore += 2.3
                        weightedReasons.append((4.7, L10n.t("적 돌진·암살 차단", "Shuts down dive & assassins", "反制敌方突进刺客")))
                    }
                } else if enemyTags.contains(.assassin) && champ.tags.contains(.peel) {
                    counterScore += 1.4
                    weightedReasons.append((3.2, L10n.t("적 암살자 진입 견제", "Peels enemy assassins", "限制敌方刺客进场")))
                }

                if enemies.count >= 3 && enemyProfile.apCount == 0 && AdaptiveBuildEngine.isAntiPhysical(champ) {
                    counterScore += 3.0
                    weightedReasons.append((5.5, L10n.t("올 AD 상대 방어 특화", "Armor wall vs Full AD", "护甲克制全 AD 阵容")))
                }
                if enemies.count >= 3 && enemyProfile.adCount == 0 && AdaptiveBuildEngine.isAntiMagic(champ) {
                    counterScore += 3.0
                    weightedReasons.append((5.5, L10n.t("올 AP 상대 마저 특화", "MR wall vs Full AP", "魔抗克制全 AP 阵容")))
                }
                if enemyTags.contains(.hypercarry) && enemyProfile.peelCount == 0 && champ.tags.contains(.assassin) {
                    counterScore += 1.6
                    weightedReasons.append((3.3, L10n.t("뚜벅이 원딜 암살 유리", "Picks off immobile carries", "轻松切入无位移后排")))
                }
            }

            let adaptive = AdaptiveBuildEngine.generate(for: champ, against: enemies, preferredRole: myRole)
            let baseTerm = (champ.baseScore - 50.0) * 2.5
            let rawDelta = baseTerm + synergyScore * 3.0 + counterScore * 2.8
            let total = min(100.0, max(0.0, 50.0 + 50.0 * tanh(rawDelta / 30.0)))

            let topReasons = weightedReasons
                .sorted { $0.priority > $1.priority }
                .map(\.text)
                .uniqued()
                .prefix(2)

            let finalReasons = topReasons.isEmpty ? [L10n.t("무난한 \(champ.localizedTier()) 조합 픽", "Solid \(champ.localizedTier()) comp pick", "稳健 \(champ.localizedTier()) 阵容选择")] : Array(topReasons)

            let laneTip: String? = laneOpponent.flatMap { opp in
                champ.specificMatchupNotes[opp.id].map { "\(opp.name) 맞라인: \($0)" }
            }
            let finalTip = adaptive.isCustomMatchup
                ? adaptive.generatedTip
                : (laneTip ?? bestEnemyNote ?? adaptive.generatedTip)

            return RecommendationItem(
                champion: champ,
                totalScore: total,
                counterDelta: counterScore,
                synergyDelta: synergyScore,
                reasons: finalReasons,
                highlightTip: finalTip,
                adaptiveBuild: adaptive
            )
        }
        .sorted { $0.totalScore > $1.totalScore }
    }
}
// ============================================================================
// MARK: - 3. 메인 뷰 (ContentView)
// ============================================================================

struct ContentView: View {
    @StateObject private var patchSync = PatchSyncManager.shared
    @StateObject private var lcu = LCUManager.shared
    @State private var showLCUPopover: Bool = false
    @ObservedObject private var l10n = LanguageManager.shared
    @State private var selectedTab: DraftTab = .laneCounter
    @State private var searchText: String = ""

    // 탭 1 상태
    @State private var laneMyRole: Role = .top
    @State private var laneEnemy: Champion? = ChampionDatabase.all.first(where: { $0.id == "aatrox" })

    // 탭 2 상태
    @State private var draftMyRole: Role? = nil
    @State private var allySlots: [Role: Champion] = [:]
    @State private var enemyPicks: [Champion] = []
    @State private var draftTarget: DraftTarget = .ally(nil)

    // 우측 상세 패널 선택 상태
    @State private var selectedRecommendation: RecommendationItem? = nil

    // 키보드 단축키 트리거 및 안내 팝오버
    @State private var searchFocusTrigger: Int = 0
    @State private var showShortcutHelp: Bool = false

    private var allyPicks: [Champion] {
        Role.allCases.compactMap { allySlots[$0] }
    }

    private var currentRecommendations: [RecommendationItem] {
        switch selectedTab {
        case .laneCounter:
            return DraftEngine.laneCounters(
                myRole: laneMyRole,
                enemy: laneEnemy,
                searchText: searchText
            )
        case .teamDraft, .matchupAnalysis:
            return DraftEngine.teamRecommendations(
                myRole: draftMyRole,
                allies: allyPicks,
                enemies: enemyPicks,
                searchText: searchText
            )
        }
    }

    private var activeDetailItem: RecommendationItem? {
        if let selected = selectedRecommendation,
           let refreshed = currentRecommendations.first(where: { $0.id == selected.id }) {
            return refreshed
        }
        return currentRecommendations.first
    }

    var body: some View {
        VStack(spacing: 0) {
            topHeaderBar
            HairlineDivider()

            if selectedTab == .matchupAnalysis {
                MatchupAnalysisPane(
                    myRole: $draftMyRole,
                    allySlots: allySlots,
                    enemyPicks: enemyPicks,
                    onGoToDraft: {
                        withAnimation(.snappy(duration: 0.2)) {
                            selectedTab = .teamDraft
                        }
                    }
                )
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                HStack(spacing: 0) {
                    Group {
                        switch selectedTab {
                        case .laneCounter:
                            LaneCounterPane(
                                myRole: $laneMyRole,
                                selectedEnemy: $laneEnemy,
                                recommendations: currentRecommendations,
                                selectedItemID: activeDetailItem?.id,
                                focusTrigger: searchFocusTrigger,
                                onSelectRecommendation: { item in
                                    withAnimation(.snappy(duration: 0.2)) {
                                        selectedRecommendation = item
                                    }
                                }
                            )
                        case .teamDraft, .matchupAnalysis:
                            TeamDraftPane(
                                myRole: $draftMyRole,
                                allySlots: $allySlots,
                                enemyPicks: $enemyPicks,
                                target: $draftTarget,
                                recommendations: currentRecommendations,
                                selectedItemID: activeDetailItem?.id,
                                focusTrigger: searchFocusTrigger,
                                onSelectRecommendation: { item in
                                    withAnimation(.snappy(duration: 0.2)) {
                                        selectedRecommendation = item
                                    }
                                }
                            )
                        }
                    }
                    .frame(minWidth: 540, maxWidth: .infinity, maxHeight: .infinity)

                    HairlineDivider(axis: .vertical)

                    ChampionDetailPanel(item: activeDetailItem)
                        .frame(width: 410)
                        .frame(maxHeight: .infinity)
                }
            }
        }
        .background(Color(hex: 0x12141A))
        .frame(minWidth: 980, minHeight: 680)
        .animation(.snappy(duration: 0.2), value: selectedTab)
        .animation(.snappy(duration: 0.2), value: laneMyRole)
        .animation(.snappy(duration: 0.2), value: laneEnemy?.id)
        .animation(.snappy(duration: 0.2), value: allyPicks.map(\.id))
        .animation(.snappy(duration: 0.2), value: enemyPicks.map(\.id))
        .onChange(of: laneEnemy?.id) { _, _ in selectedRecommendation = nil }
        .onChange(of: laneMyRole) { _, _ in selectedRecommendation = nil }
        .onChange(of: draftMyRole) { _, _ in selectedRecommendation = nil }
        .onChange(of: searchText) { _, _ in selectedRecommendation = nil }
        .task {
            lcu.startPolling()
            await runPatchSync()
        }
        .onChange(of: lcu.latestSnapshot) { _, snapshot in
            guard let snapshot else { return }
            withAnimation(.snappy(duration: 0.2)) {
                if let role = snapshot.myRole {
                    draftMyRole = role
                    laneMyRole = role
                }
                if !snapshot.allySlots.isEmpty {
                    allySlots = snapshot.allySlots
                }
                if !snapshot.enemyPicks.isEmpty {
                    enemyPicks = snapshot.enemyPicks
                }
                if let opp = snapshot.laneOpponent {
                    laneEnemy = opp
                }
            }
        }
        .background(keyboardShortcutLayer)
    }


    private var lcuStatusColor: Color {
        switch lcu.state {
        case .inChampSelect: return .green
        case .connected: return .blue
        case .disconnected, .disabled: return .gray
        }
    }

    private var lcuStatusLabel: String {
        switch lcu.state {
        case .inChampSelect:
            return l10n.t("픽창 실시간 동기화 중", "Live Champ Select Sync", "选人实时同步中")
        case .connected:
            return l10n.t("롤 클라이언트 연결됨 (대기 중)", "LoL Client Connected (Idle)", "客户端已连接（等待中）")
        case .disconnected:
            return l10n.t("롤 클라이언트 대기 중", "Waiting for LoL Client", "等待英雄联盟客户端")
        case .disabled:
            return l10n.t("실시간 감지 꺼짐", "Live Sync Off", "实时同步已关闭")
        }
    }

    private var patchStatusColor: Color {
        switch patchSync.syncState {
        case .synced: return .green
        case .syncing: return .orange
        case .offline, .idle: return .gray
        }
    }

    private func runPatchSync() async {
        let keys = ChampionDatabase.all.map { ChampionIconCache.shared.ddragonKey(for: $0) }
        await patchSync.syncAll(existingEnglishNames: Set(keys))
        MatchupDatabase.reload()
        patchSync.prefetchAllPortraits(englishNames: keys)
    }

    private var keyboardShortcutLayer: some View {
        ZStack {
            Button("") {
                withAnimation(.snappy(duration: 0.18)) {
                    selectedTab = .laneCounter
                    selectedRecommendation = nil
                }
            }
            .keyboardShortcut("1", modifiers: .command)

            Button("") {
                withAnimation(.snappy(duration: 0.18)) {
                    selectedTab = .teamDraft
                    selectedRecommendation = nil
                }
            }
            .keyboardShortcut("2", modifiers: .command)

            Button("") {
                withAnimation(.snappy(duration: 0.18)) {
                    selectedTab = .matchupAnalysis
                    selectedRecommendation = nil
                }
            }
            .keyboardShortcut("3", modifiers: .command)

            Button("") {
                if selectedTab == .matchupAnalysis {
                    withAnimation(.snappy(duration: 0.18)) {
                        selectedTab = .teamDraft
                    }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.06) {
                        searchFocusTrigger += 1
                    }
                } else {
                    searchFocusTrigger += 1
                }
            }
            .keyboardShortcut("k", modifiers: .command)

            Button("") {
                withAnimation(.snappy(duration: 0.2)) {
                    if selectedTab == .laneCounter {
                        laneEnemy = nil
                    } else {
                        allySlots.removeAll()
                        enemyPicks.removeAll()
                        draftTarget = .ally(nil)
                        draftMyRole = nil
                    }
                    searchText = ""
                    selectedRecommendation = nil
                }
            }
            .keyboardShortcut("n", modifiers: .command)
        }
        .frame(width: 0, height: 0)
        .opacity(0.001)
        .allowsHitTesting(false)
    }

    private var topHeaderBar: some View {
        HStack(spacing: 16) {
            HStack(spacing: 8) {
                Group {
                    if let logo = NSImage(named: "VantageLogo") {
                        Image(nsImage: logo)
                            .resizable()
                            .interpolation(.high)
                            .scaledToFit()
                    } else if let appIcon = NSImage(named: NSImage.applicationIconName) {
                        Image(nsImage: appIcon)
                            .resizable()
                            .interpolation(.high)
                            .scaledToFit()
                    }
                }
                .frame(width: 26, height: 26)

                Text("Vantage")
                    .font(.system(size: 14.5, weight: .bold))
                    .tracking(-0.2)

                HStack(spacing: 4) {
                    Text("\(ChampionDatabase.all.count)")
                        .font(.system(size: 10, weight: .semibold, design: .monospaced))
                        .foregroundStyle(.secondary)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2.5)
                        .background(Color.primary.opacity(0.06), in: Capsule())

                    Button {
                        Task { await runPatchSync() }
                    } label: {
                        HStack(spacing: 5) {
                            Circle()
                                .fill(patchStatusColor)
                                .frame(width: 6, height: 6)
                            Text(patchSync.displayPatch)
                                .font(.system(size: 10, weight: .semibold, design: .monospaced))
                                .foregroundStyle(.blue)
                        }
                        .padding(.horizontal, 7)
                        .padding(.vertical, 2.5)
                        .background(Color.blue.opacity(0.12), in: Capsule())
                    }
                    .buttonStyle(.plain)
                    .help(l10n.t("클릭해서 최신 패치 동기화", "Click to sync latest patch", "点击同步最新版本"))
                    Button {
                        showLCUPopover.toggle()
                    } label: {
                        HStack(spacing: 4.5) {
                            Circle()
                                .fill(lcuStatusColor)
                                .frame(width: 6, height: 6)
                            Text(lcu.state == .inChampSelect ? "LIVE" : "LCU")
                                .font(.system(size: 10, weight: .bold, design: .monospaced))
                                .foregroundStyle(lcu.state == .inChampSelect ? Color.green : Color.secondary)
                        }
                        .padding(.horizontal, 7)
                        .padding(.vertical, 2.5)
                        .background((lcu.state == .inChampSelect ? Color.green : Color.primary).opacity(lcu.state == .inChampSelect ? 0.14 : 0.06), in: Capsule())
                    }
                    .buttonStyle(.plain)
                    .help(l10n.t("롤 클라이언트 실시간 밴픽 감지", "LoL Client Live Draft Sync", "英雄联盟客户端实时选人同步"))
                    .popover(isPresented: $showLCUPopover, arrowEdge: .bottom) {
                        VStack(alignment: .leading, spacing: 10) {
                            HStack(spacing: 6) {
                                Circle().fill(lcuStatusColor).frame(width: 8, height: 8)
                                Text(lcuStatusLabel)
                                    .font(.system(size: 12, weight: .bold))
                            }
                            Toggle(isOn: $lcu.isEnabled) {
                                Text(l10n.t("실시간 픽창 자동 감지", "Auto-detect Champ Select", "自动检测选人界面"))
                                    .font(.system(size: 11.5))
                            }
                            .toggleStyle(.switch)
                            .controlSize(.small)

                            Text(l10n.t("롤 클라이언트 픽창에 들어가면 아군·적군·내 포지션을 자동으로 반영합니다.", "Automatically syncs allies, enemies, and your role during Champion Select.", "进入选人界面时自动同步我方、敌方英雄及你的位置。"))
                                .font(.system(size: 10.5))
                                .foregroundStyle(.secondary)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        .padding(14)
                        .frame(width: 260)
                    }
                }
            }

            HStack(spacing: 3) {
                ForEach(DraftTab.allCases) { tab in
                    let isSelected = selectedTab == tab
                    Button {
                        withAnimation(.snappy(duration: 0.2)) {
                            selectedTab = tab
                            selectedRecommendation = nil
                        }
                    } label: {
                        HStack(spacing: 5) {
                            Image(systemName: tab.sfSymbol)
                                .font(.system(size: 10.5, weight: .semibold))
                            Text(tab.localizedTitle(l10n.language))
                                .font(.system(size: 12, weight: isSelected ? .semibold : .medium))
                        }
                        .foregroundStyle(isSelected ? .primary : .secondary)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(
                            RoundedRectangle(cornerRadius: 7)
                                .fill(isSelected ? Color.primary.opacity(0.11) : Color.clear)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 7)
                                .stroke(isSelected ? Color.primary.opacity(0.12) : Color.clear, lineWidth: 1)
                        )
                        .contentShape(RoundedRectangle(cornerRadius: 7))
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(3)
            .background(Color.primary.opacity(0.04), in: RoundedRectangle(cornerRadius: 9))
            .overlay(
                RoundedRectangle(cornerRadius: 9)
                    .stroke(Color.primary.opacity(0.08), lineWidth: 1)
            )

            Spacer()

            CompactSearchField(
                placeholder: l10n.t("추천 결과 검색 (한글·영문·초성)", "Filter results...", "筛选推荐结果..."),
                text: $searchText,
                width: 200
            )
            .opacity(selectedTab == .matchupAnalysis ? 0 : 1)
            .disabled(selectedTab == .matchupAnalysis)

            LanguageSwitcherPill()

            Button {
                showShortcutHelp.toggle()
            } label: {
                Image(systemName: "keyboard")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(showShortcutHelp ? Color.primary : Color.secondary)
                    .frame(width: 28, height: 28)
                    .background(Color.primary.opacity(showShortcutHelp ? 0.11 : 0.05), in: RoundedRectangle(cornerRadius: 7))
                    .overlay(
                        RoundedRectangle(cornerRadius: 7)
                            .stroke(Color.primary.opacity(0.1), lineWidth: 1)
                    )
                    .contentShape(RoundedRectangle(cornerRadius: 7))
            }
            .buttonStyle(.plain)
            .help(l10n.t("키보드 단축키 보기", "Keyboard shortcuts", "查看快捷键"))
            .popover(isPresented: $showShortcutHelp, arrowEdge: .bottom) {
                ShortcutGuidePopover()
            }
        }
        .padding(.horizontal, 18)
        .padding(.vertical, 11)
    }
}

// ============================================================================
// MARK: - 4. 탭 1: 라인전 카운터 (컴팩트 상대 선택 바)
// ============================================================================

struct LaneCounterPane: View {
    @ObservedObject private var l10n = LanguageManager.shared
    @Binding var myRole: Role
    @Binding var selectedEnemy: Champion?
    let recommendations: [RecommendationItem]
    let selectedItemID: String?
    var focusTrigger: Int = 0
    let onSelectRecommendation: (RecommendationItem) -> Void

    @State private var showAllEnemies: Bool = false
    @State private var enemySearchText: String = ""

    private var selectableEnemies: [Champion] {
        filteredEnemies(for: enemySearchText)
    }

    private func filteredEnemies(for query: String) -> [Champion] {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        let basePool: [Champion]
        if !trimmed.isEmpty || showAllEnemies {
            basePool = ChampionDatabase.all
        } else {
            let sameLane = ChampionDatabase.all.filter { $0.roles.contains(myRole) }
            basePool = sameLane.isEmpty ? ChampionDatabase.all : sameLane
        }

        let filtered = ChampionSearchHelper.filter(basePool, query: trimmed)

        if trimmed.isEmpty, let selected = selectedEnemy {
            return [selected] + filtered.filter { $0.id != selected.id }
        }
        return filtered
    }

    var body: some View {
        VStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 12) {
                HStack(spacing: 10) {
                    SectionMicroLabel(title: l10n.t("내 포지션", "My Role", "我的位置"))
                    HStack(spacing: 5) {
                        ForEach(Role.allCases) { role in
                            RolePillButton(
                                title: role.localizedName(l10n.language),
                                icon: role.sfSymbol,
                                isSelected: myRole == role
                            ) {
                                withAnimation(.snappy(duration: 0.2)) {
                                    myRole = role
                                    enemySearchText = ""
                                    if !showAllEnemies {
                                        let sameLane = ChampionSearchHelper.filter(
                                            ChampionDatabase.all.filter { $0.roles.contains(role) },
                                            query: ""
                                        )
                                        if let current = selectedEnemy, !sameLane.contains(current) {
                                            selectedEnemy = sameLane.first
                                        } else if selectedEnemy == nil {
                                            selectedEnemy = sameLane.first
                                        }
                                    }
                                }
                            }
                        }
                    }
                    Spacer()
                }

                VStack(alignment: .leading, spacing: 8) {
                    HStack(spacing: 8) {
                        SectionMicroLabel(title: l10n.t("상대 라이너", "Lane Opponent", "对线对手"))

                        if let selectedEnemy {
                            HStack(spacing: 5) {
                                ChampionBadge(champion: selectedEnemy, size: 15)
                                Text(selectedEnemy.localizedName(l10n.language))
                                    .font(.system(size: 11, weight: .semibold))
                            }
                            .padding(.horizontal, 7)
                            .padding(.vertical, 2.5)
                            .background(selectedEnemy.accentColor.opacity(0.14), in: Capsule())
                            .overlay(
                                Capsule().stroke(selectedEnemy.accentColor.opacity(0.35), lineWidth: 1)
                            )
                        }

                        Spacer()

                        CompactSearchField(
                            placeholder: l10n.t("상대 검색 (예: 말파, ㅁㅍ)", "Search enemy (e.g. Malph)...", "搜索对手 (墨菲特/石头人)..."),
                            text: $enemySearchText,
                            width: 185,
                            focusTrigger: focusTrigger
                        )
                        .onChange(of: enemySearchText) { _, newValue in
                            let trimmed = newValue.trimmingCharacters(in: .whitespacesAndNewlines)
                            guard !trimmed.isEmpty else { return }
                            if let topMatch = filteredEnemies(for: trimmed).first {
                                withAnimation(.snappy(duration: 0.18)) {
                                    selectedEnemy = topMatch
                                }
                            }
                        }

                        Button {
                            withAnimation(.snappy(duration: 0.2)) {
                                showAllEnemies.toggle()
                            }
                        } label: {
                            Text(showAllEnemies ? l10n.t("동일 라인", "Same Lane", "同位置") : l10n.t("전체 보기", "Show All", "查看全部"))
                                .font(.system(size: 11, weight: .medium))
                                .foregroundStyle(.secondary)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 5)
                                .background(Color.primary.opacity(0.05), in: RoundedRectangle(cornerRadius: 6))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 6)
                                        .stroke(Color.primary.opacity(0.08), lineWidth: 1)
                                )
                        }
                        .buttonStyle(.plain)
                    }

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 6) {
                            if enemySearchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                                Button {
                                    withAnimation(.snappy(duration: 0.2)) {
                                        selectedEnemy = nil
                                    }
                                } label: {
                                    Text(l10n.t("미지정", "Any", "不限"))
                                        .font(.system(size: 11.5, weight: selectedEnemy == nil ? .semibold : .medium))
                                        .foregroundStyle(selectedEnemy == nil ? .primary : .secondary)
                                        .padding(.horizontal, 10)
                                        .padding(.vertical, 6)
                                        .background(
                                            Capsule().fill(selectedEnemy == nil ? Color.primary.opacity(0.12) : Color.primary.opacity(0.03))
                                        )
                                        .overlay(
                                            Capsule().stroke(Color.primary.opacity(selectedEnemy == nil ? 0.24 : 0.08), lineWidth: 1)
                                        )
                                }
                                .buttonStyle(.plain)
                            }

                            if selectableEnemies.isEmpty {
                                Text(l10n.t("'\(enemySearchText)'에 해당하는 챔피언이 없습니다.", "No champions match '\(enemySearchText)'.", "未找到匹配 '\(enemySearchText)' 的英雄。"))
                                    .font(.system(size: 11.5))
                                    .foregroundStyle(.secondary)
                                    .padding(.vertical, 6)
                            } else {
                                ForEach(selectableEnemies) { champ in
                                    let isSelected = selectedEnemy?.id == champ.id
                                    Button {
                                        withAnimation(.snappy(duration: 0.2)) {
                                            selectedEnemy = isSelected ? nil : champ
                                        }
                                    } label: {
                                        HStack(spacing: 6) {
                                            ChampionBadge(champion: champ, size: 20)
                                            Text(champ.localizedName(l10n.language))
                                                .font(.system(size: 11.5, weight: isSelected ? .semibold : .medium))
                                                .foregroundStyle(isSelected ? .primary : .secondary)
                                        }
                                        .padding(.leading, 4)
                                        .padding(.trailing, 9)
                                        .padding(.vertical, 4)
                                        .background(
                                            Capsule()
                                                .fill(isSelected ? champ.accentColor.opacity(0.16) : Color.primary.opacity(0.035))
                                        )
                                        .overlay(
                                            Capsule()
                                                .stroke(isSelected ? champ.accentColor.opacity(0.55) : Color.primary.opacity(0.08), lineWidth: 1)
                                        )
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                        }
                        .padding(.vertical, 1)
                    }
                }
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 14)

            HairlineDivider()

            RecommendationListSection(
                headerTitle: selectedEnemy.map { l10n.t("\($0.localizedName(l10n.language)) 상대 추천 카운터", "Counters vs \($0.localizedName(l10n.language))", "克制 \($0.localizedName(l10n.language)) 推荐") } ?? l10n.t("\(myRole.localizedName()) 추천 챔피언", "\(myRole.localizedName()) Tier Picks", "\(myRole.localizedName()) 推荐英雄"),
                subtitle: l10n.t("\(recommendations.count)개 결과", "\(recommendations.count) picks", "\(recommendations.count) 个结果"),
                recommendations: recommendations,
                selectedItemID: selectedItemID,
                emptyMessage: l10n.t("조건과 일치하는 \(myRole.localizedName()) 추천 챔피언이 없습니다.", "No matching \(myRole.localizedName()) champions.", "没有符合条件的 \(myRole.localizedName()) 推荐英雄。"),
                showSynergyBadge: false,
                onSelect: onSelectRecommendation
            )
        }
    }
}

// ============================================================================
// MARK: - 5. 탭 2: 팀 조합 설계 (가로 5슬롯 보드 · 스포트라이트 입력 · 팝오버 그리드)
// ============================================================================

enum DraftTarget: Equatable {
    case ally(Role?)
    case enemy

    var isAlly: Bool {
        if case .ally = self { return true }
        return false
    }
}

struct TeamDraftPane: View {
    @ObservedObject private var l10n = LanguageManager.shared
    @Binding var myRole: Role?
    @Binding var allySlots: [Role: Champion]
    @Binding var enemyPicks: [Champion]
    @Binding var target: DraftTarget
    let recommendations: [RecommendationItem]
    let selectedItemID: String?
    var focusTrigger: Int = 0
    let onSelectRecommendation: (RecommendationItem) -> Void

    @State private var pickerSearchText: String = ""
    @State private var isRoleManuallyPinned: Bool = false
    @State private var isPlayGuideExpanded: Bool = false
    @State private var showCatalogPopover: Bool = false
    @FocusState private var isSearchFocused: Bool

    private var allyPicks: [Champion] {
        Role.allCases.compactMap { allySlots[$0] }
    }

    private var pickedIDs: Set<String> {
        Set(allyPicks.map(\.id) + enemyPicks.map(\.id))
    }

    private var trimmedQuery: String {
        pickerSearchText.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var availableChampionsToPick: [Champion] {
        let pool = ChampionDatabase.all.filter { !pickedIDs.contains($0.id) }
        return ChampionSearchHelper.filter(pool, query: trimmedQuery)
    }

    private var allyProfile: TeamCompProfile {
        AdaptiveBuildEngine.analyzeTeam(allyPicks)
    }

    private var enemyProfile: TeamCompProfile {
        AdaptiveBuildEngine.analyzeTeam(enemyPicks)
    }

    private var playTips: [String] {
        AdaptiveBuildEngine.teamPlayTips(allies: allyPicks, enemies: enemyPicks)
    }

    private var recommendedBans: [BanRecommendation] {
        DraftEngine.recommendedBans(
            myRole: myRole,
            allies: allyPicks,
            enemies: enemyPicks
        )
    }

    var body: some View {
        VStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 12) {
                boardsSection
                spotlightInputSection

                if !recommendedBans.isEmpty {
                    BanRecommendationStrip(bans: recommendedBans)
                }

                if !playTips.isEmpty {
                    TeamPlayGuideBanner(
                        tips: playTips,
                        isExpanded: $isPlayGuideExpanded
                    )
                }

                roleFilterSection
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 14)

            HairlineDivider()

            RecommendationListSection(
                headerTitle: myRole.map { l10n.t("\($0.localizedName()) 조합 추천 픽", "\($0.localizedName()) Comp Picks", "\($0.localizedName()) 阵容推荐") } ?? l10n.t("조합 시너지 & 카운터 추천", "Team Synergy & Counter Picks", "阵容配合与克制推荐"),
                subtitle: l10n.t("아군 \(allyPicks.count) · 적군 \(enemyPicks.count) 반영", "Ally \(allyPicks.count) · Enemy \(enemyPicks.count)", "我方 \(allyPicks.count) · 敌方 \(enemyPicks.count)"),
                recommendations: recommendations,
                selectedItemID: selectedItemID,
                emptyMessage: l10n.t("조건에 맞는 미선택 챔피언이 없습니다.\n포지션을 '전체'로 변경하거나 픽을 조정해 보세요.", "No available champions match.\nTry switching role to 'All' or adjusting picks.", "没有符合条件的未选英雄。\n请尝试将位置改为「全部」或调整阵容。"),
                showSynergyBadge: true,
                onSelect: onSelectRecommendation,
                onQuickAdd: allySlots.count < 5 ? { champ in
                    quickAddToAlly(champ)
                } : nil
            )
        }
    }

    // MARK: - 가로 5슬롯 보드 (우리 팀 / 상대 팀)
    private var boardsSection: some View {
        VStack(spacing: 8) {
            AllyHorizontalBoard(
                allySlots: allySlots,
                target: target,
                activeFilterRole: myRole,
                diagnostics: allyProfile.allyBadges,
                onSelectBoard: {
                    withAnimation(.snappy(duration: 0.18)) { target = .ally(nil) }
                    isSearchFocused = true
                },
                onSelectEmptySlot: { role in
                    withAnimation(.snappy(duration: 0.18)) { target = .ally(role) }
                    isSearchFocused = true
                },
                onRemove: { role in
                    withAnimation(.snappy(duration: 0.2)) {
                        allySlots.removeValue(forKey: role)
                        syncAutoRole()
                    }
                }
            )

            EnemyHorizontalBoard(
                enemyPicks: enemyPicks,
                isActiveTarget: target == .enemy,
                diagnostics: enemyProfile.enemyBadges,
                onSelectBoard: {
                    withAnimation(.snappy(duration: 0.18)) { target = .enemy }
                    isSearchFocused = true
                },
                onRemove: { champ in
                    withAnimation(.snappy(duration: 0.2)) {
                        enemyPicks.removeAll { $0.id == champ.id }
                    }
                }
            )
        }
    }

    // MARK: - 스포트라이트 빠른 입력 바 + 팝오버 목록
    private var spotlightInputSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                HStack(spacing: 8) {
                    // 타겟 전환 칩 (클릭 시 우리 팀 ↔ 상대 팀 토글)
                    Button {
                        withAnimation(.snappy(duration: 0.18)) {
                            target = target.isAlly ? .enemy : .ally(nil)
                        }
                        isSearchFocused = true
                    } label: {
                        HStack(spacing: 5) {
                            Circle()
                                .fill(target.isAlly ? Color.blue : Color.red)
                                .frame(width: 6, height: 6)
                            Text(activeTargetLabel)
                                .font(.system(size: 11, weight: .semibold))
                                .foregroundStyle(target.isAlly ? Color.blue : Color.red)
                            Image(systemName: "arrow.left.arrow.right")
                                .font(.system(size: 8.5, weight: .semibold))
                                .foregroundStyle(.secondary)
                        }
                        .padding(.horizontal, 9)
                        .padding(.vertical, 5)
                        .background(
                            (target.isAlly ? Color.blue : Color.red).opacity(0.13),
                            in: RoundedRectangle(cornerRadius: 6)
                        )
                        .contentShape(RoundedRectangle(cornerRadius: 6))
                    }
                    .buttonStyle(.plain)
                    .help(l10n.t("클릭해서 우리 팀 / 상대 팀 전환", "Click to switch Ally / Enemy team", "点击切换我方 / 敌方队伍"))

                    Image(systemName: "magnifyingglass")
                        .font(.system(size: 11.5, weight: .medium))
                        .foregroundStyle(.secondary)

                    TextField(l10n.t("이름·초성 입력 후 ↵ 추가 · Tab 팀 전환 (⌘K)", "Type name + ↵ to add · Tab switch team (⌘K)", "输入英雄名按 ↵ 添加 · Tab 切换队伍 (⌘K)"), text: $pickerSearchText)
                        .textFieldStyle(.plain)
                        .font(.system(size: 12))
                        .focused($isSearchFocused)
                        .onChange(of: focusTrigger) { _, _ in
                            isSearchFocused = true
                        }
                        .onKeyPress(.tab) {
                            withAnimation(.snappy(duration: 0.16)) {
                                target = target.isAlly ? .enemy : .ally(nil)
                            }
                            return .handled
                        }
                        .onKeyPress(.escape) {
                            guard !pickerSearchText.isEmpty else { return .ignored }
                            withAnimation(.snappy(duration: 0.14)) {
                                pickerSearchText = ""
                            }
                            return .handled
                        }
                        .onSubmit {
                            if let first = availableChampionsToPick.first {
                                addChampion(first)
                            }
                        }

                    if !pickerSearchText.isEmpty {
                        Button {
                            withAnimation(.snappy(duration: 0.15)) {
                                pickerSearchText = ""
                            }
                        } label: {
                            Image(systemName: "xmark.circle.fill")
                                .font(.system(size: 12))
                                .foregroundStyle(.secondary)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.leading, 5)
                .padding(.trailing, 10)
                .padding(.vertical, 5)
                .background(Color.primary.opacity(0.045), in: RoundedRectangle(cornerRadius: 9))
                .overlay(
                    RoundedRectangle(cornerRadius: 9)
                        .stroke(
                            isSearchFocused
                            ? (target.isAlly ? Color.blue.opacity(0.55) : Color.red.opacity(0.55))
                            : Color.primary.opacity(0.1),
                            lineWidth: 1
                        )
                )

                // 전체 챔피언 팝오버 그리드 버튼
                Button {
                    showCatalogPopover.toggle()
                } label: {
                    HStack(spacing: 5) {
                        Image(systemName: "square.grid.2x2")
                            .font(.system(size: 11, weight: .semibold))
                        Text(l10n.t("목록", "Roster", "列表"))
                            .font(.system(size: 11.5, weight: .medium))
                    }
                    .foregroundStyle(.primary.opacity(0.85))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 7.5)
                    .background(Color.primary.opacity(0.055), in: RoundedRectangle(cornerRadius: 8))
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.primary.opacity(0.1), lineWidth: 1)
                    )
                    .contentShape(RoundedRectangle(cornerRadius: 8))
                }
                .buttonStyle(.plain)
                .popover(isPresented: $showCatalogPopover, arrowEdge: .bottom) {
                    ChampionGridPopover(
                        targetLabel: activeTargetLabel,
                        targetTint: target.isAlly ? .blue : .red,
                        pickedIDs: pickedIDs,
                        onSelect: { champ in
                            addChampion(champ)
                            if (target.isAlly && allySlots.count == 5) || (!target.isAlly && enemyPicks.count == 5) {
                                showCatalogPopover = false
                            }
                        }
                    )
                }

                Button {
                    withAnimation(.snappy(duration: 0.2)) {
                        allySlots.removeAll()
                        enemyPicks.removeAll()
                        pickerSearchText = ""
                        target = .ally(nil)
                        isRoleManuallyPinned = false
                        myRole = nil
                    }
                } label: {
                    HStack(spacing: 4.5) {
                        Image(systemName: "arrow.counterclockwise")
                            .font(.system(size: 10.5, weight: .bold))
                        Text(l10n.t("전체 초기화", "Reset All", "全部重置"))
                            .font(.system(size: 11, weight: .semibold))
                    }
                    .foregroundStyle((!allyPicks.isEmpty || !enemyPicks.isEmpty) ? Color.red : Color.secondary.opacity(0.45))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 7.5)
                    .background(
                        (!allyPicks.isEmpty || !enemyPicks.isEmpty)
                        ? Color.red.opacity(0.14)
                        : Color.primary.opacity(0.03),
                        in: RoundedRectangle(cornerRadius: 8)
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(
                                (!allyPicks.isEmpty || !enemyPicks.isEmpty)
                                ? Color.red.opacity(0.38)
                                : Color.primary.opacity(0.07),
                                lineWidth: 1
                            )
                    )
                    .contentShape(RoundedRectangle(cornerRadius: 8))
                }
                .buttonStyle(.plain)
                .disabled(allyPicks.isEmpty && enemyPicks.isEmpty)
                .help(l10n.t("선택한 우리 팀·상대 팀 조합 전체 삭제 (⌘N)", "Clear all ally & enemy picks (⌘N)", "清空所有已选阵容 (⌘N)"))
            }

            // 검색어를 입력했을 때만 나타나는 빠른 결과 트레이
            if !trimmedQuery.isEmpty {
                let topMatches = Array(availableChampionsToPick.prefix(8))
                if topMatches.isEmpty {
                    Text(l10n.t("'\(trimmedQuery)'에 해당하는 미선택 챔피언이 없습니다.", "No unpicked champions match '\(trimmedQuery)'.", "未找到匹配的未选英雄 '\(trimmedQuery)'。"))
                        .font(.system(size: 11.5))
                        .foregroundStyle(.secondary)
                        .padding(.horizontal, 4)
                        .padding(.vertical, 2)
                } else {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 6) {
                            ForEach(Array(topMatches.enumerated()), id: \.element.id) { idx, champ in
                                let isFirst = (idx == 0)
                                let accent = target.isAlly ? Color.blue : Color.red
                                Button {
                                    addChampion(champ)
                                } label: {
                                    HStack(spacing: 6) {
                                        ChampionBadge(champion: champ, size: 22)
                                        Text(champ.localizedName(l10n.language))
                                            .font(.system(size: 11.5, weight: isFirst ? .semibold : .medium))
                                            .foregroundStyle(.primary)
                                        if isFirst {
                                            Text("↵")
                                                .font(.system(size: 10, weight: .bold, design: .monospaced))
                                                .foregroundStyle(accent)
                                                .padding(.horizontal, 5)
                                                .padding(.vertical, 1.5)
                                                .background(accent.opacity(0.15), in: RoundedRectangle(cornerRadius: 4))
                                        }
                                    }
                                    .padding(.leading, 5)
                                    .padding(.trailing, 9)
                                    .padding(.vertical, 5)
                                    .background(
                                        RoundedRectangle(cornerRadius: 8)
                                            .fill(isFirst ? accent.opacity(0.14) : Color.primary.opacity(0.045))
                                    )
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 8)
                                            .stroke(isFirst ? accent.opacity(0.45) : Color.primary.opacity(0.09), lineWidth: 1)
                                    )
                                    .contentShape(RoundedRectangle(cornerRadius: 8))
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.vertical, 1)
                    }
                    .transition(.opacity.combined(with: .move(edge: .top)))
                }
            }
        }
    }

    // MARK: - 내 포지션 필터
    private var roleFilterSection: some View {
        HStack(spacing: 6) {
            SectionMicroLabel(title: l10n.t("내 포지션", "My Role", "我的位置"))

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 5) {
                    RolePillButton(title: l10n.t("전체", "All", "全部"), icon: "square.grid.2x2", isSelected: myRole == nil) {
                        withAnimation(.snappy(duration: 0.18)) {
                            isRoleManuallyPinned = true
                            myRole = nil
                        }
                    }

                    ForEach(Role.allCases) { role in
                        let isEmptySlot = !allyPicks.isEmpty && allySlots[role] == nil
                        RolePillButton(
                            title: role.localizedName(l10n.language),
                            icon: role.sfSymbol,
                            isSelected: myRole == role,
                            showIndicatorDot: isEmptySlot
                        ) {
                            withAnimation(.snappy(duration: 0.18)) {
                                isRoleManuallyPinned = true
                                myRole = role
                            }
                        }
                    }
                }
            }

            if let active = myRole {
                if isRoleManuallyPinned {
                    Text(l10n.t("ME · \(active.localizedName(.ko))", "ME · \(active.localizedName(.en))", "我 · \(active.localizedName(.zhHans))"))
                        .font(.system(size: 10, weight: .bold))
                        .foregroundStyle(.blue)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(Capsule().fill(Color.blue.opacity(0.12)))
                } else if !allyPicks.isEmpty, allySlots[active] == nil {
                    Text(l10n.t("빈 라인 자동 선택", "Auto open role", "自动选中空位"))
                        .font(.system(size: 10, weight: .medium))
                        .foregroundStyle(Color.blue.opacity(0.85))
                }
            }
        }
    }

    private var activeTargetLabel: String {
        switch target {
        case .ally(let role):
            if let role { return l10n.t("우리 팀 · \(role.localizedName(l10n.language))", "Ally · \(role.localizedName(l10n.language))", "我方 · \(role.localizedName(l10n.language))") }
            return l10n.t("우리 팀", "Ally Team", "我方队伍")
        case .enemy:
            return l10n.t("상대 팀", "Enemy Team", "敌方队伍")
        }
    }

    private func addChampion(_ champion: Champion) {
        withAnimation(.snappy(duration: 0.2)) {
            switch target {
            case .ally(let explicitRole):
                if let role = explicitRole {
                    allySlots[role] = champion
                    target = .ally(nil)
                } else {
                    guard allySlots.count < 5 else { return }
                    if let openPreferred = champion.roles.first(where: { allySlots[$0] == nil }) {
                        allySlots[openPreferred] = champion
                    } else if let firstOpen = Role.allCases.first(where: { allySlots[$0] == nil }) {
                        allySlots[firstOpen] = champion
                    }
                }
                syncAutoRole()
                if allySlots.count == 5 && enemyPicks.count < 5 {
                    target = .enemy
                }
            case .enemy:
                guard enemyPicks.count < 5 else { return }
                enemyPicks.append(champion)
            }
            pickerSearchText = ""
        }
    }

    private func quickAddToAlly(_ champion: Champion) {
        withAnimation(.snappy(duration: 0.2)) {
            guard allySlots.count < 5 else { return }
            if let activeRole = myRole, allySlots[activeRole] == nil {
                allySlots[activeRole] = champion
            } else if let openPreferred = champion.roles.first(where: { allySlots[$0] == nil }) {
                allySlots[openPreferred] = champion
            } else if let firstOpen = Role.allCases.first(where: { allySlots[$0] == nil }) {
                allySlots[firstOpen] = champion
            }
            syncAutoRole()
            if allySlots.count == 5 && enemyPicks.count < 5 {
                target = .enemy
            }
        }
    }

    private func syncAutoRole() {
        if isRoleManuallyPinned {
            return
        }
        if allySlots.isEmpty {
            myRole = nil
            return
        }
        myRole = Role.allCases.first(where: { allySlots[$0] == nil })
    }
}

// MARK: - 가로 5슬롯 우리 팀 보드
struct AllyHorizontalBoard: View {
    @ObservedObject private var l10n = LanguageManager.shared
    let allySlots: [Role: Champion]
    let target: DraftTarget
    let activeFilterRole: Role?
    let diagnostics: [(text: String, tint: Color)]
    let onSelectBoard: () -> Void
    let onSelectEmptySlot: (Role) -> Void
    let onRemove: (Role) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                HStack(spacing: 5) {
                    Circle().fill(Color.blue).frame(width: 6.5, height: 6.5)
                    Text(l10n.t("우리 팀", "Ally Team", "我方阵容"))
                        .font(.system(size: 11.5, weight: .bold))
                    Text("\(allySlots.count)/5")
                        .font(.system(size: 10.5, weight: .semibold, design: .monospaced))
                        .foregroundStyle(.secondary)
                }

                if !diagnostics.isEmpty {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 5) {
                            ForEach(Array(diagnostics.enumerated()), id: \.offset) { _, diag in
                                DiagnosticPill(text: diag.text, tint: diag.tint)
                            }
                        }
                    }
                } else {
                    Spacer()
                    Text(l10n.t("슬롯을 누르거나 아래에서 검색해 추가", "Click a slot or search below to add", "点击槽位或在下方搜索添加"))
                        .font(.system(size: 10))
                        .foregroundStyle(.tertiary)
                }
            }

            HStack(spacing: 7) {
                ForEach(Role.allCases) { role in
                    let champ = allySlots[role]
                    let isTargeted: Bool = {
                        if case .ally(let r) = target { return r == role }
                        return false
                    }()
                    let isRecommendedRole = (champ == nil && activeFilterRole == role)

                    AllySlotTile(
                        role: role,
                        champion: champ,
                        isTargeted: isTargeted,
                        isRecommendedRole: isRecommendedRole,
                        onSelectEmpty: { onSelectEmptySlot(role) },
                        onRemove: { onRemove(role) }
                    )
                }
            }
        }
        .padding(10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 11)
                .fill(target.isAlly ? Color.blue.opacity(0.05) : Color.primary.opacity(0.025))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 11)
                .stroke(target.isAlly ? Color.blue.opacity(0.38) : Color.primary.opacity(0.08), lineWidth: 1)
        )
        .contentShape(RoundedRectangle(cornerRadius: 11))
        .onTapGesture(perform: onSelectBoard)
    }
}

struct AllySlotTile: View {
    @ObservedObject private var l10n = LanguageManager.shared
    let role: Role
    let champion: Champion?
    let isTargeted: Bool
    let isRecommendedRole: Bool
    let onSelectEmpty: () -> Void
    let onRemove: () -> Void

    @State private var isHovered: Bool = false

    var body: some View {
        ZStack(alignment: .topTrailing) {
            VStack(spacing: 5) {
                HStack(spacing: 3) {
                    Image(systemName: role.sfSymbol)
                        .font(.system(size: 8.5, weight: .semibold))
                    Text(role.localizedName(l10n.language))
                        .font(.system(size: 9.5, weight: .semibold))
                }
                .foregroundStyle(isTargeted || isRecommendedRole ? .blue : .secondary)

                if let champion {
                    ChampionBadge(champion: champion, size: 30)
                    Text(champion.localizedName(l10n.language))
                        .font(.system(size: 10.5, weight: .semibold))
                        .foregroundStyle(.primary)
                        .lineLimit(1)
                } else {
                    ZStack {
                        Circle()
                            .strokeBorder(
                                isTargeted ? Color.blue.opacity(0.65) : Color.primary.opacity(0.14),
                                style: StrokeStyle(lineWidth: 1, dash: [3, 2.5])
                            )
                            .frame(width: 30, height: 30)
                        Image(systemName: isTargeted ? "magnifyingglass" : "plus")
                            .font(.system(size: 10.5, weight: .semibold))
                            .foregroundStyle(isTargeted ? Color.blue : Color.secondary.opacity(0.65))
                    }
                    Text(isTargeted ? l10n.t("입력 중", "Picking", "选择中") : (isRecommendedRole ? l10n.t("추천 중", "Filling", "推荐中") : l10n.t("비어 있음", "Open", "空位")))
                        .font(.system(size: 9.5, weight: .medium))
                        .foregroundStyle(isTargeted || isRecommendedRole ? Color.blue.opacity(0.85) : Color.secondary.opacity(0.55))
                        .lineLimit(1)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
            .padding(.horizontal, 4)
            .background(
                RoundedRectangle(cornerRadius: 9)
                    .fill(tileFill)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 9)
                    .stroke(tileBorder, lineWidth: isTargeted ? 1.2 : 1)
            )
            .contentShape(RoundedRectangle(cornerRadius: 9))
            .onTapGesture {
                if champion == nil { onSelectEmpty() }
            }

            if champion != nil {
                Button(action: onRemove) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 13))
                        .foregroundStyle(isHovered ? Color.primary : Color.secondary.opacity(0.55))
                        .background(Circle().fill(Color(hex: 0x12141A)).frame(width: 11, height: 11))
                }
                .buttonStyle(.plain)
                .padding(4)
                .help(l10n.t("제거", "Remove", "移除"))
            }
        }
        .onHover { hovering in
            withAnimation(.snappy(duration: 0.14)) { isHovered = hovering }
        }
    }

    private var tileFill: Color {
        if isTargeted { return Color.blue.opacity(0.14) }
        if champion != nil { return Color.primary.opacity(isHovered ? 0.075 : 0.05) }
        if isHovered { return Color.primary.opacity(0.045) }
        return Color.primary.opacity(0.02)
    }

    private var tileBorder: Color {
        if isTargeted { return Color.blue.opacity(0.65) }
        if isRecommendedRole { return Color.blue.opacity(0.28) }
        if champion != nil { return Color.primary.opacity(0.11) }
        return Color.primary.opacity(0.06)
    }
}

// MARK: - 가로 5슬롯 상대 팀 보드
struct EnemyHorizontalBoard: View {
    @ObservedObject private var l10n = LanguageManager.shared
    let enemyPicks: [Champion]
    let isActiveTarget: Bool
    let diagnostics: [(text: String, tint: Color)]
    let onSelectBoard: () -> Void
    let onRemove: (Champion) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 5) {
                Circle().fill(Color.red).frame(width: 6.5, height: 6.5)
                Text(l10n.t("상대 팀", "Enemy Team", "敌方阵容"))
                    .font(.system(size: 11.5, weight: .bold))
                Text("\(enemyPicks.count)/5")
                    .font(.system(size: 10.5, weight: .semibold, design: .monospaced))
                    .foregroundStyle(.secondary)
                Spacer()
            }

            HStack(spacing: 7) {
                ForEach(0..<5, id: \.self) { index in
                    let champ = index < enemyPicks.count ? enemyPicks[index] : nil
                    let isNextSlot = (isActiveTarget && index == enemyPicks.count)
                    EnemySlotTile(
                        index: index,
                        champion: champ,
                        isNextSlot: isNextSlot,
                        onSelectEmpty: onSelectBoard,
                        onRemove: {
                            if let champ { onRemove(champ) }
                        }
                    )
                }
            }
        }
        .padding(10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 11)
                .fill(isActiveTarget ? Color.red.opacity(0.05) : Color.primary.opacity(0.025))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 11)
                .stroke(isActiveTarget ? Color.red.opacity(0.38) : Color.primary.opacity(0.08), lineWidth: 1)
        )
        .contentShape(RoundedRectangle(cornerRadius: 11))
        .onTapGesture(perform: onSelectBoard)
    }
}

struct EnemySlotTile: View {
    @ObservedObject private var l10n = LanguageManager.shared
    let index: Int
    let champion: Champion?
    let isNextSlot: Bool
    let onSelectEmpty: () -> Void
    let onRemove: () -> Void

    @State private var isHovered: Bool = false

    var body: some View {
        ZStack(alignment: .topTrailing) {
            VStack(spacing: 5) {
                Text(l10n.t("상대 \(index + 1)", "Enemy \(index + 1)", "敌方 \(index + 1)"))
                    .font(.system(size: 9.5, weight: .semibold))
                    .foregroundStyle(isNextSlot ? .red : .secondary)

                if let champion {
                    ChampionBadge(champion: champion, size: 30)
                    Text(champion.localizedName(l10n.language))
                        .font(.system(size: 10.5, weight: .semibold))
                        .foregroundStyle(.primary)
                        .lineLimit(1)
                } else {
                    ZStack {
                        Circle()
                            .strokeBorder(
                                isNextSlot ? Color.red.opacity(0.6) : Color.primary.opacity(0.14),
                                style: StrokeStyle(lineWidth: 1, dash: [3, 2.5])
                            )
                            .frame(width: 30, height: 30)
                        Image(systemName: isNextSlot ? "magnifyingglass" : "plus")
                            .font(.system(size: 10.5, weight: .semibold))
                            .foregroundStyle(isNextSlot ? Color.red : Color.secondary.opacity(0.6))
                    }
                    Text(isNextSlot ? l10n.t("입력 중", "Picking", "选择中") : l10n.t("빈 슬롯", "Open", "空位"))
                        .font(.system(size: 9.5, weight: .medium))
                        .foregroundStyle(isNextSlot ? Color.red.opacity(0.85) : Color.secondary.opacity(0.55))
                        .lineLimit(1)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
            .padding(.horizontal, 4)
            .background(
                RoundedRectangle(cornerRadius: 9)
                    .fill(tileFill)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 9)
                    .stroke(tileBorder, lineWidth: isNextSlot ? 1.2 : 1)
            )
            .contentShape(RoundedRectangle(cornerRadius: 9))
            .onTapGesture {
                if champion == nil { onSelectEmpty() }
            }

            if champion != nil {
                Button(action: onRemove) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 13))
                        .foregroundStyle(isHovered ? Color.primary : Color.secondary.opacity(0.55))
                        .background(Circle().fill(Color(hex: 0x12141A)).frame(width: 11, height: 11))
                }
                .buttonStyle(.plain)
                .padding(4)
                .help(l10n.t("제거", "Remove", "移除"))
            }
        }
        .onHover { hovering in
            withAnimation(.snappy(duration: 0.14)) { isHovered = hovering }
        }
    }

    private var tileFill: Color {
        if isNextSlot { return Color.red.opacity(0.13) }
        if champion != nil { return Color.primary.opacity(isHovered ? 0.075 : 0.05) }
        if isHovered { return Color.primary.opacity(0.045) }
        return Color.primary.opacity(0.02)
    }

    private var tileBorder: Color {
        if isNextSlot { return Color.red.opacity(0.6) }
        if champion != nil { return Color.primary.opacity(0.11) }
        return Color.primary.opacity(0.06)
    }
}

// MARK: - 마우스 선택용 4열 챔피언 그리드 팝오버
struct ChampionGridPopover: View {
    @ObservedObject private var l10n = LanguageManager.shared
    let targetLabel: String
    let targetTint: Color
    let pickedIDs: Set<String>
    let onSelect: (Champion) -> Void

    @State private var query: String = ""
    @State private var filterRole: Role? = nil

    private var filteredChampions: [Champion] {
        let base = ChampionDatabase.all.filter { champ in
            guard !pickedIDs.contains(champ.id) else { return false }
            if let filterRole, !champ.roles.contains(filterRole) { return false }
            return true
        }
        return ChampionSearchHelper.filter(base, query: query)
    }

    private let columns = Array(repeating: GridItem(.flexible(), spacing: 8), count: 4)

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Circle().fill(targetTint).frame(width: 6, height: 6)
                Text(l10n.t("\(targetLabel)에 챔피언 추가", "Add to \(targetLabel)", "添加至 \(targetLabel)"))
                    .font(.system(size: 12.5, weight: .bold))
                Spacer()
                Text(l10n.t("\(filteredChampions.count)명", "\(filteredChampions.count)", "\(filteredChampions.count) 名"))
                    .font(.system(size: 10.5, design: .monospaced))
                    .foregroundStyle(.secondary)
            }

            CompactSearchField(
                placeholder: l10n.t("이름 · 영문 · 초성 검색", "Search champion...", "搜索英雄..."),
                text: $query,
                width: 356,
                onSubmit: {
                    if let first = filteredChampions.first {
                        onSelect(first)
                        query = ""
                    }
                }
            )

            HStack(spacing: 4) {
                RolePillButton(title: l10n.t("전체", "All", "全部"), icon: "square.grid.2x2", isSelected: filterRole == nil) {
                    filterRole = nil
                }
                ForEach(Role.allCases) { role in
                    RolePillButton(title: role.localizedName(l10n.language), icon: role.sfSymbol, isSelected: filterRole == role) {
                        filterRole = role
                    }
                }
            }

            ScrollView {
                LazyVGrid(columns: columns, spacing: 8) {
                    ForEach(filteredChampions) { champ in
                        Button {
                            onSelect(champ)
                            query = ""
                        } label: {
                            VStack(spacing: 5) {
                                ChampionBadge(champion: champ, size: 36)
                                Text(champ.localizedName(l10n.language))
                                    .font(.system(size: 10.5, weight: .medium))
                                    .foregroundStyle(.primary)
                                    .lineLimit(1)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 7)
                            .padding(.horizontal, 4)
                            .background(Color.primary.opacity(0.04), in: RoundedRectangle(cornerRadius: 8))
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.primary.opacity(0.08), lineWidth: 1)
                            )
                            .contentShape(RoundedRectangle(cornerRadius: 8))
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.vertical, 2)
            }
        }
        .padding(14)
        .frame(width: 384, height: 420)
    }
}

struct TeamPlayGuideBanner: View {
    @ObservedObject private var l10n = LanguageManager.shared
    let tips: [String]
    @Binding var isExpanded: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Button {
                withAnimation(.snappy(duration: 0.2)) {
                    isExpanded.toggle()
                }
            } label: {
                HStack(spacing: 6) {
                    Image(systemName: "sparkles")
                        .font(.system(size: 10.5, weight: .semibold))
                        .foregroundStyle(.blue)

                    if isExpanded {
                        Text(l10n.t("조합 맞춤 플레이 가이드", "Team Comp Game Plan", "阵容运营指南"))
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundStyle(.blue)
                        Spacer()
                    } else {
                        Text(tips[0])
                            .font(.system(size: 11.5, weight: .medium))
                            .foregroundStyle(.primary.opacity(0.9))
                            .lineLimit(1)
                        Spacer(minLength: 4)
                        if tips.count > 1 {
                            Text("+\(tips.count - 1)")
                                .font(.system(size: 9.5, weight: .bold, design: .monospaced))
                                .foregroundStyle(.blue)
                                .padding(.horizontal, 5)
                                .padding(.vertical, 1.5)
                                .background(Color.blue.opacity(0.14), in: Capsule())
                        }
                    }

                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                        .font(.system(size: 9.5, weight: .semibold))
                        .foregroundStyle(.secondary)
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)

            if isExpanded {
                VStack(alignment: .leading, spacing: 5) {
                    ForEach(Array(tips.enumerated()), id: \.offset) { _, tip in
                        HStack(alignment: .top, spacing: 6) {
                            Text("·")
                                .font(.system(size: 11, weight: .bold))
                                .foregroundStyle(.blue)
                            Text(tip)
                                .font(.system(size: 11.5))
                                .foregroundStyle(.primary.opacity(0.9))
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                }
                .padding(.top, 2)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.blue.opacity(0.06), in: RoundedRectangle(cornerRadius: 9))
        .overlay(
            RoundedRectangle(cornerRadius: 9)
                .stroke(Color.blue.opacity(0.18), lineWidth: 1)
        )
    }
}

struct BanRecommendationStrip: View {
    @ObservedObject private var l10n = LanguageManager.shared
    let bans: [BanRecommendation]

    var body: some View {
        HStack(spacing: 8) {
            HStack(spacing: 4) {
                Image(systemName: "hand.raised.fill")
                    .font(.system(size: 9.5, weight: .bold))
                Text(l10n.t("추천 밴", "Suggested Bans", "推荐禁用"))
                    .font(.system(size: 10.5, weight: .bold))
            }
            .foregroundStyle(.orange)
            .padding(.horizontal, 7)
            .padding(.vertical, 4)
            .background(Color.orange.opacity(0.12), in: RoundedRectangle(cornerRadius: 6))

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 6) {
                    ForEach(bans) { ban in
                        HStack(spacing: 5) {
                            ChampionBadge(champion: ban.champion, size: 17)
                            Text(ban.champion.localizedName(l10n.language))
                                .font(.system(size: 11, weight: .semibold))
                                .foregroundStyle(.primary)
                            Text(ban.reason)
                                .font(.system(size: 10, weight: .medium))
                                .foregroundStyle(.orange.opacity(0.9))
                        }
                        .padding(.leading, 4)
                        .padding(.trailing, 8)
                        .padding(.vertical, 3.5)
                        .background(Color.primary.opacity(0.04), in: Capsule())
                        .overlay(
                            Capsule().stroke(Color.orange.opacity(0.24), lineWidth: 1)
                        )
                        .help("\(ban.champion.localizedName(l10n.language)) · \(ban.reason)")
                    }
                }
            }
        }
    }
}

struct DiagnosticPill: View {
    let text: String
    let tint: Color

    var body: some View {
        Text(text)
            .font(.system(size: 10, weight: .semibold))
            .foregroundStyle(tint)
            .padding(.horizontal, 7)
            .padding(.vertical, 2.5)
            .background(tint.opacity(0.12), in: Capsule())
    }
}

// ============================================================================
// MARK: - 6. 공통 추천 리스트 (1위 강조 · 게이지 바) & 우측 스플래시 상세 패널
// ============================================================================

struct RecommendationListSection: View {
    let headerTitle: String
    let subtitle: String
    let recommendations: [RecommendationItem]
    let selectedItemID: String?
    let emptyMessage: String
    let showSynergyBadge: Bool
    let onSelect: (RecommendationItem) -> Void
    var onQuickAdd: ((Champion) -> Void)? = nil

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text(headerTitle)
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(.secondary)
                Spacer()
                Text(subtitle)
                    .font(.system(size: 11, design: .monospaced))
                    .foregroundStyle(.tertiary)
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 9)

            HairlineDivider()

            if recommendations.isEmpty {
                VStack(spacing: 8) {
                    Image(systemName: "tray")
                        .font(.system(size: 22))
                        .foregroundStyle(.tertiary)
                    Text(emptyMessage)
                        .font(.system(size: 12))
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding(24)
            } else {
                ScrollView {
                    LazyVStack(spacing: 6) {
                        ForEach(Array(recommendations.enumerated()), id: \.element.id) { index, item in
                            RecommendationRow(
                                rank: index + 1,
                                item: item,
                                isSelected: selectedItemID == item.id,
                                showSynergyBadge: showSynergyBadge,
                                onQuickAdd: onQuickAdd
                            )
                            .onTapGesture { onSelect(item) }
                        }
                    }
                    .padding(14)
                }
            }
        }
    }
}

struct RecommendationRow: View {
    @ObservedObject private var l10n = LanguageManager.shared
    let rank: Int
    let item: RecommendationItem
    let isSelected: Bool
    let showSynergyBadge: Bool
    var onQuickAdd: ((Champion) -> Void)? = nil

    @State private var isHovered: Bool = false

    private var isBest: Bool { rank == 1 }

    var body: some View {
        HStack(spacing: 11) {
            ZStack {
                if rank <= 3 {
                    RoundedRectangle(cornerRadius: 5)
                        .fill(rank == 1 ? item.champion.accentColor.opacity(0.18) : Color.primary.opacity(0.06))
                        .frame(width: 22, height: 22)
                }
                Text("\(rank)")
                    .font(.system(size: 11.5, weight: rank <= 3 ? .bold : .medium, design: .monospaced))
                    .foregroundStyle(rank == 1 ? item.champion.accentColor : (rank <= 3 ? Color.primary : Color.secondary.opacity(0.55)))
            }
            .frame(width: 22)

            ChampionBadge(champion: item.champion, size: 36)

            VStack(alignment: .leading, spacing: 3) {
                HStack(spacing: 6) {
                    Text(item.champion.localizedName(l10n.language))
                        .font(.system(size: 13.5, weight: .semibold))

                    if isBest {
                        Text("BEST")
                            .font(.system(size: 8.5, weight: .heavy, design: .monospaced))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 5)
                            .padding(.vertical, 1.5)
                            .background(item.champion.accentColor, in: Capsule())
                    }

                    Text(item.champion.roles.map { $0.localizedName(l10n.language) }.joined(separator: "·"))
                        .font(.system(size: 10, weight: .medium))
                        .foregroundStyle(.secondary)
                        .padding(.horizontal, 5)
                        .padding(.vertical, 1.5)
                        .background(Color.primary.opacity(0.055), in: RoundedRectangle(cornerRadius: 4))

                    Text(item.champion.localizedTier(l10n.language))
                        .font(.system(size: 10, weight: .medium))
                        .foregroundStyle(.secondary)
                }

                HStack(spacing: 6) {
                    ForEach(item.reasons, id: \.self) { reason in
                        Text(reason)
                            .font(.system(size: 11))
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                    }
                }
            }

            Spacer(minLength: 6)

            HStack(spacing: 8) {
                if showSynergyBadge {
                    DeltaPill(label: l10n.t("시너지", "SYN", "配合"), value: item.synergyDelta)
                    DeltaPill(label: l10n.t("카운터", "CTR", "克制"), value: item.counterDelta)
                } else if item.counterDelta != 0 {
                    DeltaPill(label: l10n.t("상성", "MATCH", "对线"), value: item.counterDelta)
                }

                VStack(alignment: .trailing, spacing: 4) {
                    Text(l10n.t("\(Int(item.totalScore.rounded()))점", "\(Int(item.totalScore.rounded()))", "\(Int(item.totalScore.rounded()))分"))
                        .font(.system(size: 13, weight: .bold, design: .monospaced))
                        .foregroundStyle(scoreColor(item.totalScore))

                    ScoreMiniBar(score: item.totalScore, color: scoreColor(item.totalScore))
                        .frame(width: 46, height: 3.5)
                }
                .frame(width: 48, alignment: .trailing)

                if let onQuickAdd {
                    Button {
                        onQuickAdd(item.champion)
                    } label: {
                        Image(systemName: "plus")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundStyle(.blue)
                            .frame(width: 24, height: 24)
                            .background(Color.blue.opacity(0.13), in: RoundedRectangle(cornerRadius: 6))
                            .overlay(
                                RoundedRectangle(cornerRadius: 6)
                                    .stroke(Color.blue.opacity(0.32), lineWidth: 1)
                            )
                            .contentShape(RoundedRectangle(cornerRadius: 6))
                    }
                    .buttonStyle(.plain)
                    .help(l10n.t("우리 팀 빈 슬롯에 바로 넣기", "Quick-add to open ally slot", "快速加入我方空位"))
                }
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 9)
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(rowBackgroundColor)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(rowBorderColor, lineWidth: isSelected ? 1.2 : 1)
        )
        .contentShape(Rectangle())
        .onHover { hovering in
            withAnimation(.snappy(duration: 0.14)) { isHovered = hovering }
        }
    }

    private var rowBackgroundColor: Color {
        if isSelected { return item.champion.accentColor.opacity(0.11) }
        if isHovered { return Color.primary.opacity(0.05) }
        if isBest { return item.champion.accentColor.opacity(0.045) }
        return Color.primary.opacity(0.02)
    }

    private var rowBorderColor: Color {
        if isSelected { return item.champion.accentColor.opacity(0.45) }
        if isBest { return item.champion.accentColor.opacity(0.24) }
        return Color.primary.opacity(0.07)
    }

    private func scoreColor(_ score: Double) -> Color {
        if score >= 75 { return .green }
        if score >= 55 { return .blue }
        if score >= 40 { return .primary }
        if score >= 25 { return .orange }
        return .red
    }
}

struct ScoreMiniBar: View {
    let score: Double
    let color: Color

    private var progress: CGFloat {
        let clamped = min(100.0, max(0.0, score))
        return CGFloat(clamped / 100.0)
    }

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(Color.primary.opacity(0.1))
                Capsule()
                    .fill(color.opacity(0.85))
                    .frame(width: max(4, geo.size.width * progress))
            }
        }
    }
}

struct ChampionHeroCard: View {
    @ObservedObject private var l10n = LanguageManager.shared
    let item: RecommendationItem

    @State private var splash: NSImage?
    @State private var loadedId: String?

    private var champ: Champion { item.champion }

    private var activeSplash: NSImage? {
        if let cached = ChampionIconCache.shared.cachedSplash(for: champ.id) {
            return cached
        }
        return loadedId == champ.id ? splash : nil
    }

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            GeometryReader { geo in
                if let image = activeSplash {
                    Image(nsImage: image)
                        .resizable()
                        .scaledToFill()
                        .frame(width: geo.size.width, height: geo.size.height, alignment: .top)
                        .clipped()
                } else {
                    LinearGradient(
                        colors: [champ.accentColor.opacity(0.45), Color.black.opacity(0.85)],
                        startPoint: .topTrailing,
                        endPoint: .bottomLeading
                    )
                }
            }

            LinearGradient(
                stops: [
                    .init(color: Color.black.opacity(0.18), location: 0.0),
                    .init(color: Color.black.opacity(0.55), location: 0.55),
                    .init(color: Color.black.opacity(0.88), location: 1.0)
                ],
                startPoint: .top,
                endPoint: .bottom
            )

            HStack(alignment: .bottom, spacing: 12) {
                ChampionBadge(champion: champ, size: 46)
                    .shadow(color: .black.opacity(0.45), radius: 6, y: 2)

                VStack(alignment: .leading, spacing: 3) {
                    HStack(alignment: .firstTextBaseline, spacing: 6) {
                        Text(champ.localizedName(l10n.language))
                            .font(.system(size: 19, weight: .bold))
                            .foregroundStyle(.white)
                        if l10n.language != .en {
                            Text(champ.englishName)
                                .font(.system(size: 11.5, weight: .medium))
                                .foregroundStyle(.white.opacity(0.7))
                        }
                    }

                    HStack(spacing: 6) {
                        ForEach(champ.roles) { role in
                            HStack(spacing: 3) {
                                Image(systemName: role.sfSymbol)
                                    .font(.system(size: 9.5, weight: .semibold))
                                Text(role.localizedName(l10n.language))
                                    .font(.system(size: 10.5, weight: .semibold))
                            }
                            .foregroundStyle(.white.opacity(0.92))
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(.white.opacity(0.16), in: Capsule())
                        }

                        Text(champ.localizedTier(l10n.language))
                            .font(.system(size: 10.5, weight: .bold))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(champ.accentColor.opacity(0.78), in: Capsule())
                    }
                }

                Spacer()

                ScoreRingBadge(score: item.totalScore, accent: champ.accentColor)
            }
            .padding(14)
        }
        .frame(height: 146)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.primary.opacity(0.12), lineWidth: 1)
        )
        .task(id: champ.id) {
            if let cached = ChampionIconCache.shared.cachedSplash(for: champ.id) {
                splash = cached
                loadedId = champ.id
                return
            }
            let fetched = await ChampionIconCache.shared.loadSplash(for: champ)
            guard !Task.isCancelled else { return }
            withAnimation(.easeOut(duration: 0.25)) {
                splash = fetched
                loadedId = champ.id
            }
        }
    }
}

struct ScoreRingBadge: View {
    let score: Double
    let accent: Color

    private var progress: CGFloat {
        CGFloat(min(1.0, max(0.0, score / 100.0)))
    }

    private var ringColor: Color {
        if score >= 75 { return .green }
        if score >= 55 { return accent }
        if score >= 35 { return .orange }
        return .red
    }

    var body: some View {
        ZStack {
            Circle()
                .fill(Color.black.opacity(0.45))
            Circle()
                .stroke(Color.white.opacity(0.18), lineWidth: 3)
            Circle()
                .trim(from: 0, to: progress)
                .stroke(ringColor, style: StrokeStyle(lineWidth: 3, lineCap: .round))
                .rotationEffect(.degrees(-90))

            VStack(spacing: -1) {
                Text("\(Int(score.rounded()))")
                    .font(.system(size: 14.5, weight: .bold, design: .monospaced))
                    .foregroundStyle(.white)
                Text("SCORE")
                    .font(.system(size: 7, weight: .bold, design: .monospaced))
                    .foregroundStyle(.white.opacity(0.65))
            }
        }
        .frame(width: 48, height: 48)
    }
}

struct QuickBriefCard: View {
    @ObservedObject private var l10n = LanguageManager.shared
    let item: RecommendationItem

    private var champ: Champion { item.champion }
    private var build: AdaptiveBuild { item.adaptiveBuild }

    private var tipBullets: [String] {
        guard let raw = item.highlightTip?.trimmingCharacters(in: .whitespacesAndNewlines),
              !raw.isEmpty else {
            return []
        }
        var result: [String] = []
        var buffer = ""
        for ch in raw {
            buffer.append(ch)
            if ch == "." || ch == "!" || ch == "?" || ch == "。" || ch == "！" || ch == "？" {
                let cleaned = buffer.trimmingCharacters(in: .whitespacesAndNewlines)
                if !cleaned.isEmpty { result.append(cleaned) }
                buffer = ""
            }
        }
        let tail = buffer.trimmingCharacters(in: .whitespacesAndNewlines)
        if !tail.isEmpty { result.append(tail) }
        return Array(result.prefix(3))
    }

    private var hasQuickChecks: Bool {
        build.earlyComponent != nil || build.bootsSwapped || build.spellSuggestion != nil
    }

    var body: some View {
        if !tipBullets.isEmpty || hasQuickChecks {
            VStack(alignment: .leading, spacing: 9) {
                HStack(spacing: 6) {
                    Image(systemName: build.isCustomMatchup ? "star.fill" : "bolt.fill")
                        .font(.system(size: 10.5, weight: .bold))
                        .foregroundStyle(champ.accentColor)
                    Text(build.isCustomMatchup ? l10n.t("1초 밴픽 요약 · 전용 공략", "Quick Brief · Matchup Guide", "速览 · 专属对线攻略") : l10n.t("1초 밴픽 요약", "Quick Brief", "速览要点"))
                        .font(.system(size: 10.5, weight: .bold))
                        .foregroundStyle(champ.accentColor)
                    Spacer()
                    if let firstTag = build.situationalTags.first, !build.isCustomMatchup {
                        Text(firstTag)
                            .font(.system(size: 9.5, weight: .semibold))
                            .foregroundStyle(champ.accentColor)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(champ.accentColor.opacity(0.14), in: Capsule())
                    }
                }

                if hasQuickChecks {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 6) {
                            if let early = build.earlyComponent {
                                quickPill(icon: "bag.fill", label: l10n.t("첫 귀환", "1st Back", "首次回城"), value: GameDataL10n.item(early, lang: l10n.language), tint: .orange)
                            }
                            if build.bootsSwapped {
                                quickPill(icon: "figure.walk", label: l10n.t("신발", "Boots", "鞋子"), value: GameDataL10n.item(build.boots, lang: l10n.language), tint: .orange)
                            }
                            if let spell = build.spellSuggestion {
                                quickPill(icon: "flame.fill", label: l10n.t("스펠", "Spell", "召唤师技能"), value: spell, tint: .blue)
                            }
                        }
                    }
                }

                if !tipBullets.isEmpty {
                    VStack(alignment: .leading, spacing: 5) {
                        ForEach(Array(tipBullets.enumerated()), id: \.offset) { idx, line in
                            HStack(alignment: .top, spacing: 7) {
                                Circle()
                                    .fill(idx == 0 ? champ.accentColor : Color.secondary.opacity(0.6))
                                    .frame(width: 4.5, height: 4.5)
                                    .padding(.top, 5.5)
                                Text(line)
                                    .font(.system(size: 12, weight: idx == 0 ? .semibold : .regular))
                                    .foregroundStyle(idx == 0 ? Color.primary : Color.primary.opacity(0.86))
                                    .lineSpacing(2)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                        }
                    }
                }
            }
            .padding(12)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(champ.accentColor.opacity(0.08), in: RoundedRectangle(cornerRadius: 11))
            .overlay(
                RoundedRectangle(cornerRadius: 11)
                    .stroke(champ.accentColor.opacity(0.28), lineWidth: 1)
            )
        }
    }

    private func quickPill(icon: String, label: String, value: String, tint: Color) -> some View {
        HStack(spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 9, weight: .bold))
            Text("\(label) · \(value)")
                .font(.system(size: 10, weight: .semibold))
        }
        .foregroundStyle(tint)
        .padding(.horizontal, 7.5)
        .padding(.vertical, 3.5)
        .background(tint.opacity(0.13), in: Capsule())
    }
}

struct ChampionDetailPanel: View {
    @ObservedObject private var l10n = LanguageManager.shared
    let item: RecommendationItem?

    var body: some View {
        if let item {
            let champ = item.champion
            let build = item.adaptiveBuild

            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    ChampionHeroCard(item: item)

                    QuickBriefCard(item: item)

                    VStack(alignment: .leading, spacing: 9) {
                        SectionMicroLabel(title: l10n.t("1. 추천 핵심 빌드", "1. Core Build & Runes", "1. 推荐核心出装"))

                        DetailCard {
                            HStack(spacing: 10) {
                                KeystoneRuneIconView(
                                    runeName: build.keystoneRune,
                                    accent: champ.accentColor,
                                    size: 38
                                )

                                VStack(alignment: .leading, spacing: 2) {
                                    Text(l10n.t("핵심 룬", "Keystone", "基石符文"))
                                        .font(.system(size: 10, weight: .medium))
                                        .foregroundStyle(.secondary)
                                    Text(GameDataL10n.rune(build.keystoneRune, lang: l10n.language))
                                        .font(.system(size: 13.5, weight: .bold))
                                    Text(GameDataL10n.runeTree(build.runeTree, lang: l10n.language))
                                        .font(.system(size: 11))
                                        .foregroundStyle(.secondary)
                                }
                                Spacer()
                            }
                        }

                        DetailCard {
                            VStack(alignment: .leading, spacing: 10) {
                                HStack {
                                    Text(l10n.t("1 → 3코어 아이템 빌드", "Core Items (1 → 3)", "核心三件套"))
                                        .font(.system(size: 10.5, weight: .semibold))
                                        .foregroundStyle(.secondary)
                                    Spacer()
                                    HStack(spacing: 5) {
                                        if build.bootsSwapped {
                                            Text(l10n.t("맞춤", "Flex", "适配"))
                                                .font(.system(size: 9, weight: .bold))
                                                .foregroundStyle(.orange)
                                                .padding(.horizontal, 5)
                                                .padding(.vertical, 1.5)
                                                .background(Color.orange.opacity(0.14), in: Capsule())
                                        }
                                        ItemIconView(itemName: build.boots, size: 18, cornerRadius: 4)
                                        Text(GameDataL10n.item(build.boots, lang: l10n.language))
                                            .font(.system(size: 10.5, weight: build.bootsSwapped ? .semibold : .medium))
                                            .foregroundStyle(build.bootsSwapped ? Color.primary : Color.secondary)
                                    }
                                }

                                if build.earlyComponent != nil || !build.situationalTags.isEmpty {
                                    ScrollView(.horizontal, showsIndicators: false) {
                                        HStack(spacing: 5) {
                                            if let early = build.earlyComponent {
                                                HStack(spacing: 4) {
                                                    ItemIconView(itemName: early, size: 15, cornerRadius: 3)
                                                    Text(l10n.t("첫 귀환 · \(GameDataL10n.item(early, lang: l10n.language))", "1st Back · \(GameDataL10n.item(early, lang: l10n.language))", "首次回城 · \(GameDataL10n.item(early, lang: l10n.language))"))
                                                        .font(.system(size: 9.5, weight: .semibold))
                                                        .foregroundStyle(.orange)
                                                }
                                                .padding(.leading, 4)
                                                .padding(.trailing, 7)
                                                .padding(.vertical, 2.5)
                                                .background(Color.orange.opacity(0.12), in: Capsule())
                                            }
                                            ForEach(build.situationalTags, id: \.self) { tag in
                                                Text(tag)
                                                    .font(.system(size: 9.5, weight: .semibold))
                                                    .foregroundStyle(champ.accentColor)
                                                    .padding(.horizontal, 7)
                                                    .padding(.vertical, 2.5)
                                                    .background(champ.accentColor.opacity(0.12), in: Capsule())
                                            }
                                        }
                                    }
                                }

                                VStack(alignment: .leading, spacing: 0) {
                                    ForEach(Array(build.coreItems.enumerated()), id: \.offset) { idx, itemName in
                                        let isSwapped = (build.swappedItemIndex == idx)
                                        HStack(spacing: 9) {
                                            Text("\(idx + 1)")
                                                .font(.system(size: 10.5, weight: .bold, design: .monospaced))
                                                .foregroundStyle(isSwapped ? Color.orange : Color.secondary)
                                                .frame(width: 12, alignment: .center)

                                            ItemIconView(
                                                itemName: itemName,
                                                size: 26,
                                                cornerRadius: 6,
                                                borderTint: isSwapped ? Color.orange.opacity(0.55) : Color.primary.opacity(0.14)
                                            )

                                            Text(GameDataL10n.item(itemName, lang: l10n.language))
                                                .font(.system(size: 12.5, weight: isSwapped ? .bold : .medium))
                                                .foregroundStyle(Color.primary.opacity(isSwapped ? 1.0 : 0.92))

                                            Spacer()

                                            if isSwapped {
                                                Text(l10n.t("상대 맞춤", "Tech", "对局适配"))
                                                    .font(.system(size: 9.5, weight: .semibold))
                                                    .foregroundStyle(.orange)
                                                    .padding(.horizontal, 6)
                                                    .padding(.vertical, 2)
                                                    .background(Color.orange.opacity(0.12), in: Capsule())
                                            }
                                        }
                                        .padding(.vertical, 5.5)

                                        if idx < build.coreItems.count - 1 {
                                            HairlineDivider()
                                                .padding(.leading, 47)
                                        }
                                    }
                                }
                            }
                        }
                    }

                    VStack(alignment: .leading, spacing: 9) {
                        SectionMicroLabel(title: l10n.t("2. 스펠 및 스킬 마스터", "2. Spells & Skill Order", "2. 召唤师技能与加点"))

                        HStack(alignment: .top, spacing: 10) {
                            DetailCard {
                                VStack(alignment: .leading, spacing: 8) {
                                    HStack(spacing: 4) {
                                        Text(l10n.t("소환사 주문", "Summoner Spells", "召唤师技能"))
                                            .font(.system(size: 10, weight: .medium))
                                            .foregroundStyle(.secondary)
                                        Spacer(minLength: 2)
                                        if let spellHint = build.spellSuggestion {
                                            Text(spellHint)
                                                .font(.system(size: 8.5, weight: .semibold))
                                                .foregroundStyle(.blue)
                                                .padding(.horizontal, 5)
                                                .padding(.vertical, 1.5)
                                                .background(Color.blue.opacity(0.12), in: Capsule())
                                        }
                                    }

                                    HStack(spacing: 8) {
                                        ForEach(build.spells, id: \.self) { spell in
                                            SummonerSpellIconView(spellName: spell, size: 30)
                                        }
                                    }
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                            }
                            .frame(width: 146)

                            DetailCard {
                                VStack(alignment: .leading, spacing: 8) {
                                    Text(l10n.t("스킬 마스터", "Skill Priority", "技能主副加点"))
                                        .font(.system(size: 10, weight: .medium))
                                        .foregroundStyle(.secondary)

                                    HStack(spacing: 6) {
                                        ForEach(Array(champ.build.skillMasterOrder.enumerated()), id: \.offset) { idx, key in
                                            SkillMasterIconView(
                                                champion: champ,
                                                skillKey: key,
                                                isPrimary: idx == 0,
                                                accent: champ.accentColor,
                                                size: 30
                                            )
                                            if idx < champ.build.skillMasterOrder.count - 1 {
                                                Image(systemName: "chevron.right")
                                                    .font(.system(size: 9, weight: .semibold))
                                                    .foregroundStyle(.tertiary)
                                            }
                                        }
                                    }
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                            }
                        }
                    }

                    VStack(alignment: .leading, spacing: 9) {
                        SectionMicroLabel(title: l10n.t("3. \(champ.localizedName(l10n.language)) 기본 운용 및 한타 팁", "3. \(champ.localizedName(l10n.language)) Fundamentals & Teamfight", "3. \(champ.localizedName(l10n.language)) 基础运营与团战思路"))

                        DetailCard {
                            VStack(alignment: .leading, spacing: 10) {
                                ForEach(Array(champ.localizedGeneralTips(l10n.language).prefix(3).enumerated()), id: \.offset) { idx, tip in
                                    HStack(alignment: .top, spacing: 8) {
                                        Text("0\(idx + 1)")
                                            .font(.system(size: 10, weight: .bold, design: .monospaced))
                                            .foregroundStyle(champ.accentColor)
                                            .padding(.top, 2)
                                        Text(tip)
                                            .font(.system(size: 12))
                                            .lineSpacing(3)
                                            .fixedSize(horizontal: false, vertical: true)
                                    }
                                    if idx < min(3, champ.tips.count) - 1 {
                                        HairlineDivider()
                                    }
                                }
                            }
                        }
                    }
                }
                .padding(18)
            }
            .id(champ.id)
            .transition(.opacity)
        } else {
            VStack(spacing: 10) {
                Image(systemName: "sidebar.right")
                    .font(.system(size: 24))
                    .foregroundStyle(.tertiary)
                Text(l10n.t("추천 목록에서 챔피언을 선택하면\n핵심 빌드와 실전 팁이 표시됩니다.", "Select a champion from the list\nto view builds and laning tips.", "在左侧选择英雄\n查看推荐出装与对线技巧。"))
                    .font(.system(size: 12))
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}

// ============================================================================
// MARK: - 7. 공통 미니멀 UI 컴포넌트 및 이미지 캐시
// ============================================================================

struct ShortcutGuidePopover: View {
    @ObservedObject private var l10n = LanguageManager.shared

    private var shortcuts: [(keys: String, desc: String)] {
        [
            ("⌘ K", l10n.t("챔피언 검색창 즉시 포커스", "Focus champion search", "聚焦英雄搜索框")),
            ("Tab", l10n.t("우리 팀 ↔ 상대 팀 전환 (검색 중)", "Toggle Ally ↔ Enemy (while searching)", "切换我方 ↔ 敌方（搜索时）")),
            ("↵", l10n.t("검색 1순위 챔피언 즉시 추가", "Quick-add top search match", "快速添加首个搜索结果")),
            ("⌘ N", l10n.t("현재 탭 조합 초기화 (새 판)", "Reset current draft (new game)", "重置当前阵容（新一局）")),
            ("⌘ 1 · 2 · 3", l10n.t("카운터 · 팀 조합 · 매치업 탭 이동", "Switch Counter · Draft · Matchup tabs", "切换克制 · 阵容 · 对局标签页"))
        ]
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 6) {
                Image(systemName: "bolt.fill")
                    .font(.system(size: 11, weight: .bold))
                    .foregroundStyle(.blue)
                Text(l10n.t("10초 밴픽 단축키", "Quick Draft Shortcuts", "快速禁选快捷键"))
                    .font(.system(size: 12.5, weight: .bold))
            }

            VStack(alignment: .leading, spacing: 7) {
                ForEach(shortcuts, id: \.keys) { item in
                    HStack(spacing: 10) {
                        Text(item.keys)
                            .font(.system(size: 10.5, weight: .bold, design: .monospaced))
                            .foregroundStyle(.primary)
                            .frame(width: 72, alignment: .center)
                            .padding(.vertical, 3)
                            .background(Color.primary.opacity(0.08), in: RoundedRectangle(cornerRadius: 5))
                            .overlay(
                                RoundedRectangle(cornerRadius: 5)
                                    .stroke(Color.primary.opacity(0.12), lineWidth: 1)
                            )

                        Text(item.desc)
                            .font(.system(size: 11.5))
                            .foregroundStyle(.secondary)

                        Spacer(minLength: 0)
                    }
                }
            }
        }
        .padding(14)
        .frame(width: 295)
    }
}

struct CompactSearchField: View {
    let placeholder: String
    @Binding var text: String
    let width: CGFloat
    var focusTrigger: Int = 0
    var onSubmit: (() -> Void)? = nil

    @FocusState private var isFocused: Bool

    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 11))
                .foregroundStyle(.secondary)
            TextField(placeholder, text: $text)
                .textFieldStyle(.plain)
                .font(.system(size: 11.5))
                .focused($isFocused)
                .onSubmit { onSubmit?() }
                .onChange(of: focusTrigger) { _, _ in
                    isFocused = true
                }
            if !text.isEmpty {
                Button {
                    withAnimation(.snappy(duration: 0.16)) {
                        text = ""
                    }
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 11))
                        .foregroundStyle(.secondary)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 9)
        .padding(.vertical, 5.5)
        .frame(width: width)
        .background(Color.primary.opacity(0.05), in: RoundedRectangle(cornerRadius: 8))
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color.primary.opacity(0.1), lineWidth: 1)
        )
    }
}

struct SkillIconInfo: Hashable, Sendable {
    let imageName: String
    let displayName: String
}

private struct DDragonItemListResponse: Decodable, Sendable {
    let data: [String: DDragonItemEntry]
}

private struct DDragonItemEntry: Decodable, Sendable {
    let name: String
    let image: DDragonImageInfo
    let maps: [String: Bool]?
    let inStore: Bool?
}

private struct DDragonImageInfo: Decodable, Sendable {
    let full: String
}

private struct DDragonChampionDetailResponse: Decodable, Sendable {
    let data: [String: DDragonChampionDetail]
}

private struct DDragonChampionDetail: Decodable, Sendable {
    let spells: [DDragonSpellDetail]
}

private struct DDragonSpellDetail: Decodable, Sendable {
    let name: String
    let image: DDragonImageInfo
}

private struct DDragonRuneTree: Decodable, Sendable {
    let slots: [DDragonRuneSlot]
}

private struct DDragonRuneSlot: Decodable, Sendable {
    let runes: [DDragonRuneEntry]
}

private struct DDragonRuneEntry: Decodable, Sendable {
    let name: String
    let icon: String
}

@MainActor
final class ChampionIconCache {
    static let shared = ChampionIconCache()

    private let iconCache = NSCache<NSString, NSImage>()
    private let splashCache = NSCache<NSString, NSImage>()
    private let loadingCache = NSCache<NSString, NSImage>()
    private let assetCache = NSCache<NSString, NSImage>()

    private var ddragonVersion: String?
    private var versionTask: Task<String, Never>?

    private var itemImageMap: [String: String]?
    private var itemCatalogTask: Task<[String: String], Never>?

    private var runeIconMap: [String: String]?
    private var runeCatalogTask: Task<[String: String], Never>?

    private static let runeAliases: [String: String] = [
        "집공": "집중공격",
        "치속": "치명적속도",
        "기발": "기민한발놀림",
        "착취": "착취의손아귀",
        "유성": "신비로운유성",
        "콩콩이": "콩콩이소환",
        "어수": "어둠의수확",
        "봉풀주": "봉인풀린주문서",
        "빙결": "빙결강화",
        "선공": "선제공격",
        "칼날비": "칼날비",
        "감전": "감전",
        "난입": "난입",
        "여진": "여진",
        "수호자": "수호자",
        "정복자": "정복자"
    ]

    private var championSkillMap: [String: [String: SkillIconInfo]] = [:]
    private var championSkillTasks: [String: Task<[String: SkillIconInfo], Never>] = [:]

    private static let ddragonKeyOverrides: [String: String] = [
        "wukong": "MonkeyKing",
        "monkeyking": "MonkeyKing",
        "renata": "Renata",
        "renataglasc": "Renata",
        "nunu": "Nunu",
        "nunuwillump": "Nunu",
        "leblanc": "Leblanc",
        "chogath": "Chogath",
        "kaisa": "Kaisa",
        "khazix": "Khazix",
        "velkoz": "Velkoz",
        "belveth": "Belveth",
        "kogmaw": "KogMaw",
        "reksai": "RekSai",
        "ksante": "KSante",
        "drmundo": "DrMundo",
        "jarvaniv": "JarvanIV",
        "leesin": "LeeSin",
        "masteryi": "MasterYi",
        "missfortune": "MissFortune",
        "tahmkench": "TahmKench",
        "twistedfate": "TwistedFate",
        "xinzhao": "XinZhao",
        "aurelionsol": "AurelionSol",
        "fiddlesticks": "Fiddlesticks"
    ]

    private static let summonerSpellKeys: [String: String] = [
        "점멸": "SummonerFlash",
        "점화": "SummonerDot",
        "순간이동": "SummonerTeleport",
        "텔포": "SummonerTeleport",
        "텔레포트": "SummonerTeleport",
        "강타": "SummonerSmite",
        "유체화": "SummonerHaste",
        "탈진": "SummonerExhaust",
        "회복": "SummonerHeal",
        "방어막": "SummonerBarrier",
        "정화": "SummonerBoost",
        "flash": "SummonerFlash",
        "ignite": "SummonerDot",
        "teleport": "SummonerTeleport",
        "smite": "SummonerSmite",
        "ghost": "SummonerHaste",
        "exhaust": "SummonerExhaust",
        "heal": "SummonerHeal",
        "barrier": "SummonerBarrier",
        "cleanse": "SummonerBoost"
    ]

    private static let itemAliases: [String: String] = [
        "아이오니아장화": "명석함의아이오니아장화",
        "루덴의폭풍": "루덴의동반자",
        "루덴": "루덴의동반자",
        "리안드리": "리안드리의고통",
        "라바돈": "라바돈의죽음모자",
        "존야": "존야의모래시계",
        "가엔": "수호천사",
        "몰왕": "몰락한왕의검",
        "몰왕검": "몰락한왕의검",
        "블클": "칠흑의양날도끼",
        "트포": "삼위일체",
        "인피": "무한의대검",
        "도미닉": "도미닉경의인사",
        "필멸자": "필멸자의운명",
        "모렐로": "모렐로노미콘",
        "공허": "공허의지팡이",
        "구인수": "구인수의격노검",
        "크라켄": "크라켄학살자",
        "고연포": "고속연사포",
        "솔라리": "강철의솔라리펜던트",
        "미카엘": "미카엘의축복",
        "월석": "월석재생기",
        "슈렐리아": "슈렐리아의군가",
        "워모그": "워모그의갑옷",
        "란두인": "란두인의예언",
        "스테락": "스테락의도전",
        "쇼진": "쇼진의창",
        "요우무": "요우무의유령검",
        "세릴다": "세릴다의원한",
        "거드라": "거대한히드라",
        "굶드라": "굶주린히드라",
        "대천사": "대천사의지팡이",
        "영겁": "영겁의지팡이",
        "내셔": "내셔의이빨",
        "균열": "균열생성기"
    ]

    func cachedImage(for id: String) -> NSImage? {
        iconCache.object(forKey: id as NSString)
    }

    func cachedSplash(for id: String) -> NSImage? {
        splashCache.object(forKey: id as NSString)
    }

    func cachedLoadingArt(for id: String) -> NSImage? {
        loadingCache.object(forKey: id as NSString)
    }

    func cachedAsset(for key: String) -> NSImage? {
        assetCache.object(forKey: key as NSString)
    }

    func loadImage(for champion: Champion) async -> NSImage? {
        if let cached = iconCache.object(forKey: champion.id as NSString) {
            return cached
        }

        let version = await resolveVersion()
        let key = ddragonKey(for: champion)
        guard let url = URL(string: "https://ddragon.leagueoflegends.com/cdn/\(version)/img/champion/\(key).png") else {
            return nil
        }

        guard let data = await ImageDiskCache.shared.imageData(for: url),
              let image = NSImage(data: data) else {
            return nil
        }
        iconCache.setObject(image, forKey: champion.id as NSString)
        return image
    }

    func loadSplash(for champion: Champion) async -> NSImage? {
        if let cached = splashCache.object(forKey: champion.id as NSString) {
            return cached
        }

        let key = ddragonKey(for: champion)
        let candidateKeys = (key == "Fiddlesticks") ? ["Fiddlesticks", "FiddleSticks"] : [key]

        for candidate in candidateKeys {
            guard let url = URL(string: "https://ddragon.leagueoflegends.com/cdn/img/champion/splash/\(candidate)_0.jpg") else {
                continue
            }
            if let data = await ImageDiskCache.shared.imageData(for: url),
               let image = NSImage(data: data) {
                splashCache.setObject(image, forKey: champion.id as NSString)
                return image
            }
        }
        return nil
    }

    func loadLoadingArt(for champion: Champion) async -> NSImage? {
        if let cached = loadingCache.object(forKey: champion.id as NSString) {
            return cached
        }

        let key = ddragonKey(for: champion)
        let candidateKeys = (key == "Fiddlesticks") ? ["Fiddlesticks", "FiddleSticks"] : [key]

        for candidate in candidateKeys {
            guard let url = URL(string: "https://ddragon.leagueoflegends.com/cdn/img/champion/loading/\(candidate)_0.jpg") else {
                continue
            }
            if let data = await ImageDiskCache.shared.imageData(for: url),
               let image = NSImage(data: data) {
                loadingCache.setObject(image, forKey: champion.id as NSString)
                return image
            }
        }

        if let fallback = await loadSplash(for: champion) {
            loadingCache.setObject(fallback, forKey: champion.id as NSString)
            return fallback
        }
        return nil
    }

    func loadSummonerSpellImage(for spellName: String) async -> NSImage? {
        let normalized = normalizeLookup(spellName)
        let cacheKey = "spell:\(normalized)"
        if let cached = assetCache.object(forKey: cacheKey as NSString) {
            return cached
        }

        guard let ddragonSpell = Self.summonerSpellKeys[normalized] else { return nil }
        let version = await resolveVersion()
        guard let url = URL(string: "https://ddragon.leagueoflegends.com/cdn/\(version)/img/spell/\(ddragonSpell).png") else {
            return nil
        }

        return await fetchAndCacheAsset(url: url, cacheKey: cacheKey)
    }

    func loadItemImage(for itemName: String) async -> NSImage? {
        let normalized = normalizeLookup(itemName)
        let cacheKey = "item:\(normalized)"
        if let cached = assetCache.object(forKey: cacheKey as NSString) {
            return cached
        }

        let catalog = await resolveItemCatalog()
        let lookupKey = Self.itemAliases[normalized] ?? normalized
        let imageFile = catalog[lookupKey]
            ?? catalog[normalized]
            ?? catalog.first(where: { $0.key.contains(lookupKey) || lookupKey.contains($0.key) })?.value

        guard let imageFile else { return nil }
        let version = await resolveVersion()
        guard let url = URL(string: "https://ddragon.leagueoflegends.com/cdn/\(version)/img/item/\(imageFile)") else {
            return nil
        }

        return await fetchAndCacheAsset(url: url, cacheKey: cacheKey)
    }

    func loadSkill(for champion: Champion, key: String) async -> (image: NSImage?, displayName: String?) {
        let upperKey = key.uppercased()
        let infoMap = await resolveChampionSkills(for: champion)
        guard let info = infoMap[upperKey] else { return (nil, nil) }

        let cacheKey = "skill:\(champion.id):\(upperKey)"
        if let cached = assetCache.object(forKey: cacheKey as NSString) {
            return (cached, info.displayName)
        }

        let version = await resolveVersion()
        guard let url = URL(string: "https://ddragon.leagueoflegends.com/cdn/\(version)/img/spell/\(info.imageName)") else {
            return (nil, info.displayName)
        }

        let image = await fetchAndCacheAsset(url: url, cacheKey: cacheKey)
        return (image, info.displayName)
    }

    func loadRuneImage(for keystoneName: String) async -> NSImage? {
        let normalized = normalizeLookup(keystoneName)
        let cacheKey = "rune:\(normalized)"
        if let cached = assetCache.object(forKey: cacheKey as NSString) {
            return cached
        }

        let catalog = await resolveRuneCatalog()
        let lookupKey = Self.runeAliases[normalized] ?? normalized
        let iconPath = catalog[lookupKey]
            ?? catalog[normalized]
            ?? catalog.first(where: { $0.key.contains(lookupKey) || lookupKey.contains($0.key) })?.value

        guard let iconPath,
              let url = URL(string: "https://ddragon.leagueoflegends.com/cdn/img/\(iconPath)") else {
            return nil
        }

        return await fetchAndCacheAsset(url: url, cacheKey: cacheKey)
    }

    private func fetchAndCacheAsset(url: URL, cacheKey: String) async -> NSImage? {
        if let data = await ImageDiskCache.shared.imageData(for: url),
           let image = NSImage(data: data) {
            assetCache.setObject(image, forKey: cacheKey as NSString)
            return image
        }
        do {
            let (data, response) = try await URLSession.shared.data(from: url)
            guard let http = response as? HTTPURLResponse, http.statusCode == 200,
                  let image = NSImage(data: data) else {
                return nil
            }
            assetCache.setObject(image, forKey: cacheKey as NSString)
            return image
        } catch {
            return nil
        }
    }

    private nonisolated static func fetchCachedJSON(url: URL, cacheFileName: String) async -> Data? {
        let cacheDir = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask).first?
            .appendingPathComponent("VantageJSONCache", isDirectory: true)
        let fileURL = cacheDir?.appendingPathComponent(cacheFileName)

        if let fileURL, let cached = try? Data(contentsOf: fileURL), !cached.isEmpty {
            return cached
        }

        do {
            let (data, response) = try await URLSession.shared.data(from: url)
            guard let http = response as? HTTPURLResponse, http.statusCode == 200, !data.isEmpty else {
                return nil
            }
            if let fileURL, let cacheDir {
                try? FileManager.default.createDirectory(at: cacheDir, withIntermediateDirectories: true)
                try? data.write(to: fileURL, options: .atomic)
            }
            return data
        } catch {
            return nil
        }
    }

    private func resolveRuneCatalog() async -> [String: String] {
        if let runeIconMap, !runeIconMap.isEmpty { return runeIconMap }
        if let existingTask = runeCatalogTask { return await existingTask.value }

        let version = await resolveVersion()
        let task = Task<[String: String], Never> {
            guard let url = URL(string: "https://ddragon.leagueoflegends.com/cdn/\(version)/data/ko_KR/runesReforged.json"),
                  let data = await Self.fetchCachedJSON(url: url, cacheFileName: "runes_\(version).json"),
                  let trees = try? JSONDecoder().decode([DDragonRuneTree].self, from: data) else {
                return [:]
            }

            var map: [String: String] = [:]
            for tree in trees {
                for slot in tree.slots {
                    for rune in slot.runes {
                        let key = Self.normalizeStatic(rune.name)
                        if !key.isEmpty && map[key] == nil {
                            map[key] = rune.icon
                        }
                    }
                }
            }
            return map
        }

        runeCatalogTask = task
        let resolved = await task.value
        runeCatalogTask = nil
        if !resolved.isEmpty { runeIconMap = resolved }
        return resolved
    }

    private func resolveItemCatalog() async -> [String: String] {
        if let itemImageMap, !itemImageMap.isEmpty { return itemImageMap }
        if let existingTask = itemCatalogTask { return await existingTask.value }

        let version = await resolveVersion()
        let task = Task<[String: String], Never> {
            guard let url = URL(string: "https://ddragon.leagueoflegends.com/cdn/\(version)/data/ko_KR/item.json"),
                  let data = await Self.fetchCachedJSON(url: url, cacheFileName: "items_\(version).json"),
                  let decoded = try? JSONDecoder().decode(DDragonItemListResponse.self, from: data) else {
                return [:]
            }

            var bestMap: [String: (priority: Int, file: String)] = [:]
            for (itemID, entry) in decoded.data {
                let key = Self.normalizeStatic(entry.name)
                guard !key.isEmpty else { continue }
                let isSR = (entry.maps?["11"] == true)
                let purchasable = (entry.inStore != false)
                let priority = (isSR ? 4 : 0) + (purchasable ? 2 : 0) + (itemID.count == 4 ? 1 : 0)
                if let current = bestMap[key] {
                    if priority > current.priority {
                        bestMap[key] = (priority, entry.image.full)
                    }
                } else {
                    bestMap[key] = (priority, entry.image.full)
                }
            }
            return bestMap.mapValues(\.file)
        }

        itemCatalogTask = task
        let resolved = await task.value
        itemCatalogTask = nil
        if !resolved.isEmpty { itemImageMap = resolved }
        return resolved
    }

    private func resolveChampionSkills(for champion: Champion) async -> [String: SkillIconInfo] {
        if let cached = championSkillMap[champion.id], !cached.isEmpty { return cached }
        if let existingTask = championSkillTasks[champion.id] { return await existingTask.value }

        let version = await resolveVersion()
        let champKey = ddragonKey(for: champion)

        let task = Task<[String: SkillIconInfo], Never> {
            guard let url = URL(string: "https://ddragon.leagueoflegends.com/cdn/\(version)/data/ko_KR/champion/\(champKey).json"),
                  let data = await Self.fetchCachedJSON(url: url, cacheFileName: "skill_\(version)_\(champKey).json"),
                  let decoded = try? JSONDecoder().decode(DDragonChampionDetailResponse.self, from: data),
                  let detail = decoded.data.values.first else {
                return [:]
            }

            let keys = ["Q", "W", "E", "R"]
            var result: [String: SkillIconInfo] = [:]
            for (idx, spell) in detail.spells.prefix(4).enumerated() {
                result[keys[idx]] = SkillIconInfo(imageName: spell.image.full, displayName: spell.name)
            }
            return result
        }

        championSkillTasks[champion.id] = task
        let resolved = await task.value
        championSkillTasks.removeValue(forKey: champion.id)
        if !resolved.isEmpty { championSkillMap[champion.id] = resolved }
        return resolved
    }

    private func resolveVersion() async -> String {
        if let ddragonVersion { return ddragonVersion }
        if let existingTask = versionTask { return await existingTask.value }

        let fallback = UserDefaults.standard.string(forKey: "vantage_verified_ddragon_version")
            ?? PatchSyncManager.shared.ddragonVersion

        let task = Task<String, Never> {
            guard let url = URL(string: "https://ddragon.leagueoflegends.com/api/versions.json"),
                  let (data, response) = try? await URLSession.shared.data(from: url),
                  let http = response as? HTTPURLResponse, http.statusCode == 200,
                  let versions = try? JSONDecoder().decode([String].self, from: data),
                  let latest = versions.first else {
                return fallback
            }
            UserDefaults.standard.set(latest, forKey: "vantage_verified_ddragon_version")
            return latest
        }
        versionTask = task
        let resolved = await task.value
        versionTask = nil
        ddragonVersion = resolved
        return resolved
    }
    func ddragonKey(for champion: Champion) -> String {
        let normalizedId = champion.id.lowercased().filter { $0.isLetter || $0.isNumber }
        if let override = Self.ddragonKeyOverrides[normalizedId] {
            return override
        }
        return champion.englishName.filter { $0.isLetter || $0.isNumber }
    }

    private func normalizeLookup(_ text: String) -> String {
        Self.normalizeStatic(text)
    }

    private static func normalizeStatic(_ text: String) -> String {
        text.precomposedStringWithCanonicalMapping
            .replacingOccurrences(of: " ", with: "")
            .replacingOccurrences(of: "'", with: "")
            .replacingOccurrences(of: "·", with: "")
            .replacingOccurrences(of: "-", with: "")
            .lowercased()
    }
}

struct KeystoneRuneIconView: View {
    @ObservedObject private var l10n = LanguageManager.shared
    let runeName: String
    let accent: Color
    let size: CGFloat

    @State private var image: NSImage?
    @State private var loadedName: String?

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 8)
                .fill(accent.opacity(0.14))
                .frame(width: size, height: size)

            if let img = (loadedName == runeName ? image : nil) {
                Image(nsImage: img)
                    .resizable()
                    .interpolation(.high)
                    .scaledToFit()
                    .padding(3)
            } else {
                Text(String(runeName.prefix(1)))
                    .font(.system(size: size * 0.4, weight: .bold))
                    .foregroundStyle(accent)
            }
        }
        .frame(width: size, height: size)
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(accent.opacity(0.26), lineWidth: 1)
        )
        .help(GameDataL10n.rune(runeName, lang: l10n.language))
        .task(id: runeName) {
            let fetched = await ChampionIconCache.shared.loadRuneImage(for: runeName)
            guard !Task.isCancelled else { return }
            image = fetched
            loadedName = runeName
        }
    }
}

struct SummonerSpellIconView: View {
    @ObservedObject private var l10n = LanguageManager.shared
    let spellName: String
    let size: CGFloat

    @State private var image: NSImage?
    @State private var loadedKey: String?

    var body: some View {
        ZStack {
            if let img = (loadedKey == spellName ? image : nil) {
                Image(nsImage: img)
                    .resizable()
                    .scaledToFill()
                    .clipShape(RoundedRectangle(cornerRadius: 6))
            } else {
                RoundedRectangle(cornerRadius: 6)
                    .fill(Color.primary.opacity(0.08))
                Text(String(spellName.prefix(1)))
                    .font(.system(size: size * 0.4, weight: .bold))
                    .foregroundStyle(.secondary)
            }
        }
        .frame(width: size, height: size)
        .overlay(
            RoundedRectangle(cornerRadius: 6)
                .stroke(Color.primary.opacity(0.16), lineWidth: 1)
        )
        .help(GameDataL10n.spell(spellName, lang: l10n.language))
        .task(id: spellName) {
            let fetched = await ChampionIconCache.shared.loadSummonerSpellImage(for: spellName)
            guard !Task.isCancelled else { return }
            image = fetched
            loadedKey = spellName
        }
    }
}

struct ItemIconView: View {
    @ObservedObject private var l10n = LanguageManager.shared
    let itemName: String
    let size: CGFloat
    var cornerRadius: CGFloat = 6
    var borderTint: Color = Color.primary.opacity(0.14)

    @State private var image: NSImage?
    @State private var loadedName: String?

    var body: some View {
        ZStack {
            if let img = (loadedName == itemName ? image : nil) {
                Image(nsImage: img)
                    .resizable()
                    .scaledToFill()
                    .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
            } else {
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(Color.primary.opacity(0.07))
                Image(systemName: "shield.fill")
                    .font(.system(size: size * 0.42))
                    .foregroundStyle(Color.secondary.opacity(0.5))
            }
        }
        .frame(width: size, height: size)
        .overlay(
            RoundedRectangle(cornerRadius: cornerRadius)
                .stroke(borderTint, lineWidth: 1)
        )
        .help(GameDataL10n.item(itemName, lang: l10n.language))
        .task(id: itemName) {
            let fetched = await ChampionIconCache.shared.loadItemImage(for: itemName)
            guard !Task.isCancelled else { return }
            image = fetched
            loadedName = itemName
        }
    }
}

struct SkillMasterIconView: View {
    let champion: Champion
    let skillKey: String
    let isPrimary: Bool
    let accent: Color
    let size: CGFloat

    @State private var image: NSImage?
    @State private var skillDisplayName: String?
    @State private var loadedToken: String?

    private var token: String { "\(champion.id):\(skillKey)" }

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            if let img = (loadedToken == token ? image : nil) {
                Image(nsImage: img)
                    .resizable()
                    .scaledToFill()
                    .frame(width: size, height: size)
                    .clipShape(RoundedRectangle(cornerRadius: 6))
                    .overlay(
                        RoundedRectangle(cornerRadius: 6)
                            .stroke(isPrimary ? accent.opacity(0.8) : Color.primary.opacity(0.18), lineWidth: isPrimary ? 1.3 : 1)
                    )

                Text(skillKey)
                    .font(.system(size: 8.5, weight: .heavy, design: .monospaced))
                    .foregroundStyle(.white)
                    .frame(width: 13, height: 13)
                    .background(
                        RoundedRectangle(cornerRadius: 3.5)
                            .fill(isPrimary ? accent : Color.black.opacity(0.78))
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 3.5)
                            .stroke(Color.white.opacity(0.25), lineWidth: 0.6)
                    )
                    .offset(x: 2, y: 2)
            } else {
                KeycapBadge(key: skillKey, isPrimary: isPrimary, accent: accent)
                    .frame(width: size, height: size)
            }
        }
        .frame(width: size, height: size)
        .help(skillDisplayName.map { "\(skillKey) · \($0)" } ?? skillKey)
        .task(id: token) {
            let result = await ChampionIconCache.shared.loadSkill(for: champion, key: skillKey)
            guard !Task.isCancelled else { return }
            image = result.image
            skillDisplayName = result.displayName
            loadedToken = token
        }
    }
}

struct ChampionBadge: View {
    let champion: Champion
    let size: CGFloat

    @State private var portrait: NSImage?
    @State private var loadedChampionId: String?

    private var activeImage: NSImage? {
        if let cached = ChampionIconCache.shared.cachedImage(for: champion.id) {
            return cached
        }
        return loadedChampionId == champion.id ? portrait : nil
    }

    var body: some View {
        ZStack {
            if let image = activeImage {
                Image(nsImage: image)
                    .resizable()
                    .scaledToFill()
                    .scaleEffect(1.12)
                    .clipShape(Circle())
                    .overlay(
                        Circle().stroke(champion.accentColor.opacity(0.65), lineWidth: 1.2)
                    )
            } else {
                Circle().fill(champion.accentColor.opacity(0.18))
                Circle().stroke(champion.accentColor.opacity(0.55), lineWidth: 1)
                Text(champion.initial)
                    .font(.system(size: size * 0.44, weight: .bold))
                    .foregroundStyle(champion.accentColor)
            }
        }
        .frame(width: size, height: size)
        .task(id: champion.id) {
            if let cached = ChampionIconCache.shared.cachedImage(for: champion.id) {
                portrait = cached
                loadedChampionId = champion.id
                return
            }
            let fetched = await ChampionIconCache.shared.loadImage(for: champion)
            guard !Task.isCancelled else { return }
            portrait = fetched
            loadedChampionId = champion.id
        }
    }
}

struct RolePillButton: View {
    let title: String
    let icon: String
    let isSelected: Bool
    var showIndicatorDot: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 4.5) {
                Image(systemName: icon)
                    .font(.system(size: 10, weight: .semibold))
                Text(title)
                    .font(.system(size: 11.5, weight: isSelected ? .semibold : .medium))
                if showIndicatorDot {
                    Circle()
                        .fill(Color.blue)
                        .frame(width: 4.5, height: 4.5)
                }
            }
            .foregroundStyle(isSelected ? .primary : .secondary)
            .padding(.horizontal, 9.5)
            .padding(.vertical, 5.5)
            .background(
                RoundedRectangle(cornerRadius: 7)
                    .fill(isSelected ? Color.primary.opacity(0.12) : Color.primary.opacity(0.03))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 7)
                    .stroke(Color.primary.opacity(isSelected ? 0.24 : 0.08), lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }
}

struct DeltaPill: View {
    let label: String
    let value: Double

    private var formattedValue: String {
        let sign = value >= 0 ? "+" : ""
        return "\(sign)\(value.formatted(.number.precision(.fractionLength(1))))"
    }

    private var tint: Color {
        if value >= 1.5 { return .green }
        if value <= -1.5 { return .red }
        return .secondary
    }

    var body: some View {
        HStack(spacing: 3) {
            Text(label).font(.system(size: 10)).foregroundStyle(.secondary)
            Text(formattedValue)
                .font(.system(size: 10, weight: .semibold, design: .monospaced))
                .foregroundStyle(tint)
        }
        .padding(.horizontal, 6)
        .padding(.vertical, 3)
        .background(Color.primary.opacity(0.04), in: RoundedRectangle(cornerRadius: 5))
    }
}

struct KeycapBadge: View {
    let key: String
    let isPrimary: Bool
    let accent: Color

    var body: some View {
        Text(key)
            .font(.system(size: 11, weight: .bold, design: .monospaced))
            .foregroundStyle(isPrimary ? accent : .primary)
            .frame(width: 24, height: 24)
            .background(
                RoundedRectangle(cornerRadius: 6)
                    .fill(isPrimary ? accent.opacity(0.16) : Color.primary.opacity(0.06))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 6)
                    .stroke(isPrimary ? accent.opacity(0.45) : Color.primary.opacity(0.12), lineWidth: 1)
            )
    }
}

struct DetailCard<Content: View>: View {
    @ViewBuilder let content: Content

    var body: some View {
        content
            .padding(12)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.primary.opacity(0.035), in: RoundedRectangle(cornerRadius: 10))
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.primary.opacity(0.08), lineWidth: 1)
            )
    }
}

struct SectionMicroLabel: View {
    let title: String

    var body: some View {
        Text(title)
            .font(.system(size: 11, weight: .semibold))
            .foregroundStyle(.secondary)
            .tracking(0.2)
    }
}

struct HairlineDivider: View {
    enum Axis { case horizontal, vertical }
    var axis: Axis = .horizontal

    var body: some View {
        Rectangle()
            .fill(Color.primary.opacity(0.09))
            .frame(
                width: axis == .vertical ? 1 : nil,
                height: axis == .horizontal ? 1 : nil
            )
    }
}

private extension Array where Element: Hashable {
    func uniqued() -> [Element] {
        var seen = Set<Element>()
        return filter { seen.insert($0).inserted }
    }
}

private extension Color {
    init(hex: UInt) {
        let r = Double((hex >> 16) & 0xFF) / 255.0
        let g = Double((hex >> 8) & 0xFF) / 255.0
        let b = Double(hex & 0xFF) / 255.0
        self.init(red: r, green: g, blue: b)
    }
}


// ============================================================================
// MARK: - 8. 다국어 매니저 (KR / EN / 简 · macOS 시스템 언어 자동 감지)
// ============================================================================

enum AppLanguage: String, CaseIterable, Identifiable, Sendable {
    case ko = "ko"
    case en = "en"
    case zhHans = "zh-Hans"

    static let storageKey = "vantage_app_language"

    var id: String { rawValue }

    var shortLabel: String {
        switch self {
        case .ko: return "KR"
        case .en: return "EN"
        case .zhHans: return "简"
        }
    }

    var displayName: String {
        switch self {
        case .ko: return "한국어"
        case .en: return "English"
        case .zhHans: return "简体中文"
        }
    }

    static var systemDefault: AppLanguage {
        for pref in Locale.preferredLanguages {
            let lower = pref.lowercased()
            if lower.hasPrefix("ko") { return .ko }
            if lower.hasPrefix("zh") { return .zhHans }
            if lower.hasPrefix("en") { return .en }
        }
        return .en
    }

    static var current: AppLanguage {
        if let saved = UserDefaults.standard.string(forKey: storageKey),
           let parsed = AppLanguage(rawValue: saved) {
            return parsed
        }
        return systemDefault
    }
}

enum L10n {
    static func t(_ ko: String, _ en: String, _ zh: String, lang: AppLanguage = .current) -> String {
        switch lang {
        case .ko: return ko
        case .en: return en
        case .zhHans: return zh
        }
    }
}

@MainActor
final class LanguageManager: ObservableObject {
    static let shared = LanguageManager()

    @Published private(set) var language: AppLanguage

    private init() {
        self.language = AppLanguage.current
    }

    func setLanguage(_ newLang: AppLanguage) {
        guard language != newLang else { return }
        UserDefaults.standard.set(newLang.rawValue, forKey: AppLanguage.storageKey)
        language = newLang
    }

    func t(_ ko: String, _ en: String, _ zh: String) -> String {
        L10n.t(ko, en, zh, lang: language)
    }
}

struct LanguageSwitcherPill: View {
    @ObservedObject private var l10n = LanguageManager.shared

    var body: some View {
        HStack(spacing: 2) {
            ForEach(AppLanguage.allCases) { lang in
                let isSelected = (l10n.language == lang)
                Button {
                    withAnimation(.snappy(duration: 0.16)) {
                        l10n.setLanguage(lang)
                    }
                } label: {
                    Text(lang.shortLabel)
                        .font(.system(size: 10.5, weight: isSelected ? .bold : .medium, design: .monospaced))
                        .foregroundStyle(isSelected ? Color.primary : Color.secondary)
                        .padding(.horizontal, 6.5)
                        .padding(.vertical, 4)
                        .background(
                            RoundedRectangle(cornerRadius: 5)
                                .fill(isSelected ? Color.primary.opacity(0.14) : Color.clear)
                        )
                        .contentShape(RoundedRectangle(cornerRadius: 5))
                }
                .buttonStyle(.plain)
                .help(lang.displayName)
            }
        }
        .padding(2)
        .background(Color.primary.opacity(0.05), in: RoundedRectangle(cornerRadius: 7))
        .overlay(
            RoundedRectangle(cornerRadius: 7)
                .stroke(Color.primary.opacity(0.1), lineWidth: 1)
        )
    }
}

extension Role {
    func localizedName(_ lang: AppLanguage = .current) -> String {
        switch self {
        case .top: return L10n.t("탑", "Top", "上单", lang: lang)
        case .jungle: return L10n.t("정글", "Jungle", "打野", lang: lang)
        case .mid: return L10n.t("미드", "Mid", "中单", lang: lang)
        case .adc: return L10n.t("원딜", "ADC", "下路", lang: lang)
        case .sup: return L10n.t("서폿", "Support", "辅助", lang: lang)
        }
    }
}

extension CompTag {
    func localizedName(_ lang: AppLanguage = .current) -> String {
        switch self {
        case .frontline: return L10n.t("앞라인", "Frontline", "前排", lang: lang)
        case .bruiser: return L10n.t("브루저", "Bruiser", "战士", lang: lang)
        case .assassin: return L10n.t("암살", "Assassin", "刺客", lang: lang)
        case .burst: return L10n.t("폭딜", "Burst", "爆发", lang: lang)
        case .hypercarry: return L10n.t("후반 캐리", "Hypercarry", "后期大核", lang: lang)
        case .engage: return L10n.t("이니시", "Engage", "开团", lang: lang)
        case .peel: return L10n.t("아군 보호", "Peel", "保护", lang: lang)
        case .pick: return L10n.t("변수 창출", "Pick", "抓单", lang: lang)
        }
    }
}

extension DraftTab {
    func localizedTitle(_ lang: AppLanguage = .current) -> String {
        switch self {
        case .laneCounter: return L10n.t("라인전 카운터", "Lane Counter", "对线克制", lang: lang)
        case .teamDraft: return L10n.t("팀 조합 설계", "Team Draft", "阵容搭配", lang: lang)
        case .matchupAnalysis: return L10n.t("5:5 매치업", "5v5 Matchup", "5v5 对局", lang: lang)
        }
    }
}

#Preview {
    ContentView()
}
