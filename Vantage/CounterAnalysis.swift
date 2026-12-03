import SwiftUI

// ============================================================================
// MARK: - 1. 로컬 매치업 심층 분석 모델 & 엔진 (크레딧 0원 · 즉시 계산)
// ============================================================================

struct PowerCurveSnapshot {
    let early: Double   // 0...100
    let mid: Double     // 0...100
    let late: Double    // 0...100
}

struct ThreatHighlight: Identifiable {
    let champion: Champion
    let tag: String
    let reason: String
    var id: String { champion.id }
}

struct LocalMatchupReport {
    let allyIdentity: String
    let enemyIdentity: String
    let allyPower: PowerCurveSnapshot
    let enemyPower: PowerCurveSnapshot
    let timingVerdict: String
    let matchupSummary: String
    let threats: [ThreatHighlight]
}

enum MatchupAnalyzer {
    static func analyze(allies: [Champion], enemies: [Champion]) -> LocalMatchupReport {
        let allyProfile = AdaptiveBuildEngine.analyzeTeam(allies)
        let enemyProfile = AdaptiveBuildEngine.analyzeTeam(enemies)

        let allyIdentity = compIdentity(champions: allies, profile: allyProfile)
        let enemyIdentity = compIdentity(champions: enemies, profile: enemyProfile)

        let allyPower = powerCurve(champions: allies, profile: allyProfile)
        let enemyPower = powerCurve(champions: enemies, profile: enemyProfile)

        let timingVerdict = buildTimingVerdict(
            allyCount: allies.count,
            enemyCount: enemies.count,
            ally: allyPower,
            enemy: enemyPower
        )

        let matchupSummary = buildMatchupSummary(
            allies: allies,
            enemies: enemies,
            allyProfile: allyProfile,
            enemyProfile: enemyProfile,
            allyIdentity: allyIdentity,
            enemyIdentity: enemyIdentity
        )

        let threats = identifyThreats(enemies: enemies)

        return LocalMatchupReport(
            allyIdentity: allyIdentity,
            enemyIdentity: enemyIdentity,
            allyPower: allyPower,
            enemyPower: enemyPower,
            timingVerdict: timingVerdict,
            matchupSummary: matchupSummary,
            threats: threats
        )
    }

    private static func compIdentity(champions: [Champion], profile: TeamCompProfile) -> String {
        guard !champions.isEmpty else { return L10n.t("조합 미구성", "Unassigned", "未选阵容") }
        let tags = Set(champions.flatMap(\.tags))

        if profile.engageCount >= 2 && profile.tankCount >= 1 {
            return L10n.t("강제 이니시 한타", "Hard Engage Teamfight", "强开团战阵容")
        }
        if profile.assassinCount >= 2 || (profile.assassinCount >= 1 && tags.contains(.pick)) {
            return L10n.t("돌진 · 잘라먹기", "Dive & Pick", "突进抓单阵容")
        }
        if tags.contains(.hypercarry) && profile.peelCount >= 1 {
            return L10n.t("후반 캐리 보호", "Protect the Carry", "保核后期阵容")
        }
        if profile.tankCount >= 2 {
            return L10n.t("단단한 전면전", "Front-to-Back Tank", "扎实前排团战")
        }
        if tags.contains(.bruiser) && profile.engageCount >= 1 {
            return L10n.t("교전 · 사이드 압박", "Skirmish & Split", "小规模团战与单带")
        }
        return L10n.t("밸런스 올라운드", "Balanced All-Round", "均衡全能阵容")
    }

    private static func powerCurve(champions: [Champion], profile: TeamCompProfile) -> PowerCurveSnapshot {
        guard !champions.isEmpty else {
            return PowerCurveSnapshot(early: 50, mid: 50, late: 50)
        }

        let count = Double(champions.count)
        var earlySum = 0.0
        var midSum = 0.0
        var lateSum = 0.0

        for champ in champions {
            var e = 54.0 + (champ.baseScore - 50.0) * 1.4
            var m = 58.0 + (champ.baseScore - 50.0) * 1.4
            var l = 54.0 + (champ.baseScore - 50.0) * 1.4

            if champ.tags.contains(.assassin) { e += 12; m += 11; l -= 7 }
            if champ.tags.contains(.bruiser) { e += 9; m += 10; l += 1 }
            if champ.tags.contains(.pick) { e += 7; m += 9; l += 2 }
            if champ.tags.contains(.burst) { e += 4; m += 9; l += 5 }
            if champ.tags.contains(.engage) { e += 2; m += 11; l += 8 }
            if champ.tags.contains(.frontline) { e -= 2; m += 8; l += 11 }
            if champ.tags.contains(.peel) { e -= 1; m += 7; l += 11 }
            if champ.tags.contains(.hypercarry) { e -= 11; m += 3; l += 20 }

            earlySum += e
            midSum += m
            lateSum += l
        }

        let early = earlySum / count
        var mid = midSum / count
        var late = lateSum / count

        if champions.count >= 3 && (profile.adCount == 0 || profile.apCount == 0) {
            late -= 8
        } else if champions.count >= 3 && profile.adCount > 0 && profile.apCount > 0 {
            late += 4
        }
        if champions.count >= 3 && profile.tankCount == 0 {
            mid -= 4
            late -= 6
        }

        return PowerCurveSnapshot(
            early: min(95, max(35, early)),
            mid: min(95, max(35, mid)),
            late: min(95, max(35, late))
        )
    }

    private static func buildTimingVerdict(
        allyCount: Int,
        enemyCount: Int,
        ally: PowerCurveSnapshot,
        enemy: PowerCurveSnapshot
    ) -> String {
        guard allyCount > 0 && enemyCount > 0 else {
            return L10n.t("양 팀 챔피언을 추가하면 초·중·후반 타이밍 우위를 자동으로 계산합니다.", "Add champions to both teams to calculate Early, Mid, and Late power spikes.", "为双方添加英雄后，将自动计算前、中、后期强势期对比。")
        }
        let earlyDiff = ally.early - enemy.early
        let lateDiff = ally.late - enemy.late

        if earlyDiff >= 6 && lateDiff <= -5 {
            return L10n.t("초반 스노우볼 조합입니다. 20분 전 오브젝트와 유충·전령 교전으로 격차를 벌려야 합니다.", "Early snowball comp. Push your tempo around Grubs, Herald, and early dragons before 20 minutes.", "前期滚雪球阵容。务必在20分钟前围绕虚空巢虫、峡谷先锋与小龙拉开经济差。")
        }
        if lateDiff >= 6 && earlyDiff <= -5 {
            return L10n.t("후반 밸류 우위 조합입니다. 초반 무리한 교전을 피하고 2~3코어 타이밍까지 안정적으로 성장하세요.", "Superior late-game scaling. Avoid early coinflips and farm safely toward your 2–3 item spike.", "后期价值占优阵容。前期稳健发育避战，拖到 2~3 件套强势期接管比赛。")
        }
        if ally.mid - enemy.mid >= 6 {
            return L10n.t("2코어 중반 한타 구간이 가장 강합니다. 용·아타칸 오브젝트 시야를 선점해 정면 교전을 유도하세요.", "Your 2-item mid-game spike is strongest. Control Dragon & Atakhan vision to force decisive fights.", "两件套中期团战最强。抢先布控小龙与厄塔汗视野，迫使敌方正面接团。")
        }
        if lateDiff >= 4 {
            return L10n.t("시간이 갈수록 우리 팀이 유리합니다. 라인 손해를 최소화하며 5:5 한타 타이밍을 노리세요.", "Time is on your side. Minimize early lane losses and play for structured 5v5 teamfights.", "时间越久我方越占优势，前期尽量止损，等待 5v5 正面团战发力。")
        }
        if earlyDiff >= 4 {
            return L10n.t("초반 주도권이 우리 팀에 있습니다. 라인 선푸쉬를 바탕으로 정글과 함께 첫 오브젝트를 챙기세요.", "Your team holds early priority. Convert lane push into early river control and first objectives with your jungler.", "我方掌握前期主动权，利用推线权配合打野控下前期野区资源。")
        }
        return L10n.t("초·중·후반 밸류가 팽팽한 구도입니다. 먼저 시야를 잡고 핵심 스킬이 빠진 타이밍에 교전을 여세요.", "Power curves are evenly matched across stages. Win vision control first and punish key cooldown windows.", "前中后期战力势均力敌，抢先掌控视野并抓住敌方关键技能真空期开团。")
    }

    private static func buildMatchupSummary(
        allies: [Champion],
        enemies: [Champion],
        allyProfile: TeamCompProfile,
        enemyProfile: TeamCompProfile,
        allyIdentity: String,
        enemyIdentity: String
    ) -> String {
        guard !allies.isEmpty || !enemies.isEmpty else {
            return L10n.t("팀 조합 설계 탭에서 우리 팀과 상대 팀 챔피언을 추가해 주세요.", "Add ally and enemy champions in the Team Draft tab to begin analysis.", "请在「阵容搭配」标签页添加我方与敌方英雄。")
        }
        if enemies.isEmpty {
            return L10n.t("현재 우리 팀은 '\(allyIdentity)' 성향입니다. 상대 팀 픽을 추가하면 구체적인 상성 구도가 열립니다.", "Your comp leans toward '\(allyIdentity)'. Add enemy picks to unlock matchup dynamics.", "当前我方偏向「\(allyIdentity)」，添加敌方英雄后将解锁详细对局分析。")
        }
        if allies.isEmpty {
            return L10n.t("상대 팀은 '\(enemyIdentity)' 성향입니다. 우리 팀 픽을 추가하면 맞춤 승리 플랜을 계산합니다.", "Enemy comp leans toward '\(enemyIdentity)'. Add your team picks to compute a win plan.", "敌方偏向「\(enemyIdentity)」，添加我方英雄后将生成专属致胜方案。")
        }

        if enemies.count >= 3 && enemyProfile.apCount == 0 {
            return L10n.t("상대가 올 AD '\(enemyIdentity)' 조합입니다. 방어력 코어(판금 장화·가시 갑옷·죽음의 무도)를 챙기면 중반부터 맞싸움이 크게 유리합니다.", "Enemy is a full-AD '\(enemyIdentity)' comp. Stacking armor cores (Steelcaps, Thornmail, Death's Dance) swings mid-game fights heavily.", "敌方为全 AD「\(enemyIdentity)」，中期补出铁板靴、反甲、死亡之舞等护甲装后正面交锋极具优势。")
        }
        if enemies.count >= 3 && enemyProfile.adCount == 0 {
            return L10n.t("상대가 올 AP '\(enemyIdentity)' 조합입니다. 헤르메스의 발걸음과 마법 저항력 아이템을 우선 확보해 폭딜을 받아치세요.", "Enemy is a full-AP '\(enemyIdentity)' comp. Prioritize Mercury's Treads and MR items to absorb their burst and turn fights.", "敌方为全 AP「\(enemyIdentity)」，优先做出水银鞋与魔抗装化解爆发后反打。")
        }
        if enemyProfile.assassinCount >= 2 {
            return L10n.t("상대 '\(enemyIdentity)' 진입을 받아치는 구도입니다. 뭉쳐 다니며 아군 딜러 옆에서 CC기를 아껴 역이니시를 거세요.", "Play to counter enemy '\(enemyIdentity)' dives. Group tightly, hold CC near carries, and turn their engage against them.", "本局主打反制敌方「\(enemyIdentity)」进场，抱团留控守住后排打反手开团。")
        }
        if allyProfile.engageCount >= 2 && enemyProfile.peelCount == 0 {
            return L10n.t("상대 보호 수단이 부족합니다. 우리 팀 '\(allyIdentity)' 강점을 살려 선진입으로 적 뒷라인을 바로 무너뜨리세요.", "Enemy lacks peel. Leverage your '\(allyIdentity)' strengths to engage first and collapse onto their backline.", "敌方保护手段不足，发挥我方「\(allyIdentity)」优势果断先手直切后排。")
        }
        if enemyProfile.tankCount >= 2 {
            return L10n.t("상대 앞라인이 단단한 '\(enemyIdentity)' 구도입니다. 무리하게 적 뒷라인을 파고들기보다 관통 아이템으로 앞라인부터 정리하세요.", "Facing a sturdy '\(enemyIdentity)' frontline. Don't over-dive the backline — build penetration and melt front-to-back.", "面对前排扎实的「\(enemyIdentity)」，切忌盲目强切后排，尽早补穿透装从前排逐个击破。")
        }
        return L10n.t("우리 팀 '\(allyIdentity)' vs 상대 '\(enemyIdentity)' 구도입니다. 아군 핵심 딜러의 딜각을 유지하면서 오브젝트 중심으로 교전을 설계하세요.", "Matchup is '\(allyIdentity)' vs '\(enemyIdentity)'. Protect your carries' damage angles and fight on your objective setups.", "本局为我方「\(allyIdentity)」对阵敌方「\(enemyIdentity)」，保护核心输出空间并围绕资源点设计团战。")
    }

    private static func identifyThreats(enemies: [Champion]) -> [ThreatHighlight] {
        let scored: [(score: Double, highlight: ThreatHighlight)] = enemies.map { enemy in
            var score = enemy.baseScore
            var tag = L10n.t("핵심 변수", "Key Threat", "关键变数")
            var reason = L10n.t("핵심 스킬 쿨타임을 확인하고 포지셔닝을 유지하세요.", "Track their key cooldowns and maintain disciplined spacing.", "盯紧其核心技能冷却并保持良好站位。")

            if enemy.tags.contains(.hypercarry) {
                score += 9
                tag = L10n.t("최우선 딜러", "Primary Carry", "头号输出")
                reason = L10n.t("프리딜을 허용하면 한타가 뒤집힙니다. 진입 타이밍을 맞춰 최우선으로 포커싱하세요.", "If left unchecked, they take over teamfights. Coordinate dive timing to eliminate them first.", "放任其无压力输出会直接翻盘，同步进场时机优先集火秒杀。")
            } else if enemy.tags.contains(.assassin) {
                score += 8
                tag = L10n.t("암살 경계", "Assassin Alert", "刺客警报")
                reason = L10n.t("시야 밖 측면 진입을 경계하고, 딜러 옆에서 CC기나 생존 아이템(존야·탈진)으로 받아치세요.", "Ward flanks to spot entries early, and hold CC, Zhonya\'s, or Exhaust to shut down their burst.", "做好侧翼视野防绕后，留控制、金身或虚弱在后排身旁反制爆发。")
            } else if enemy.tags.contains(.engage) && AdaptiveBuildEngine.isDurableFrontline(enemy) {
                score += 6.5
                tag = L10n.t("선진입 이니시", "Hard Engage", "强开先手")
                reason = L10n.t("좁은 정글 통로에서 광역 이니시에 한 번에 묶이지 않도록 산개 포지션을 유지하세요.", "Spread out and avoid clumping in narrow jungle chokes against their AoE engage.", "避免在狭窄野区地形扎堆站位，防止被群体控制一网打尽。")
            } else if enemy.tags.contains(.burst) {
                score += 5.5
                tag = L10n.t("순간 폭딜", "High Burst", "瞬间爆发")
                reason = L10n.t("핵심 스킬이 빠진 틈을 노려 교전을 열고, 마저·방어 하위템으로 원콤 각을 차단하세요.", "Punish their combo cooldown windows and grab defensive components to deny one-shot lethal.", "抓住其核心爆发技能真空期反打，并补抗性小件防止被秒。")
            } else if AdaptiveBuildEngine.isDurableFrontline(enemy) {
                score += 4
                tag = L10n.t("단단한 앞라인", "Tank Frontline", "坚固前排")
                reason = L10n.t("관통 아이템 타이밍을 앞당기고, 앞라인에 핵심 스킬을 과투자하지 않도록 주의하세요.", "Accelerate penetration items and avoid dumping key ultimates onto their frontline.", "尽早补穿透装，切忌把关键大招浪费在敌方前排身上。")
            }

            return (score, ThreatHighlight(champion: enemy, tag: tag, reason: reason))
        }

        return scored
            .sorted { $0.score > $1.score }
            .prefix(2)
            .map(\.highlight)
    }
}

// ============================================================================
// MARK: - 2. AI 전술 브리핑 모델 · 캐시 · OpenRouter 클라이언트 (선택 호출)
// ============================================================================

struct AITacticalBriefing: Codable, Equatable, Sendable {
    let headline: String
    let winCondition: String
    let earlyGame: String
    let midGame: String
    let teamfight: String
}

private struct OpenRouterChatRequest: Encodable {
    struct Message: Encodable {
        let role: String
        let content: String
    }
    let model: String
    let response_format: [String: String]
    let messages: [Message]
    let temperature: Double
}

private struct OpenRouterChatResponse: Decodable {
    struct Choice: Decodable {
        struct Message: Decodable {
            let content: String
        }
        let message: Message
    }
    let choices: [Choice]
}

@MainActor
final class MatchupAICache {
    static let shared = MatchupAICache()
    private var briefings: [String: AITacticalBriefing] = [:]

    func cached(for key: String) -> AITacticalBriefing? {
        briefings["\(AppLanguage.current.rawValue)|\(key)"]
    }

    func store(_ briefing: AITacticalBriefing, for key: String) {
        briefings["\(AppLanguage.current.rawValue)|\(key)"] = briefing
    }
}

enum MatchupAIService {
    static func fetchBriefing(
        apiKey: String,
        myRole: Role?,
        allySlots: [Role: Champion],
        enemies: [Champion]
    ) async throws -> AITacticalBriefing {
        let trimmedKey = apiKey.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedKey.isEmpty else {
            throw NSError(domain: "CrraftAI", code: 401, userInfo: [NSLocalizedDescriptionKey: L10n.t("API 키가 설정되지 않았습니다.", "OpenRouter API key is not configured.", "尚未配置 OpenRouter API 密钥。")])
        }

        let lang = AppLanguage.current
        let allySummary = Role.allCases.compactMap { role -> String? in
            guard let champ = allySlots[role] else { return nil }
            let marker = (myRole == role) ? " [ME]" : ""
            return "\(role.localizedName(lang)): \(champ.localizedName(lang))\(marker)"
        }.joined(separator: ", ")

        let enemySummary = enemies.map { $0.localizedName(lang) }.joined(separator: ", ")
        let myChamp = myRole.flatMap { allySlots[$0] }
        let roleNote: String
        let perspectiveRule: String
        let prompt: String
        switch lang {
        case .ko:
            if let myRole, let myChamp {
                roleNote = "내 챔피언 (최우선 1인칭 코칭 대상): \(myRole.localizedName(.ko)) \(myChamp.localizedName(.ko))"
                perspectiveRule = "반드시 내가 \(myChamp.localizedName(.ko))를 직접 플레이하는 1인칭 시점으로, 초반 라인전·중반 동선·한타 포지셔닝과 내가 가장 조심할 적 스킬을 구체적으로 지시할 것."
            } else if let myRole {
                roleNote = "내 포지션: \(myRole.localizedName(.ko))"
                perspectiveRule = "내 포지션 시점을 우선 고려해 핵심 플레이를 제시할 것."
            } else {
                roleNote = "내 포지션: 미지정(팀 전체 관점)"
                perspectiveRule = "팀 전체 조합의 승리 플랜 관점으로 작성할 것."
            }
            prompt = """
            너는 리그 오브 레전드 한국 서버 고티어 전술 코치야.
            아래 팀 매치업을 보고 실전에서 바로 써먹을 수 있는 한국어 전술 브리핑을 작성해줘.

            - 우리 팀: \(allySummary.isEmpty ? "없음" : allySummary)
            - 상대 팀: \(enemySummary.isEmpty ? "없음" : enemySummary)
            - \(roleNote)

            규칙:
            1. 반드시 자연스러운 한국어 존댓말('~하세요.', '~합니다.')로 작성하고 어색한 번역체 금지.
            2. \(perspectiveRule)
            3. 각 항목은 군더더기 없이 핵심만 1~2문장(45~110자)으로 구체적인 챔피언 이름과 스킬/타이밍을 포함할 것.
            4. 반드시 아래 5개 문자열 키만 가진 순수 JSON 객체로 응답할 것:
            {
              "headline": "이 매치업의 핵심 구도를 한 줄로 요약 (25자 이내)",
              "winCondition": "핵심 승리 조건",
              "earlyGame": "초반 라인전 주도권 및 정글 동선·유충/용 운영",
              "midGame": "중반 사이드 운영 및 오브젝트 타이밍 설계",
              "teamfight": "한타 포지셔닝 및 최우선 경계 스킬·포커싱 대상"
            }
            """
        case .en:
            if let myRole, let myChamp {
                roleNote = "My Champion (Primary 1st-person coaching target): \(myRole.localizedName(.en)) \(myChamp.localizedName(.en))"
                perspectiveRule = "Coach directly from my 1st-person perspective playing \(myChamp.localizedName(.en)) — specify my lane trades, mid-game map role, teamfight positioning, and key enemy threats I must respect."
            } else if let myRole {
                roleNote = "My Role: \(myRole.localizedName(.en))"
                perspectiveRule = "Prioritize actionable decisions for my assigned role."
            } else {
                roleNote = "My Role: Unassigned (Full team perspective)"
                perspectiveRule = "Focus on the overall 5v5 team win condition."
            }
            prompt = """
            You are a Challenger-tier League of Legends tactical coach.
            Analyze this 5v5 draft and write an actionable, concise English tactical briefing.

            - Ally Team: \(allySummary.isEmpty ? "None" : allySummary)
            - Enemy Team: \(enemySummary.isEmpty ? "None" : enemySummary)
            - \(roleNote)

            Rules:
            1. Write in crisp, natural English LoL coaching terminology.
            2. \(perspectiveRule)
            3. Keep each field to 1–2 punchy sentences citing specific champion abilities, spikes, or win conditions.
            4. Respond ONLY with a raw JSON object containing these exact 5 string keys:
            {
              "headline": "One-line summary of the matchup dynamic (under 10 words)",
              "winCondition": "Primary win condition",
              "earlyGame": "Early lane priority, jungle pathing, and Grubs/Dragon setup",
              "midGame": "Mid-game sidelane macro and objective timing",
              "teamfight": "Teamfight positioning, key enemy abilities to respect, and target focus"
            }
            """
        case .zhHans:
            if let myRole, let myChamp {
                roleNote = "我的英雄（第一人称核心指导目标）：\(myRole.localizedName(.zhHans)) \(myChamp.localizedName(.zhHans))"
                perspectiveRule = "请站在我操作\(myChamp.localizedName(.zhHans))的第一视角，重点给出我的对线细节、转线节奏、团战站位以及我最需要规避的敌方关键技能。"
            } else if let myRole {
                roleNote = "我的位置：\(myRole.localizedName(.zhHans))"
                perspectiveRule = "请优先从我所在位置的实战决策出发进行指导。"
            } else {
                roleNote = "我的位置：未指定（全队视角）"
                perspectiveRule = "请从全队整体阵容的致胜思路出发撰写。"
            }
            prompt = """
            你是英雄联盟国服高分段战术教练。
            请根据以下双方阵容，撰写一份简洁实用的简体中文实战战术简报。

            - 我方阵容：\(allySummary.isEmpty ? "无" : allySummary)
            - 敌方阵容：\(enemySummary.isEmpty ? "无" : enemySummary)
            - \(roleNote)

            规则：
            1. 必须使用地道自然的国服英雄联盟术语（简体中文），禁止生硬机翻。
            2. \(perspectiveRule)
            3. 每项控制在 1~2 句精炼干货（35~85字），点明具体英雄、关键技能或发力期。
            4. 仅返回包含以下 5 个字符串键的纯 JSON 对象：
            {
              "headline": "一句话概括本局核心对局基调（18字以内）",
              "winCondition": "核心致胜条件",
              "earlyGame": "前期对线线权、打野节奏与巢虫/小龙运营",
              "midGame": "中期边线运营与团战资源节点设计",
              "teamfight": "团战站位、最需提防的敌方技能与优先集火目标"
            }
            """
        }

        guard let url = URL(string: "https://openrouter.ai/api/v1/chat/completions") else {
            throw URLError(.badURL)
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.timeoutInterval = 45
        request.setValue("Bearer \(trimmedKey)", forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("https://crraft.local", forHTTPHeaderField: "HTTP-Referer")
        request.setValue("Crraft", forHTTPHeaderField: "X-Title")

        let payload = OpenRouterChatRequest(
            model: "mistralai/mistral-small-2603",
            response_format: ["type": "json_object"],
            messages: [.init(role: "user", content: prompt)],
            temperature: 0.2
        )
        request.httpBody = try JSONEncoder().encode(payload)

        let (data, response) = try await URLSession.shared.data(for: request)
        guard let http = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }
        guard (200...299).contains(http.statusCode) else {
            let msg = http.statusCode == 401
                ? L10n.t("API 키가 올바르지 않거나 만료되었습니다.", "API key is invalid or expired.", "API 密钥无效或已过期。")
                : L10n.t("OpenRouter 요청 실패 (HTTP \(http.statusCode))", "OpenRouter request failed (HTTP \(http.statusCode))", "OpenRouter 请求失败 (HTTP \(http.statusCode))")
            throw NSError(domain: "CrraftAI", code: http.statusCode, userInfo: [NSLocalizedDescriptionKey: msg])
        }

        let decoded = try JSONDecoder().decode(OpenRouterChatResponse.self, from: data)
        guard let rawContent = decoded.choices.first?.message.content else {
            throw NSError(domain: "CrraftAI", code: -1, userInfo: [NSLocalizedDescriptionKey: L10n.t("응답 내용이 비어 있습니다.", "Received an empty response.", "返回内容为空。")])
        }

        let cleaned = rawContent
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: "```json", with: "")
            .replacingOccurrences(of: "```", with: "")
            .trimmingCharacters(in: .whitespacesAndNewlines)

        guard let jsonData = cleaned.data(using: .utf8) else {
            throw NSError(domain: "CrraftAI", code: -2, userInfo: [NSLocalizedDescriptionKey: L10n.t("응답 파싱에 실패했습니다.", "Failed to parse AI response.", "解析 AI 响应失败。")])
        }

        return try JSONDecoder().decode(AITacticalBriefing.self, from: jsonData)
    }
}

// ============================================================================
// MARK: - 3. 매치업 분석 메인 화면 (5v5 로딩 아트 + 무료 로컬 분석 + AI 브리핑)
// ============================================================================

struct MatchupAnalysisPane: View {
    @ObservedObject private var l10n = LanguageManager.shared
    @Binding var myRole: Role?
    let allySlots: [Role: Champion]
    let enemyPicks: [Champion]
    let onGoToDraft: () -> Void

    @AppStorage("crraft_openrouter_api_key") private var openRouterAPIKey: String = ""

    @State private var showExpandedArt: Bool = false
    @State private var showAPIKeyPopover: Bool = false
    @State private var isLoadingAI: Bool = false
    @State private var aiBriefing: AITacticalBriefing? = nil
    @State private var aiErrorMessage: String? = nil

    private var allyList: [Champion] {
        Role.allCases.compactMap { allySlots[$0] }
    }

    private var hasAnyPicks: Bool {
        !allyList.isEmpty || !enemyPicks.isEmpty
    }

    private var canRunAI: Bool {
        !allyList.isEmpty && !enemyPicks.isEmpty
    }

    private var effectiveMyRole: Role? {
        myRole
    }

    private var myChampion: Champion? {
        effectiveMyRole.flatMap { allySlots[$0] }
    }

    private var draftCacheKey: String {
        let a = Role.allCases.map { "\($0.rawValue):\(allySlots[$0]?.id ?? "-")" }.joined(separator: "|")
        let e = enemyPicks.map(\.id).sorted().joined(separator: ",")
        return "\(a)#\(e)#\(effectiveMyRole?.rawValue ?? "all")#\(String(describing: l10n.language))"
    }

    private var report: LocalMatchupReport {
        MatchupAnalyzer.analyze(allies: allyList, enemies: enemyPicks)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                loadingShowcaseSection

                if !hasAnyPicks {
                    emptyDraftPromptCard
                } else {
                    if !allyList.isEmpty {
                        myChampionSelectorBar
                    }
                    localAnalysisSection
                    aiBriefingSection
                }
            }
            .padding(20)
        }
        .onAppear {
            aiBriefing = MatchupAICache.shared.cached(for: draftCacheKey)
        }
        .onChange(of: draftCacheKey) { _, newKey in
            aiBriefing = MatchupAICache.shared.cached(for: newKey)
            aiErrorMessage = nil
        }
        .sheet(isPresented: $showExpandedArt) {
            ExpandedLoadingShowcaseSheet(
                allySlots: allySlots,
                enemyPicks: enemyPicks
            )
        }
    }

    private var loadingShowcaseSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                HStack(spacing: 8) {
                    SectionMicroLabel(title: l10n.t("5 vs 5 매치업 보드", "5 vs 5 Matchup Board", "5v5 对局面板"))
                    Text(l10n.t("아군 \(allyList.count)/5 · 상대 \(enemyPicks.count)/5", "Ally \(allyList.count)/5 · Enemy \(enemyPicks.count)/5", "我方 \(allyList.count)/5 · 敌方 \(enemyPicks.count)/5"))
                        .font(.system(size: 10.5, weight: .medium, design: .monospaced))
                        .foregroundStyle(.secondary)
                        .padding(.horizontal, 7)
                        .padding(.vertical, 2)
                        .background(Color.primary.opacity(0.05), in: Capsule())
                }

                Spacer()

                if hasAnyPicks {
                    Button {
                        showExpandedArt = true
                    } label: {
                        Label(l10n.t("챔피언만 크게 펼치기", "Expand Loading Art", "全屏展开原画"), systemImage: "arrow.up.left.and.arrow.down.right")
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundStyle(.primary)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                            .background(Color.primary.opacity(0.07), in: RoundedRectangle(cornerRadius: 7))
                            .overlay(
                                RoundedRectangle(cornerRadius: 7)
                                    .stroke(Color.primary.opacity(0.1), lineWidth: 1)
                            )
                    }
                    .buttonStyle(.plain)
                }

                Button(action: onGoToDraft) {
                    Label(l10n.t("조합 수정", "Edit Draft", "修改阵容"), systemImage: "slider.horizontal.3")
                        .font(.system(size: 11, weight: .medium))
                        .foregroundStyle(.secondary)
                        .padding(.horizontal, 9)
                        .padding(.vertical, 5)
                        .background(Color.primary.opacity(0.04), in: RoundedRectangle(cornerRadius: 7))
                        .overlay(
                            RoundedRectangle(cornerRadius: 7)
                                .stroke(Color.primary.opacity(0.08), lineWidth: 1)
                        )
                }
                .buttonStyle(.plain)
            }

            PureLoadingMatchupRow(
                allySlots: allySlots,
                enemyPicks: enemyPicks,
                cardHeight: 196,
                selectedMyRole: effectiveMyRole,
                onSelectMyRole: { role in
                    withAnimation(.snappy(duration: 0.18)) {
                        myRole = (myRole == role ? nil : role)
                    }
                }
            )
            .padding(12)
            .background(Color.primary.opacity(0.03), in: RoundedRectangle(cornerRadius: 14))
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .stroke(Color.primary.opacity(0.08), lineWidth: 1)
            )
        }
    }

    private var emptyDraftPromptCard: some View {
        DetailCard {
            VStack(spacing: 10) {
                Image(systemName: "square.stack.3d.up")
                    .font(.system(size: 24))
                    .foregroundStyle(.secondary)
                Text(l10n.t("아직 선택된 팀 조합이 없습니다.", "No team composition selected yet.", "尚未选择任何阵容。"))
                    .font(.system(size: 13.5, weight: .semibold))
                Text(l10n.t("팀 조합 설계 탭에서 우리 팀과 상대 팀 챔피언을 추가하면\n파워커브, 상성 구도, AI 전술 브리핑이 자동으로 활성화됩니다.", "Add ally and enemy champions in Team Draft\nto unlock power curves, matchup insights, and AI tactical briefings.", "在「阵容搭配」标签页添加我方与敌方英雄，\n即可自动解锁强势期曲线、对局评估与 AI 战术简报。"))
                    .font(.system(size: 12))
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                Button(action: onGoToDraft) {
                    Text(l10n.t("팀 조합 설계로 이동", "Go to Team Draft", "前往阵容搭配"))
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 7)
                        .background(Color.accentColor, in: RoundedRectangle(cornerRadius: 8))
                }
                .buttonStyle(.plain)
                .padding(.top, 4)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 18)
        }
    }

    private var localAnalysisSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                SectionMicroLabel(title: l10n.t("실시간 조합 분석", "Live Comp Breakdown", "实时阵容分析"))
                Text(l10n.t("로컬 엔진 · 즉시 계산", "Local Engine · Instant", "本地引擎 · 实时计算"))
                    .font(.system(size: 10, weight: .medium))
                    .foregroundStyle(.secondary)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(Color.primary.opacity(0.05), in: Capsule())
                Spacer()
            }

            HStack(alignment: .top, spacing: 12) {
                DetailCard {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text(l10n.t("타이밍 파워커브 비교", "Power Curve Comparison", "前中后期战力对比"))
                                .font(.system(size: 12, weight: .bold))
                            Spacer()
                            HStack(spacing: 8) {
                                HStack(spacing: 4) {
                                    Circle().fill(Color.blue).frame(width: 6, height: 6)
                                    Text(l10n.t("우리 팀", "Ally", "我方")).font(.system(size: 10)).foregroundStyle(.secondary)
                                }
                                HStack(spacing: 4) {
                                    Circle().fill(Color.red).frame(width: 6, height: 6)
                                    Text(l10n.t("상대 팀", "Enemy", "敌方")).font(.system(size: 10)).foregroundStyle(.secondary)
                                }
                            }
                        }

                        VStack(spacing: 10) {
                            PowerCompareRow(label: l10n.t("초반", "Early", "前期"), allyValue: report.allyPower.early, enemyValue: report.enemyPower.early)
                            PowerCompareRow(label: l10n.t("중반", "Mid", "中期"), allyValue: report.allyPower.mid, enemyValue: report.enemyPower.mid)
                            PowerCompareRow(label: l10n.t("후반", "Late", "后期"), allyValue: report.allyPower.late, enemyValue: report.enemyPower.late)
                        }

                        HairlineDivider()

                        Text(report.timingVerdict)
                            .font(.system(size: 11.5, weight: .medium))
                            .foregroundStyle(.primary.opacity(0.9))
                            .lineSpacing(2.5)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
                .frame(maxWidth: .infinity)

                VStack(spacing: 12) {
                    DetailCard {
                        VStack(alignment: .leading, spacing: 9) {
                            Text(l10n.t("조합 상성 구도", "Matchup Dynamics", "阵容对局走势"))
                                .font(.system(size: 12, weight: .bold))

                            HStack(spacing: 8) {
                                Text(report.allyIdentity)
                                    .font(.system(size: 11, weight: .semibold))
                                    .foregroundStyle(.blue)
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 4)
                                    .background(Color.blue.opacity(0.12), in: Capsule())

                                Text("VS")
                                    .font(.system(size: 10, weight: .heavy, design: .monospaced))
                                    .foregroundStyle(.secondary)

                                Text(report.enemyIdentity)
                                    .font(.system(size: 11, weight: .semibold))
                                    .foregroundStyle(.red)
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 4)
                                    .background(Color.red.opacity(0.12), in: Capsule())
                            }

                            Text(report.matchupSummary)
                                .font(.system(size: 11.5))
                                .foregroundStyle(.primary.opacity(0.9))
                                .lineSpacing(2.5)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }

                    if !report.threats.isEmpty {
                        DetailCard {
                            VStack(alignment: .leading, spacing: 9) {
                                Text(l10n.t("상대 최우선 경계 대상", "Priority Enemy Threats", "敌方头号威胁"))
                                    .font(.system(size: 12, weight: .bold))

                                ForEach(Array(report.threats.enumerated()), id: \.element.id) { idx, threat in
                                    HStack(alignment: .top, spacing: 9) {
                                        ChampionBadge(champion: threat.champion, size: 28)
                                        VStack(alignment: .leading, spacing: 2) {
                                            HStack(spacing: 6) {
                                                Text(threat.champion.localizedName(l10n.language))
                                                    .font(.system(size: 12, weight: .semibold))
                                                Text(threat.tag)
                                                    .font(.system(size: 9.5, weight: .semibold))
                                                    .foregroundStyle(.red)
                                                    .padding(.horizontal, 6)
                                                    .padding(.vertical, 1.5)
                                                    .background(Color.red.opacity(0.11), in: Capsule())
                                            }
                                            Text(threat.reason)
                                                .font(.system(size: 11))
                                                .foregroundStyle(.secondary)
                                                .lineSpacing(2)
                                                .fixedSize(horizontal: false, vertical: true)
                                        }
                                    }
                                    if idx < report.threats.count - 1 {
                                        HairlineDivider()
                                    }
                                }
                            }
                        }
                    }
                }
                .frame(maxWidth: .infinity)
            }
        }
    }

    private var aiBriefingSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 10) {
                SectionMicroLabel(title: l10n.t("AI 심층 전술 브리핑", "AI Tactical Briefing", "AI 深度战术简报"))

                Text(l10n.t("OpenRouter · 클릭 시에만 호출", "OpenRouter · On-demand only", "OpenRouter · 仅点击时调用"))
                    .font(.system(size: 10, weight: .medium))
                    .foregroundStyle(.secondary)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(Color.primary.opacity(0.05), in: Capsule())

                Spacer()

                Button {
                    showAPIKeyPopover.toggle()
                } label: {
                    HStack(spacing: 5) {
                        Circle()
                            .fill(openRouterAPIKey.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? Color.orange : Color.green)
                            .frame(width: 6, height: 6)
                        Image(systemName: "key.fill")
                            .font(.system(size: 10.5))
                        Text(openRouterAPIKey.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? l10n.t("API 키 설정", "Set API Key", "配置密钥") : l10n.t("API 키 연결됨", "API Connected", "密钥已连接"))
                            .font(.system(size: 11, weight: .medium))
                    }
                    .foregroundStyle(.primary)
                    .padding(.horizontal, 9)
                    .padding(.vertical, 5)
                    .background(Color.primary.opacity(0.05), in: RoundedRectangle(cornerRadius: 7))
                    .overlay(
                        RoundedRectangle(cornerRadius: 7)
                            .stroke(Color.primary.opacity(0.1), lineWidth: 1)
                    )
                }
                .buttonStyle(.plain)
                .popover(isPresented: $showAPIKeyPopover, arrowEdge: .top) {
                    APIKeySettingsPopover(apiKey: $openRouterAPIKey)
                }

                Button {
                    Task { await runAIBriefing(forceRefresh: aiBriefing != nil) }
                } label: {
                    HStack(spacing: 5) {
                        if isLoadingAI {
                            ProgressView()
                                .controlSize(.small)
                                .scaleEffect(0.75)
                        } else {
                            Image(systemName: aiBriefing == nil ? "sparkles" : "arrow.clockwise")
                                .font(.system(size: 11, weight: .semibold))
                        }
                        Text(isLoadingAI ? l10n.t("분석 중...", "Analyzing...", "分析中...") : (aiBriefing == nil ? l10n.t("AI 전술 브리핑 생성", "Generate AI Briefing", "生成 AI 战术简报") : l10n.t("다시 분석", "Regenerate", "重新分析")))
                            .font(.system(size: 11.5, weight: .semibold))
                    }
                    .foregroundStyle(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(
                        RoundedRectangle(cornerRadius: 7)
                            .fill(canRunAI && !isLoadingAI ? Color.accentColor : Color.secondary.opacity(0.4))
                    )
                }
                .buttonStyle(.plain)
                .disabled(!canRunAI || isLoadingAI)
            }

            if let error = aiErrorMessage {
                HStack(spacing: 8) {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .font(.system(size: 12))
                        .foregroundStyle(.orange)
                    Text(error)
                        .font(.system(size: 11.5))
                        .foregroundStyle(.primary)
                    Spacer()
                }
                .padding(10)
                .background(Color.orange.opacity(0.1), in: RoundedRectangle(cornerRadius: 8))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.orange.opacity(0.28), lineWidth: 1)
                )
            }

            if let briefing = aiBriefing {
                VStack(alignment: .leading, spacing: 10) {
                    HStack(spacing: 8) {
                        Image(systemName: "sparkles")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundStyle(Color.accentColor)
                        Text(briefing.headline)
                            .font(.system(size: 13.5, weight: .bold))
                        Spacer()
                        Text(l10n.t("현재 조합 캐시됨", "Cached for this draft", "当前阵容已缓存"))
                            .font(.system(size: 10))
                            .foregroundStyle(.secondary)
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 9)
                    .background(Color.accentColor.opacity(0.09), in: RoundedRectangle(cornerRadius: 9))
                    .overlay(
                        RoundedRectangle(cornerRadius: 9)
                            .stroke(Color.accentColor.opacity(0.22), lineWidth: 1)
                    )

                    LazyVGrid(columns: [GridItem(.flexible(), spacing: 10), GridItem(.flexible(), spacing: 10)], spacing: 10) {
                        TacticalBriefingCard(icon: "flag.checkered", title: l10n.t("핵심 승리 조건", "Win Condition", "核心致胜条件"), bodyText: briefing.winCondition, tint: .blue)
                        TacticalBriefingCard(icon: "sunrise.fill", title: l10n.t("초반 라인전 · 동선", "Early Laning & Pathing", "前期对线与节奏"), bodyText: briefing.earlyGame, tint: .green)
                        TacticalBriefingCard(icon: "map.fill", title: l10n.t("중반 사이드 · 오브젝트", "Mid-Game Macro & Objectives", "中期运营与资源"), bodyText: briefing.midGame, tint: .orange)
                        TacticalBriefingCard(icon: "bolt.shield.fill", title: l10n.t("한타 포지셔닝 · 경계", "Teamfight & Target Focus", "团战站位与集火"), bodyText: briefing.teamfight, tint: .purple)
                    }
                }
            } else {
                DetailCard {
                    HStack(spacing: 10) {
                        Image(systemName: "wand.and.stars")
                            .font(.system(size: 16))
                            .foregroundStyle(.secondary)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(canRunAI ? l10n.t("버튼을 누르면 현재 조합에 맞춘 4단계 실전 전술 리포트를 생성합니다.", "Click the button to generate a 4-stage game plan tailored to this exact draft.", "点击按钮即可生成针对当前阵容的四阶段实战战术简报。") : l10n.t("우리 팀과 상대 팀에 최소 1명씩 챔피언을 넣어야 AI 브리핑을 실행할 수 있습니다.", "Add at least 1 ally and 1 enemy champion to run AI briefing.", "我方与敌方各至少选择 1 名英雄后才可运行 AI 简报。"))
                                .font(.system(size: 12, weight: .medium))
                            Text(l10n.t("같은 조합에서는 캐시된 결과를 재사용하므로 크레딧이 중복 소모되지 않습니다.", "Results are cached per draft and language so credits are not spent twice.", "相同阵容与语言下将自动复用缓存结果，不会重复消耗额度。"))
                                .font(.system(size: 11))
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                    }
                }
            }
        }
    }

    private var myChampionSelectorBar: some View {
        HStack(spacing: 10) {
            HStack(spacing: 5) {
                Image(systemName: "person.crop.circle.fill")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(.blue)
                Text(l10n.t("내 챔피언", "Playing As", "我的英雄"))
                    .font(.system(size: 11, weight: .bold))
                    .foregroundStyle(.secondary)
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 6) {
                    Button {
                        withAnimation(.snappy(duration: 0.18)) {
                            myRole = nil
                        }
                    } label: {
                        Text(l10n.t("팀 전체", "Full Team", "全队视角"))
                            .font(.system(size: 11, weight: effectiveMyRole == nil ? .bold : .medium))
                            .foregroundStyle(effectiveMyRole == nil ? .white : .secondary)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                            .background(
                                Capsule().fill(effectiveMyRole == nil ? Color.blue : Color.primary.opacity(0.06))
                            )
                    }
                    .buttonStyle(.plain)

                    ForEach(Role.allCases) { role in
                        if let champ = allySlots[role] {
                            let isSelected = (effectiveMyRole == role)
                            Button {
                                withAnimation(.snappy(duration: 0.18)) {
                                    myRole = isSelected ? nil : role
                                }
                            } label: {
                                HStack(spacing: 4) {
                                    if isSelected {
                                        Text("ME")
                                            .font(.system(size: 9, weight: .black, design: .rounded))
                                            .padding(.horizontal, 4)
                                            .padding(.vertical, 1)
                                            .background(Capsule().fill(Color.white.opacity(0.24)))
                                    }
                                    Text("\(role.localizedName(l10n.language)) · \(champ.localizedName(l10n.language))")
                                        .font(.system(size: 11, weight: isSelected ? .bold : .medium))
                                }
                                .foregroundStyle(isSelected ? .white : .primary)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 5)
                                .background(
                                    Capsule().fill(isSelected ? Color.blue : Color.primary.opacity(0.06))
                                )
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
            }

            Spacer(minLength: 4)

            if let myChamp = myChampion {
                Text(l10n.t(
                    "AI 브리핑이 \(myChamp.localizedName(.ko)) 1인칭 시점으로 분석됩니다",
                    "AI briefing tailored to \(myChamp.localizedName(.en))",
                    "AI 简报将按\(myChamp.localizedName(.zhHans))第一视角生成"
                ))
                .font(.system(size: 10.5, weight: .medium))
                .foregroundStyle(.blue)
                .lineLimit(1)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(Color.primary.opacity(0.035))
                .overlay(
                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                        .stroke(Color.primary.opacity(0.07), lineWidth: 1)
                )
        )
    }

    private func runAIBriefing(forceRefresh: Bool) async {
        let trimmedKey = openRouterAPIKey.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedKey.isEmpty else {
            showAPIKeyPopover = true
            aiErrorMessage = l10n.t("먼저 OpenRouter API 키를 입력해 주세요. 한 번 입력하면 앱을 껐다 켜도 유지됩니다.", "Please enter your OpenRouter API key first. It is saved locally across restarts.", "请先输入 OpenRouter API 密钥，保存后重启应用仍会保留。")
            return
        }

        if !forceRefresh, let cached = MatchupAICache.shared.cached(for: draftCacheKey) {
            aiBriefing = cached
            return
        }

        isLoadingAI = true
        aiErrorMessage = nil
        do {
            let result = try await MatchupAIService.fetchBriefing(
                apiKey: trimmedKey,
                myRole: effectiveMyRole,
                allySlots: allySlots,
                enemies: enemyPicks
            )
            MatchupAICache.shared.store(result, for: draftCacheKey)
            withAnimation(.snappy(duration: 0.22)) {
                aiBriefing = result
            }
        } catch {
            aiErrorMessage = error.localizedDescription
        }
        isLoadingAI = false
    }
}

// ============================================================================
// MARK: - 4. 순수 5 vs 5 로딩 일러스트 컴포넌트 & 전체 펼치기 시트 (텍스트 없음)
// ============================================================================

struct PureLoadingMatchupRow: View {
    @ObservedObject private var l10n = LanguageManager.shared
    let allySlots: [Role: Champion]
    let enemyPicks: [Champion]
    let cardHeight: CGFloat
    var selectedMyRole: Role? = nil
    var onSelectMyRole: ((Role) -> Void)? = nil

    var body: some View {
        HStack(spacing: 12) {
            HStack(spacing: 6) {
                ForEach(Role.allCases) { role in
                    let isMe = (selectedMyRole == role && allySlots[role] != nil)
                    PureLoadingArtCard(
                        champion: allySlots[role],
                        sideColor: .blue,
                        height: cardHeight
                    )
                    .overlay {
                        if isMe {
                            RoundedRectangle(cornerRadius: 10, style: .continuous)
                                .stroke(Color.cyan, lineWidth: 2.5)
                        }
                    }
                    .overlay(alignment: .topLeading) {
                        if isMe {
                            Text("ME")
                                .font(.system(size: 9, weight: .black, design: .rounded))
                                .foregroundStyle(.white)
                                .padding(.horizontal, 5)
                                .padding(.vertical, 2)
                                .background(Capsule().fill(Color.blue))
                                .shadow(color: .black.opacity(0.45), radius: 2, y: 1)
                                .padding(5)
                        }
                    }
                    .contentShape(Rectangle())
                    .onTapGesture {
                        guard allySlots[role] != nil, let onSelectMyRole else { return }
                        onSelectMyRole(role)
                    }
                }
            }
            .frame(maxWidth: .infinity)

            Text("VS")
                .font(.system(size: 13, weight: .black, design: .monospaced))
                .foregroundStyle(.secondary)
                .frame(width: 28)

            HStack(spacing: 6) {
                ForEach(0..<5, id: \.self) { index in
                    let champ = index < enemyPicks.count ? enemyPicks[index] : nil
                    PureLoadingArtCard(
                        champion: champ,
                        sideColor: .red,
                        height: cardHeight
                    )
                }
            }
            .frame(maxWidth: .infinity)
        }
    }
}

struct PureLoadingArtCard: View {
    @ObservedObject private var l10n = LanguageManager.shared
    let champion: Champion?
    let sideColor: Color
    let height: CGFloat

    @State private var loadingImage: NSImage?
    @State private var loadedId: String?

    private var activeImage: NSImage? {
        guard let champion else { return nil }
        if let cached = ChampionIconCache.shared.cachedLoadingArt(for: champion.id) {
            return cached
        }
        return loadedId == champion.id ? loadingImage : nil
    }

    var body: some View {
        Color.clear
            .frame(maxWidth: .infinity)
            .frame(height: height)
            .overlay {
                if let champion {
                    if let image = activeImage {
                        Image(nsImage: image)
                            .resizable()
                            .scaledToFill()
                    } else {
                        LinearGradient(
                            colors: [champion.accentColor.opacity(0.38), sideColor.opacity(0.16)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    }
                } else {
                    ZStack {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.primary.opacity(0.025))
                        Image(systemName: "person.fill")
                            .font(.system(size: 18))
                            .foregroundStyle(Color.secondary.opacity(0.22))
                    }
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(
                        champion != nil ? sideColor.opacity(0.42) : Color.primary.opacity(0.08),
                        style: champion != nil ? StrokeStyle(lineWidth: 1.2) : StrokeStyle(lineWidth: 1, dash: [4, 4])
                    )
            )
            .help(champion?.name ?? "")
            .task(id: champion?.id) {
                guard let champion else {
                    loadingImage = nil
                    loadedId = nil
                    return
                }
                if let cached = ChampionIconCache.shared.cachedLoadingArt(for: champion.id) {
                    loadingImage = cached
                    loadedId = champion.id
                    return
                }
                let fetched = await ChampionIconCache.shared.loadLoadingArt(for: champion)
                guard !Task.isCancelled else { return }
                withAnimation(.easeOut(duration: 0.22)) {
                    loadingImage = fetched
                    loadedId = champion.id
                }
            }
    }
}

struct ExpandedLoadingShowcaseSheet: View {
    @ObservedObject private var l10n = LanguageManager.shared
    let allySlots: [Role: Champion]
    let enemyPicks: [Champion]
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack(alignment: .topTrailing) {
            PureLoadingMatchupRow(
                allySlots: allySlots,
                enemyPicks: enemyPicks,
                cardHeight: 420
            )
            .padding(24)

            Button {
                dismiss()
            } label: {
                Image(systemName: "xmark")
                    .font(.system(size: 11, weight: .bold))
                    .foregroundStyle(.secondary)
                    .frame(width: 26, height: 26)
                    .background(.ultraThinMaterial, in: Circle())
                    .overlay(
                        Circle().stroke(Color.primary.opacity(0.12), lineWidth: 1)
                    )
            }
            .buttonStyle(.plain)
            .keyboardShortcut(.cancelAction)
            .padding(12)
        }
        .frame(minWidth: 940, minHeight: 468)
        .background(.ultraThinMaterial)
    }
}

// ============================================================================
// MARK: - 5. 보조 컴포넌트 (파워커브 바 · 전술 카드 · API 키 설정 팝오버)
// ============================================================================

struct PowerCompareRow: View {
    @ObservedObject private var l10n = LanguageManager.shared
    let label: String
    let allyValue: Double
    let enemyValue: Double

    private var edgeText: String {
        let diff = allyValue - enemyValue
        if diff >= 5 { return l10n.t("아군 우세", "Ally Edge", "我方占优") }
        if diff <= -5 { return l10n.t("상대 우세", "Enemy Edge", "敌方占优") }
        return l10n.t("백중세", "Even", "势均力敌")
    }

    private var edgeColor: Color {
        let diff = allyValue - enemyValue
        if diff >= 5 { return .blue }
        if diff <= -5 { return .red }
        return .secondary
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(label)
                    .font(.system(size: 11.5, weight: .semibold))
                Spacer()
                Text(edgeText)
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundStyle(edgeColor)
            }

            HStack(spacing: 8) {
                Text("\(Int(allyValue.rounded()))")
                    .font(.system(size: 10.5, weight: .semibold, design: .monospaced))
                    .foregroundStyle(.blue)
                    .frame(width: 22, alignment: .trailing)

                GeometryReader { geo in
                    let total = max(1, allyValue + enemyValue)
                    let allyRatio = CGFloat(allyValue / total)
                    HStack(spacing: 2) {
                        Capsule()
                            .fill(Color.blue.opacity(0.8))
                            .frame(width: max(8, (geo.size.width - 2) * allyRatio))
                        Capsule()
                            .fill(Color.red.opacity(0.75))
                            .frame(maxWidth: .infinity)
                    }
                }
                .frame(height: 7)

                Text("\(Int(enemyValue.rounded()))")
                    .font(.system(size: 10.5, weight: .semibold, design: .monospaced))
                    .foregroundStyle(.red)
                    .frame(width: 22, alignment: .leading)
            }
        }
    }
}

struct TacticalBriefingCard: View {
    let icon: String
    let title: String
    let bodyText: String
    let tint: Color

    var body: some View {
        DetailCard {
            VStack(alignment: .leading, spacing: 7) {
                HStack(spacing: 6) {
                    Image(systemName: icon)
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundStyle(tint)
                    Text(title)
                        .font(.system(size: 11.5, weight: .bold))
                }
                Text(bodyText)
                    .font(.system(size: 12))
                    .foregroundStyle(.primary.opacity(0.92))
                    .lineSpacing(3)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}

struct APIKeySettingsPopover: View {
    @ObservedObject private var l10n = LanguageManager.shared
    @Binding var apiKey: String
    @State private var draftKey: String = ""
    @State private var savedNotice: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 6) {
                Image(systemName: "key.fill")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(Color.accentColor)
                Text(l10n.t("OpenRouter API 키 설정", "OpenRouter API Key", "配置 OpenRouter 密钥"))
                    .font(.system(size: 13, weight: .bold))
            }

            Text(l10n.t("입력한 키는 이 Mac의 로컬 저장소에만 안전하게 보관되며,\n앱을 종료했다 다시 실행해도 그대로 유지됩니다.", "Your key is stored locally on this Mac only\nand persists across app restarts.", "密钥仅保存在本机本地存储中，\n重启应用后仍会自动保留。"))
                .font(.system(size: 11))
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)

            SecureField("sk-or-v1-...", text: $draftKey)
                .textFieldStyle(.roundedBorder)
                .font(.system(size: 11.5, design: .monospaced))

            HStack {
                if !apiKey.isEmpty {
                    Button(l10n.t("키 삭제", "Clear Key", "清除密钥")) {
                        apiKey = ""
                        draftKey = ""
                        savedNotice = false
                    }
                    .font(.system(size: 11))
                    .foregroundStyle(.red)
                    .buttonStyle(.plain)
                }

                Spacer()

                if savedNotice {
                    Text(l10n.t("저장 완료", "Saved", "已保存"))
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundStyle(.green)
                }

                Button(l10n.t("저장", "Save", "保存")) {
                    apiKey = draftKey.trimmingCharacters(in: .whitespacesAndNewlines)
                    savedNotice = true
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.small)
            }
        }
        .padding(14)
        .frame(width: 310)
        .onAppear {
            draftKey = apiKey
            savedNotice = false
        }
    }
}
