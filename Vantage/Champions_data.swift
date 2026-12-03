import Foundation

enum ChampionDatabase {
    static let all: [Champion] = [
        Champion(
            id: "garen",
            name: "가렌",
            englishName: "Garen",
            initial: "가",
            accentHex: 0x9B473A,
            roles: [.top],
            tier: "2티어",
            baseScore: 50.87,
            tags: [.bruiser, .frontline, .engage],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 결의 (뼈 방패 / 과잉성장)",
                coreItems: ["망자의 갑옷", "발걸음 분쇄기", "칠흑의 양날 도끼"],
                boots: "광전사의 군화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["jax": 4.54, "yasuo": 4.13, "sylas": 3.98, "ksante": 3.23, "illaoi": 2.84, "riven": 2.78, "camille": -4.64, "kayle": -3.58, "darius": -3.11, "quinn": -2.70, "vayne": -1.97, "wukong": -1.96],
            synergies: [:],
            specificMatchupNotes: ["ambessa": "암베사의 Q는 가렌의 E로 끊고, W 보호막은 Q로 깨뜨려보세요. 패시브 회복을 믿고 짧은 딜교 후 유지력 싸움에서 우위를 점하세요.", "rumble": "럼블의 E를 맞기 전에 E로 접근해 침묵을 걸어 연계를 끊고, 과열 상태에서 Q로 체력을 깎아 킬각을 잡거나 유지력을 발휘하세요.", "shen": "쉔의 Q를 맞기 전에 E로 침묵을 걸어 연계를 끊고, W가 빠졌을 때 패시브로 딜교 후 빠지며 유지력 싸움에서 우위를 점하세요.", "gwen": "그웬의 Q 4스택을 E로 회피한 뒤 Q로 침묵을 걸어 연계를 끊고, W를 강제 돌진시켜 근접전을 강요하고 킬각을 잡아내세요.", "volibear": "볼리베어의 Q를 맞기 전에 E로 거리를 좁히고 Q로 침묵을 걸어 연계를 끊고, 장기전을 유도하며 정복자 스택을 쌓아주세요.", "gragas": "그라가스의 Q를 미리 밟아 출혈을 확보한 후, E로 돌진을 끊고 Q1타로 폭딜을 넣은 후 유지력을 활용하세요.", "pantheon": "판테온의 패시브 5스택 강화 W는 3연타 판정이므로 Q로 침묵을 끊고 E로 접근해 정복자 스택을 쌓으세요. 상대의 E는 각도를 잘 조절해 포탑 다이브를 받아내세요.", "poppy": "뽀삐가 용감한 돌진(E)으로 진입하려 할 때 결정타(Q) 침묵과 용기(W)로 받아치고 심판(E) 회전 딜로 압도하세요.", "tahmkench": "탐 켄치의 Q 3스택 전에 E로 침묵을 걸어 연계를 끊고, 체력이 낮아지면 점화로 마무리하세요.", "yorick": "요릭의 Q 무덤을 미리 파괴하고 W로 E를 맞히면 망령이 도약하지 못하게 하세요. W로 점멸을 강제로 빼고 Q 침묵으로 망령 소환을 끊어 유지력 싸움을 유리하게 가져가세요.", "illaoi": "일라오이의 E가 벽 근처 촉수 2개 사이에 적중되면 즉시 Q로 침묵을 걸어 연계를 끊으세요. E를 맞히고 R로 접근해 정복자 스택과 패시브로 킬각을 잡아야 합니다.", "heimerdinger": "하이머딩거의 Q 포탑을 E로 밀어내고, 포탑이 강화 레이저를 발사하기 전에 접근하세요. 포탑 체력이 50% 이하로 떨어지면 Q로 침묵을 걸어 연계를 끊고 E로 킬각을 잡아야 합니다.", "gangplank": "갱플랭크의 Q 평타 초기화와 E 화약통을 점멸로 회피하세요. E가 터지기 전에 Q 침묵으로 딜교를 끊고 패시브 체력 재생으로 유지력을 유지하세요.", "olaf": "올라프의 Q 역류는 가렌의 W 보호막을 무시하지 못하니 절반 이하 체력으로 Q를 흘려주세요. E로 접근해 침묵을 걸고 정복자 스택을 빠르게 쌓아 지속 딜로 우위를 점하세요.", "sion": "사이온의 E 미니언 밀어내기는 방어력 감소와 슬로우가 걸리므로 E 적중 직후 Q 차징을 연계해 딜교를 이기세요. 부쉬에서 풀차지 Q로 상대 시야를 차단하고 한타에서 광역 에어본을 활용하세요.", "chogath": "초가스의 패시브 회복을 무시하기 위해 Q 침묵으로 E 슬로우를 먼저 맞히세요. 흉포한 울부짖음(W)으로 침묵을 걸어 연계를 끊고 정복자 스택을 쌓은 E로 킬각을 잡아보세요.", "drmundo": "문도의 Q는 체력 회복을 끊는 망자의 갑옷을 빠르게 올려 유지력을 높히세요. E로 침묵을 걸어 그의 Q를 끊고 정복자 스택을 쌓아 맞딜 우위를 점한 뒤 점화로 마무리하세요.", "nasus": "나서스의 Q 스택이 50을 넘기 전 6레벨 이전에 E로 접근해 침묵을 걸어 연계를 끊으세요. Q 스택이 쌓이면 체력이 낮아질 때까지 기다렸다가 E+Q+평타로 킬각을 잡아야 합니다.", "kennen": "케넨의 Q 평타 5타 표식이 장전된 타이밍에 E로 접근해 침묵으로 연계를 끊고 W 평-W-Q 콤보를 꽂아넣으세요.", "trundle": "트런들의 1레벨 Q 깨물기로 가렌의 공격력을 감소시키며 맞딜을 강하게 가져가세요.", "kled": "클레드의 W는 1~2레벨에 찍지 말고 교전 직전에 찍어 폭딜을 받아내고 Q 침묵으로 재탑승을 방해하세요.", "singed": "신지드의 W가 꺼지기 전에 Q 침묵-E로 속박을 걸고, W가 빠졌을 때 포탑 사이로 파고들어 킬각을 노리세요."],
            tips: ["가렌의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "galio",
            name: "갈리오",
            englishName: "Galio",
            initial: "갈",
            accentHex: 0x587CAB,
            roles: [.mid, .sup],
            tier: "3티어",
            baseScore: 50.46,
            tags: [.frontline, .engage, .burst],
            build: CoreBuild(
                keystoneRune: "여진",
                runeTree: "결의 · 마법 (마나순환 팔찌 / 깨달음)",
                coreItems: ["공허한 광휘", "존야의 모래시계", "워모그의 갑옷"],
                boots: "헤르메스의 발걸음",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["akali": 3.47, "ryze": 3.10, "locke": 2.84, "katarina": 2.67, "irelia": 2.67, "mel": 2.55, "ahri": -4.11, "veigar": -3.29, "ziggs": -2.47, "velkoz": -2.44, "swain": -2.01, "zed": -1.90],
            synergies: [:],
            specificMatchupNotes: ["ahri": "아리 궁극기(R) 돌진 시 존야로 무적을 만들고 W로 도발을 걸어 킬각을 내세요.", "zed": "제드가 W 그림자로 접근하면 갈리오가 W로 그림자를 물고 Q를 역방향으로 던지세요.", "leblanc": "르블랑 W-Q-E 콤보 시 갈리오 W로 띄우고 Q로 슬로우를 걸어 끊으세요.", "akali": "갈리오의 E로 아칼리의 은신을 띄우고 Q로 슬로우를 걸어 궁극기 진입을 차단한 뒤 존야로 R2타 암살을 피하세요.", "rell": "렐의 Q로 보호막을 파괴하려 할 때 갈리오의 W로 진입해 패시브로 밀어내고 보호막을 벗겨내세요. R 광역 CC를 피하기 위해 점멸이나 존야로 거리를 벌리세요.", "pyke": "파이크의 Q로 진입할 때 갈리오의 W로 시야를 피해 빠져나오고 패시브로 라인을 밀어 6레벨 전 합류 각을 잡아보세요. 궁극기에는 존야로 무적 시간을 확보하고 20분 전에 적극적인 푸시와 한타로 이득을 굴려보세요.", "renata": "레나타의 W는 부활 각을 보려는 순간에 갈리오의 Q로 밀어내거나 패시브로 끊어내세요. R은 투사체가 느려 미리 예측하고 역관광을 노려보세요.", "katarina": "카타리나의 Q(W)로 라인 푸시가 들어오면 패시브로 광역 평타를 날려 체력을 깎으세요. 그녀의 R 시전 시 존야를 사용해 즉발 CC기를 무력화하고 패시브 초기화를 노리세요.", "talon": "탈론의 2레벨 갈퀴손(W) 왕복 2타는 공허의 광휘로 즉시 받아치세요. Q-평타로 패시브 출혈과 감전을 동시에 터트리며, 6레벨 이후에는 영웅출현(R)으로 바텀 로밍을 방해하고 사이드 합류 각을 잡아야 합니다.", "fizz": "피즈의 Q-평-W 감전 딜교 시 패시브로 라인을 밀어내고 E로 재간둥이를 피하세요. 6레벨 이후 R로 피즈의 R을 무력화하고 킬각을 잡아야 합니다.", "locke": "로크의 Q는 미니언을 관통하니 1~2레벨엔 패시브로 라인을 밀어 거리를 확보하세요. 3레벨과 6레벨에 Q-평-E로 감전·점화 폭딜을 넣어 주도권을 잡으세요.", "seraphine": "세라핀의 Q(음파)는 갈리오의 패시브 광역 평타로 빠르게 밀어내세요. W(소리 장막) 사용 시 패시브 2중 시전을 공격 스킬보다 먼저 사용하여 보호막과 힐을 무효화하세요.", "morgana": "모르가나의 칠흑의 방(E)으로 CC 면역을 미리 걸어주고, 어둠의 속박(Q)을 좁은 지형에서 맞추어 라인을 밀어내세요.", "brand": "브랜드의 Q로 미니언이 불타기 시작한 타이밍에 E를 미리 사용하고, E-Q-W 콤보로 패시브 3스택을 쌓아 광역 폭발을 유도하세요.", "neeko": "니코의 Q(변신) 타이밍을 노려 패시브로 밀어내고 E로 속박을 걸어 로밍을 저지하세요.", "swain": "스웨인의 Q를 패시브와 Q로 밀어내고 W 슬로우로 발을 묶은 뒤 R로 회복을 방해하세요.", "velkoz": "벨코즈의 Q를 예측해 미리 W로 막거나 거리를 좁히세요. 패시브 3스택이 쌓이면 R로 고정 피해를 넣어 순식간에 킬각을 잡으세요.", "zyra": "자이라의 Q나 E 직후 W를 발사해 슬로우와 피해를 동시에 맞히고, 오브젝트 앞에서는 패시브 씨앗을 미리 깔으세요."],
            tips: ["갈리오의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "gangplank",
            name: "갱플랭크",
            englishName: "Gangplank",
            initial: "갱",
            accentHex: 0xA55C2B,
            roles: [.top],
            tier: "2티어",
            baseScore: 50.79,
            tags: [.bruiser],
            build: CoreBuild(
                keystoneRune: "착취의 손아귀",
                runeTree: "결의 · 영감 (비스킷 배달 / 우주적 통찰력)",
                coreItems: ["삼위일체", "징수의 총", "무한의 대검"],
                boots: "명석함의 아이오니아 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["vayne": 4.28, "heimerdinger": 3.60, "renekton": 3.31, "yasuo": 2.75, "singed": 2.27, "yone": 2.23, "kayle": -3.35, "drmundo": -2.68, "tahmkench": -2.48, "trundle": -2.00, "sion": -1.67, "gwen": -1.18],
            synergies: [:],
            specificMatchupNotes: ["mordekaiser": "괴혈병 치료(W)를 궁극기(R) 해제용으로만 아끼고 화약통(E)으로 빠져나오세요."],
            tips: ["갱플랭크의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "gragas",
            name: "그라가스",
            englishName: "Gragas",
            initial: "그",
            accentHex: 0x943726,
            roles: [.top, .jungle, .mid],
            tier: "4티어",
            baseScore: 49.68,
            tags: [.bruiser, .burst],
            build: CoreBuild(
                keystoneRune: "신비로운 유성",
                runeTree: "마법 · 영감 (비스킷 배달 / 우주적 통찰력)",
                coreItems: ["영겁의 지팡이", "우주의 추진력", "존야의 모래시계"],
                boots: "명석함의 아이오니아 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["khazix": 2.88, "tryndamere": 2.72, "heimerdinger": 2.69, "kayle": 2.58, "rumble": 2.51, "viego": 1.84, "garen": -2.29, "mordekaiser": -2.09, "quinn": -1.68, "ornn": -1.62, "sylas": -1.58, "poppy": -1.58],
            synergies: [:],
            specificMatchupNotes: ["camille": "그라가스는 카밀의 E2타를 몸통 박치기(E)로 차단한 뒤 W-Q로 압승하세요.", "jax": "그라가스는 잭스의 Q-E를 E로 끊고, Q 슬로우와 난입으로 일방적으로 압박하세요."],
            tips: ["그라가스의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "graves",
            name: "그레이브즈",
            englishName: "Graves",
            initial: "그",
            accentHex: 0xAB5043,
            roles: [.jungle],
            tier: "4티어",
            baseScore: 49.41,
            tags: [.hypercarry],
            build: CoreBuild(
                keystoneRune: "기민한 발놀림",
                runeTree: "정밀 · 마법 (절대 집중 / 물 위를 걷는 자)",
                coreItems: ["요우무의 유령검", "징수의 총", "세릴다의 원한"],
                boots: "판금 장화",
                spells: ["강타", "점멸"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["pantheon": 2.64, "warwick": 2.16, "zed": 1.99, "reksai": 1.86, "qiyana": 1.60, "ambessa": 1.51, "ivern": -2.64, "naafiri": -2.53, "fiddlesticks": -2.42, "zyra": -2.41, "evelynn": -2.29, "masteryi": -2.22],
            synergies: [:],
            specificMatchupNotes: ["jarvaniv": "자르반의 E-Q 깃창 콤보를 점멸로 빼고 W-Q로 둔화시킨 뒤, 6레벨 이후 화약 역류(Q)로 선딜을 끊고 강타로 마무리하세요.", "shaco": "샤코의 깜짝 상자(W)는 3레벨까지 빠르게 찍고 그레이브즈는 3레벨에 맞춰 샤코의 정글을 카정하세요."],
            tips: ["그레이브즈의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "gwen",
            name: "그웬",
            englishName: "Gwen",
            initial: "그",
            accentHex: 0x276E96,
            roles: [.top, .jungle],
            tier: "3티어",
            baseScore: 50.09,
            tags: [.bruiser],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 결의 (뼈 방패 / 과잉성장)",
                coreItems: ["내셔의 이빨", "균열 생성기", "라바돈의 죽음모자"],
                boots: "판금 장화",
                spells: ["유체화", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["drmundo": 6.14, "yorick": 3.47, "illaoi": 3.21, "xinzhao": 2.85, "malphite": 2.55, "jarvaniv": 2.36, "akali": -3.54, "tryndamere": -3.35, "warwick": -3.15, "riven": -2.83, "yasuo": -2.67, "briar": -2.56],
            synergies: [:],
            specificMatchupNotes: ["ksante": "크산테의 Q3타와 패시브로 방어력을 무시하고 끝까지 추격하지 못하게 하세요.", "ornn": "오른의 W는 저지 불가이므로 신성한 안개로 경계선을 유지해 불안정 표식을 무시하고, Q 4스택으로 유지력을 무력화하세요.", "drmundo": "문도의 Q는 체력 비례 피해가 강하니 체력 50% 이하로 떨어지면 W로 무적 상태로 전환하세요. Q 4스택 후 E로 돌진해 문도의 R 각을 뺏고 순간이동으로 안전하게 복귀하세요.", "skarner": "스카너의 이쉬탈(E)은 벽을 통과하지만, 그웬의 W로 안전하게 대처하고 Q 4스택으로 빠르게 킬각을 잡아야 합니다."],
            tips: ["그웬의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "gnar",
            name: "나르",
            englishName: "Gnar",
            initial: "나",
            accentHex: 0xAA592C,
            roles: [.top],
            tier: "4티어",
            baseScore: 49.15,
            tags: [.bruiser, .frontline, .engage],
            build: CoreBuild(
                keystoneRune: "기민한 발놀림",
                runeTree: "정밀 · 결의 (뼈 방패 / 과잉성장)",
                coreItems: ["삼위일체", "칠흑의 양날 도끼", "스테락의 도전"],
                boots: "신속의 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["volibear": 2.91, "ksante": 2.79, "renekton": 2.76, "sett": 2.28, "tryndamere": 2.27, "fiora": 2.03, "malphite": -3.71, "nasus": -2.86, "irelia": -2.55, "sylas": -2.51, "kennen": -2.25, "heimerdinger": -2.21],
            synergies: [:],
            specificMatchupNotes: ["darius": "나르는 다리우스의 E 점프를 유체화나 E로 당겼을 때만 탈출용으로 아끼세요.", "garen": "가렌의 W-Q 콤보 시 미니 나르 E로 도주하고 메가 나르 R로 역킬을 내세요.", "singed": "신지드의 W가 빠졌을 때 분노 100% 상태에서 E로 접근해 평타와 스킬로 딜을 넣으세요."],
            tips: ["나르의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "nami",
            name: "나미",
            englishName: "Nami",
            initial: "나",
            accentHex: 0x268894,
            roles: [.sup],
            tier: "2티어",
            baseScore: 51.02,
            tags: [.peel, .burst],
            build: CoreBuild(
                keystoneRune: "수호자",
                runeTree: "결의 · 영감",
                coreItems: ["강철의 솔라리 펜던트", "기사의 맹세", "구원"],
                boots: "명석함의 아이오니아 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["pantheon": 3.29, "shaco": 2.83, "ashe": 2.65, "swain": 2.60, "xerath": 2.19, "lux": 2.18, "amumu": -2.22, "blitzcrank": -1.47, "thresh": -1.41, "galio": -1.33, "braum": -1.12, "leona": -0.83],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["나미의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "nasus",
            name: "나서스",
            englishName: "Nasus",
            initial: "나",
            accentHex: 0x8D48C1,
            roles: [.top],
            tier: "3티어",
            baseScore: 50.17,
            tags: [.bruiser, .frontline, .engage],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 결의",
                coreItems: ["삼위일체", "갈라진 하늘", "스테락의 도전"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["vladimir": 5.65, "drmundo": 3.63, "irelia": 2.88, "gnar": 2.86, "tryndamere": 2.83, "malphite": 2.61, "zaahen": -3.39, "aatrox": -3.37, "ambessa": -2.82, "garen": -2.40, "wukong": -2.32, "ksante": -2.12],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["나서스의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "naafiri",
            name: "나피리",
            englishName: "Naafiri",
            initial: "나",
            accentHex: 0xC98D6C,
            roles: [.mid, .jungle],
            tier: "3티어",
            baseScore: 49.98,
            tags: [.assassin, .pick, .bruiser],
            build: CoreBuild(
                keystoneRune: "감전",
                runeTree: "지배 · 정밀 (승전보 / 최후의 일격)",
                coreItems: ["월식", "세릴다의 원한", "오만"],
                boots: "헤르메스의 발걸음",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["khazix": 3.49, "ivern": 3.32, "jayce": 3.18, "graves": 2.53, "udyr": 2.53, "qiyana": 2.52, "hecarim": -4.01, "wukong": -3.92, "yone": -3.81, "zyra": -3.53, "kayn": -3.31, "nunu": -2.56],
            synergies: [:],
            specificMatchupNotes: ["syndra": "신드라 Q 초반 파편 40개 시 W로 접근을 차단하고 E로 킬각을 잡으세요.", "zoe": "조이의 E를 벽 너머에서 사용하면 내 Q1타-2타로 출혈을 쌓고, R로 접근해 감전으로 마무리하세요."],
            tips: ["나피리의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "nautilus",
            name: "노틸러스",
            englishName: "Nautilus",
            initial: "노",
            accentHex: 0x94502D,
            roles: [.sup],
            tier: "4티어",
            baseScore: 49.45,
            tags: [.frontline, .engage, .peel],
            build: CoreBuild(
                keystoneRune: "여진",
                runeTree: "결의 · 영감 (비스킷 배달 / 우주적 통찰력)",
                coreItems: ["강철의 솔라리 펜던트", "기사의 맹세", "지크의 융합"],
                boots: "신속의 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["yuumi": 4.95, "ashe": 3.70, "karma": 2.65, "shaco": 2.45, "pantheon": 2.31, "tahmkench": 1.81, "rell": -4.36, "renata": -3.30, "taric": -3.23, "rakan": -3.10, "alistar": -2.63, "braum": -2.54],
            synergies: [:],
            specificMatchupNotes: ["lulu": "룰루의 E-평-Q 콤보는 Q로 끊고, 변이(W) 타이밍에 폭뢰(R)로 에어본을 먹여 진형을 붕괴시킨 뒤 점화로 킬각을 잡아보세요.", "nami": "나미 Q는 노틸러스 Q로 무력화하고, E 슬로우 후 W 폭뢰로 에어본을 먹이며 킬각을 잡아보세요.", "senna": "세나의 Q-평타 2타 콤보를 예측해 Q 닻줄 견인(E)으로 세나를 끌어당기고, 폭뢰(R)로 에어본시켜 킬각을 잡아보세요.", "yuumi": "유미의 Q 견제는 E 보호막으로 무력화하고, 폭뢰(R)로 강제 이니시를 걸어 킬각을 잡아보세요.", "velkoz": "벨코즈의 Q를 미리 예측해 닻줄 견인으로 끊고, 폭뢰로 고정 피해를 노리세요."],
            tips: ["노틸러스의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "nocturne",
            name: "녹턴",
            englishName: "Nocturne",
            initial: "녹",
            accentHex: 0x284F94,
            roles: [.jungle],
            tier: "4티어",
            baseScore: 48.99,
            tags: [.bruiser, .assassin, .pick],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 지배 (비열한 한 방 / 궁극의 사냥꾼)",
                coreItems: ["칠흑의 양날 도끼", "실험적 마공학판", "죽음의 무도"],
                boots: "판금 장화",
                spells: ["강타", "점멸"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["qiyana": 3.36, "rengar": 2.24, "ambessa": 2.03, "zed": 1.92, "evelynn": 1.60, "naafiri": 1.42, "wukong": -4.09, "belveth": -3.66, "shyvana": -3.02, "masteryi": -2.50, "maokai": -2.45, "hecarim": -2.29],
            synergies: [:],
            specificMatchupNotes: ["nidalee": "니달리의 Q는 벽 너머로 오니 어둠의 장막(W)으로 차단하세요. 6레벨 이후 궁(R)으로 니달리의 E를 끊고 아군의 CC기와 연계해 암살 각을 잡아보세요.", "elise": "엘리스의 3레벨 E 다이브는 어둠의 장막(W)으로 무력화하고, 인간 폼 고치(E)는 이동기 뺀 뒤 맞춰 적중률을 낮춰보세요. 6레벨 전에는 갱킹을 자제하고 궁으로 체력 회복을 끊어보세요."],
            tips: ["녹턴의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "nunu",
            name: "누누와 윌럼프",
            englishName: "Nunu",
            initial: "누",
            accentHex: 0x263394,
            roles: [.jungle],
            tier: "2티어",
            baseScore: 50.68,
            tags: [.frontline, .engage, .burst],
            build: CoreBuild(
                keystoneRune: "착취의 손아귀",
                runeTree: "결의 · 영감",
                coreItems: ["태양불꽃 방패", "가시 갑옷", "케이닉 루컨"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["evelynn": 2.86, "naafiri": 2.56, "ambessa": 2.15, "graves": 2.00, "shaco": 1.88, "gwen": 1.71, "diana": -2.73, "zaahen": -1.44, "masteryi": -1.35, "taliyah": -1.24, "pantheon": -1.19, "belveth": -1.12],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["누누와 윌럼프의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "nidalee",
            name: "니달리",
            englishName: "Nidalee",
            initial: "니",
            accentHex: 0x945F3F,
            roles: [.jungle],
            tier: "3티어",
            baseScore: 50.52,
            tags: [.assassin, .pick, .burst],
            build: CoreBuild(
                keystoneRune: "어둠의 수확",
                runeTree: "지배 · 마법 (깨달음 / 물 위를 걷는 자)",
                coreItems: ["리치베인", "그림자불꽃", "존야의 모래시계"],
                boots: "마법사의 신발",
                spells: ["점멸", "강타"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["kindred": 3.40, "viego": 3.26, "zed": 2.95, "qiyana": 2.70, "karthus": 2.35, "taliyah": 2.34, "zyra": -4.20, "sejuani": -3.70, "rammus": -2.89, "amumu": -2.12, "vi": -1.84, "kayn": -1.80],
            synergies: [:],
            specificMatchupNotes: ["lillia": "릴리아의 Q(W) 스택이 쌓이기 전 벽을 넘어 기습해 몬스터를 사냥하며 스택을 빼앗아보세요. 릴리아가 Q 점멸 후 R을 사용하면 존야로 무력화하고 창으로 안전하게 킬을 내어보세요."],
            tips: ["니달리의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "neeko",
            name: "니코",
            englishName: "Neeko",
            initial: "니",
            accentHex: 0x4F2794,
            roles: [.sup, .mid],
            tier: "4티어",
            baseScore: 48.71,
            tags: [.burst, .peel],
            build: CoreBuild(
                keystoneRune: "감전",
                runeTree: "지배 · 마법 (궁극의 사냥꾼 / 어둠의 수확)",
                coreItems: ["그림자불꽃", "마법공학 로켓 벨트", "존야의 모래시계"],
                boots: "마법사의 신발",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["elise": 2.14, "poppy": 2.02, "shaco": 1.76, "maokai": 1.73, "nautilus": 1.61, "velkoz": 1.10, "janna": -3.79, "alistar": -2.03, "yuumi": -2.02, "milio": -1.87, "taric": -1.79, "zilean": -1.63],
            synergies: [:],
            specificMatchupNotes: ["karma": "카르마의 Q로 보호막을 켜면 니코의 E로 속박을 걸고 1레벨 선푸쉬로 체력 우위를 점한 뒤 로밍으로 이득을 보세요."],
            tips: ["니코의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "nilah",
            name: "닐라",
            englishName: "Nilah",
            initial: "닐",
            accentHex: 0x94694E,
            roles: [.adc],
            tier: "1티어",
            baseScore: 51.97,
            tags: [.bruiser, .assassin, .pick],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 결의 (재생의 바람 / 소생)",
                coreItems: ["징수의 총", "불멸의 철갑궁", "무한의 대검"],
                boots: "판금 장화",
                spells: ["점멸", "정화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["samira": 3.40, "ezreal": 3.09, "twitch": 3.06, "kaisa": 2.68, "aphelios": 2.22, "missfortune": 1.72, "xayah": -3.33, "corki": -2.38, "smolder": -2.13, "lucian": -1.90, "jinx": -1.82, "yunara": -1.35],
            synergies: [:],
            specificMatchupNotes: ["samira": "사미라의 Q(평타 강화)는 원형 검무(W)로 투사체를 삭제하고 2타 판정을 활용해 받아치세요. 사미라가 궁극기(R)를 사용하기 전에 승리의 장막(W)으로 평타를 회피하고 2레벨·6레벨 타이밍에 올인을 걸어 킬을 따내세요.", "tristana": "트리스타나의 W는 선딜레이 동안 CC기를 맞아도 착지까지 이동하므로, W를 사용하기 직전 승리의 장막(W)을 켜 무적 상태로 착지하세요.", "twitch": "트위치의 Q 은신 시 승리의 장막(W)을 켜고, 한타에서 W로 무차별 난사를 피하세요."],
            tips: ["닐라의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "darius",
            name: "다리우스",
            englishName: "Darius",
            initial: "다",
            accentHex: 0x943026,
            roles: [.top],
            tier: "2티어",
            baseScore: 51.07,
            tags: [.bruiser, .frontline, .engage],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 마법 (빛의 망토 / 기민함)",
                coreItems: ["발걸음 분쇄기", "스테락의 도전", "망자의 갑옷"],
                boots: "판금 장화",
                spells: ["점멸", "유체화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["yasuo": 6.41, "yone": 3.76, "poppy": 3.26, "tryndamere": 3.19, "sion": 3.15, "garen": 3.11, "teemo": -2.62, "jayce": -2.56, "heimerdinger": -2.30, "drmundo": -2.22, "kennen": -2.10, "aurora": -2.06],
            synergies: [:],
            specificMatchupNotes: ["garen": "다리우스는 가렌이 Q로 치고 빠질 때 W 슬로우를 먼저 꽂아 포획(E)으로 추격하세요.", "shen": "쉔의 Q를 맞기 전에 W로 평타 캔슬 후 유체화로 접근해 Q 평타로 출혈 5스택을 쌓고, 궁 타이밍엔 바텀·정글 교전으로 개입하세요.", "gragas": "그라가스의 Q를 밟아 출혈 5스택을 확보한 후 유체화로 접근해 W 평타 캔슬과 Q 평타로 딜교를 강제하고, 존야를 무시하는 지속딜로 킬각을 잡아세요.", "poppy": "뽀삐의 Q는 돌진기이므로 W로 차단 후 Q를 맞히기 전에 접근하세요. 굳건한 태세(W)로 고정까지 걸 수 있으니 패시브 보호막을 확보하세요.", "pantheon": "판테온의 Q는 판정 범위가 넓으므로 2레벨 즈음 유체화를 활용해 거리를 좁히고 Q 평타 캔슬로 체력 회복과 출혈 5스택을 확보하세요.", "tahmkench": "다리우스의 W와 유체화로 거리를 좁히기 전에 Q를 맞히고, 5스택 출혈을 빠르게 확보한 뒤 유체화로 진입해 킬각을 잡아야 합니다.", "zaahen": "자헨의 Q 회복과 출혈을 다리우스의 Q 외곽으로 빠르게 확보하세요. 1~2코어에 유체화로 추격을 끊고 패시브 스택으로 맞딜 우위를 점하세요.", "gangplank": "갱플랭크의 Q 화약통을 맞딜로 받아칠 땐 W 평타 캔슬로 체력 회복과 출혈 5스택을 빠르게 확보하세요. 6레벨 포탄 세례(R) 시 유체화를 활용해 킬각을 잡아내세요.", "olaf": "올라프의 Q 역류는 체력이 낮을수록 위험하니 60% 이하일 때 W 보호막을 켜고 Q를 맞아주세요. 다리우스의 Q 외곽과 5스택 출혈을 확보한 후 유체화로 접근해 평Q평 콤보로 잡아내세요.", "chogath": "초가스의 패시브 회복 전 1레벨 W 평타 캔슬과 Q로 출혈 5스택을 쌓아 체력을 깎으세요. W 침묵으로 포식(R) 시전 타이밍을 빼앗고 유체화로 접근해 점멸-평타로 킬각을 잡으세요.", "drmundo": "문도의 Q는 유지력이 강하니 1~3레벨엔 무리한 맞딜을 피하고 Q로 파밍하세요. 다리우스의 Q 외곽 적중 시 출혈과 회복으로 체력을 유지하며, 문도의 R 시전 시 유체화로 접근해 평타+Q로 킬각을 잡아야 합니다.", "nasus": "나서스가 Q 스택을 쌓기 전에 W 평타 캔슬과 유체화를 활용해 적극적으로 압박하세요. Q 외곽을 맞춰 출혈 5스택을 쌓고 체력 회복을 억제하세요.", "urgot": "우르곳의 Q는 0.75초 선딜레이가 있으니 Q를 맞출 타이밍에 W 3타를 꽂아 출혈 스택을 빠르게 쌓으세요. 9레벨 W 무한 유지와 13레벨 패시브 쿨타임 최소 타이밍에 유체화로 접근해 평QW 평 콤보로 킬각을 잡아내세요."],
            tips: ["다리우스의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "diana",
            name: "다이애나",
            englishName: "Diana",
            initial: "다",
            accentHex: 0x945069,
            roles: [.jungle, .mid],
            tier: "4티어",
            baseScore: 49.41,
            tags: [.bruiser, .assassin, .pick],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 결의",
                coreItems: ["삼위일체", "갈라진 하늘", "스테락의 도전"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["akshan": 4.31, "annie": 3.30, "shaco": 2.94, "zed": 2.77, "nunu": 2.73, "zyra": 2.72, "viego": -3.56, "evelynn": -2.91, "yasuo": -2.86, "briar": -2.72, "warwick": -2.57, "volibear": -2.46],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["다이애나의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "draven",
            name: "드레이븐",
            englishName: "Draven",
            initial: "드",
            accentHex: 0x955A50,
            roles: [.adc],
            tier: "3티어",
            baseScore: 49.79,
            tags: [.hypercarry],
            build: CoreBuild(
                keystoneRune: "집중 공격",
                runeTree: "정밀 · 영감 (마법의 신발 / 삼중 물약)",
                coreItems: ["징수의 총", "피바라기", "무한의 대검"],
                boots: "광전사의 군화",
                spells: ["점멸", "정화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["ezreal": 2.74, "kalista": 2.45, "zeri": 2.18, "kaisa": 2.00, "yunara": 1.44, "lucian": 1.09, "swain": -5.14, "yasuo": -4.73, "veigar": -3.64, "kogmaw": -2.64, "hwei": -2.56, "ziggs": -1.17],
            synergies: [:],
            specificMatchupNotes: ["kaisa": "카이사의 Q 진화 타이밍(100공격력)에 맞춰 도끼 2개를 유지하며 평Q평 콤보로 체력을 반피 이하로 몰아붙이세요.", "vayne": "도끼 2개를 유지한 채 Q 직후 평E를 넣어 은신 상태에서 딜을 넣고, E로 베인의 W/R 타이밍을 끊어 카이팅 각을 잡아 지속딜로 압박하세요.", "sivir": "시비르의 Q로 라인을 밀기 시작하면 도끼 2개를 유지하며 카이팅 각을 잡아라. 시비르의 E로 CC기를 막기 전에 비켜서(E)로 공중에서 끊고 평Q평E 콤보로 강제 이니시를 걸어 킬각을 잡아보세요.", "aphelios": "아펠리오스의 Q(절단검)는 근접 거리에서만 최대 피해를 주므로, E(비켜서라)로 공중에서 끊고 평타로 거리를 좁혀 평타 딜을 넣으세요. 무한의 대검 타이밍에 맞춰 진입해 킬각을 잡아보세요.", "zeri": "제리의 W 레이저는 치명타가 적용되므로 도미닉으로 방어력을 낮춰 피해량을 줄이고, E 스파크 돌진은 비켜서(E)로 공중에서 끊어 생존력을 높이세요. 징수의 총으로 접근을 억제하고 카이팅으로 킬각을 잡아보세요.", "yunara": "유나라의 Q 강화 상태를 노리고 평타를 치며 도끼 2개를 유지한 상태에서 E를 피하면서 거리를 좁히세요. 상대의 W(E) 이동기를 E로 끊어내어 교전 기회를 잡으세요.", "smolder": "스몰더의 Q 25스택 이후에는 원거리 미니언 3마리를 미리 공격해 225스택을 빠르게 채우세요.", "kogmaw": "코그모의 W가 꺼졌을 때 도끼 2개를 유지한 상태로 Q를 맞히고 W 평타를 넣으세요.", "corki": "코르키의 개틀링 건 E을 켠 직후 즉시 비켜서 E로 끊고 평타-도끼 2개를 유지하세요. 개틀링 건 지속 중에는 방어력이 급감하므로 체력 관리에 주의하세요.", "twitch": "트위치의 Q 은신 시 도끼 2개를 유지하며 카이팅 방향을 계산하고, 비켜서(E)로 끊으세요."],
            tips: ["드레이븐의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "ryze",
            name: "라이즈",
            englishName: "Ryze",
            initial: "라",
            accentHex: 0x3A6DBC,
            roles: [.mid, .top],
            tier: "5티어",
            baseScore: 46.80,
            tags: [.burst],
            build: CoreBuild(
                keystoneRune: "신비로운 유성",
                runeTree: "마법 · 영감",
                coreItems: ["루덴의 메아리", "그림자불꽃", "라바돈의 죽음모자"],
                boots: "마법사의 신발",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["jax": 3.09, "malphite": 2.91, "fiora": 2.49, "sett": 2.29, "ambessa": 2.26, "kennen": 2.25, "malzahar": -3.17, "galio": -3.10, "yone": -2.81, "velkoz": -2.17, "irelia": -2.14, "syndra": -2.08],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["라이즈의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "rakan",
            name: "라칸",
            englishName: "Rakan",
            initial: "라",
            accentHex: 0x944D65,
            roles: [.sup],
            tier: "2티어",
            baseScore: 51.20,
            tags: [.peel],
            build: CoreBuild(
                keystoneRune: "수호자",
                runeTree: "결의 · 영감",
                coreItems: ["강철의 솔라리 펜던트", "기사의 맹세", "구원"],
                boots: "명석함의 아이오니아 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["pantheon": 3.84, "yuumi": 3.14, "nautilus": 3.10, "blitzcrank": 2.92, "tahmkench": 2.87, "elise": 2.49, "senna": -2.66, "velkoz": -2.63, "poppy": -2.29, "maokai": -1.96, "seraphine": -1.89, "hwei": -1.59],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["라칸의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "rammus",
            name: "람머스",
            englishName: "Rammus",
            initial: "람",
            accentHex: 0xA45A2B,
            roles: [.jungle],
            tier: "1티어",
            baseScore: 51.99,
            tags: [.frontline, .engage],
            build: CoreBuild(
                keystoneRune: "여진",
                runeTree: "결의 · 정밀 (승전보 / 전설: 민첩함)",
                coreItems: ["가시 갑옷", "태양불꽃 방패", "망자의 갑옷"],
                boots: "판금 장화",
                spells: ["강타", "점멸"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["nidalee": 2.89, "zed": 2.18, "kayn": 2.13, "elise": 1.97, "belveth": 1.65, "briar": 1.56, "wukong": -2.60, "lillia": -2.50, "hecarim": -2.20, "diana": -1.67, "fiddlesticks": -1.26, "zac": -1.22],
            synergies: [:],
            specificMatchupNotes: ["viego": "람머스의 W로 비에고의 Q 직후 패시브 2연타를 부딪히고 E로 여진+가시 갑옷 반사 피해를 쌓아 킬각을 잡아보세요.", "masteryi": "도발(E)로 마스터 이의 Q를 무력화한 뒤, 가시 갑옷 반사 피해로 체력을 깎고 킬각을 잡아보세요.", "belveth": "벨베스가 유충을 소환하거나 변신하면 내 Q-W-E로 여진 반사와 도발을 동시에 걸어 추격을 시도하세요.", "briar": "브라이어의 Q로 접근할 때 방어력 감소를 무시하고, E 해제 시 W-E로 여진 반사로 킬각을 잡아야 합니다."],
            tips: ["람머스의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "lux",
            name: "럭스",
            englishName: "Lux",
            initial: "럭",
            accentHex: 0xD2926F,
            roles: [.sup, .mid],
            tier: "4티어",
            baseScore: 49.09,
            tags: [.burst, .peel],
            build: CoreBuild(
                keystoneRune: "신비로운 유성",
                runeTree: "마법 · 영감",
                coreItems: ["루덴의 메아리", "그림자불꽃", "라바돈의 죽음모자"],
                boots: "마법사의 신발",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["yone": 3.54, "sylas": 2.74, "akshan": 2.69, "lissandra": 2.60, "ashe": 2.58, "azir": 2.55, "elise": -2.43, "nami": -2.18, "xerath": -2.11, "blitzcrank": -1.98, "soraka": -1.93, "pyke": -1.91],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["럭스의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "rumble",
            name: "럼블",
            englishName: "Rumble",
            initial: "럼",
            accentHex: 0xB86130,
            roles: [.top, .mid],
            tier: "5티어",
            baseScore: 47.43,
            tags: [.bruiser, .burst],
            build: CoreBuild(
                keystoneRune: "신비로운 유성",
                runeTree: "마법 · 결의 (뼈 방패 / 과잉성장)",
                coreItems: ["리안드리의 고통", "핏빛 저주", "존야의 모래시계"],
                boots: "마법사의 신발",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["jax": 2.38, "malphite": 2.14, "renekton": 2.10, "drmundo": 1.27, "nasus": 1.12, "gwen": 1.04, "yone": -3.82, "ambessa": -2.54, "gragas": -2.51, "akali": -2.22, "singed": -2.15, "ryze": -2.11],
            synergies: [:],
            specificMatchupNotes: ["malphite": "말파이트 패시브를 지속적으로 지우고 방어력 코어가 무의미해질 때까지 압박하세요."],
            tips: ["럼블의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "renata",
            name: "레나타 글라스크",
            englishName: "Renata",
            initial: "레",
            accentHex: 0x946348,
            roles: [.sup],
            tier: "3티어",
            baseScore: 50.07,
            tags: [.peel, .burst],
            build: CoreBuild(
                keystoneRune: "수호자",
                runeTree: "결의 · 영감",
                coreItems: ["강철의 솔라리 펜던트", "기사의 맹세", "구원"],
                boots: "명석함의 아이오니아 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["pantheon": 3.51, "nautilus": 3.30, "pyke": 2.37, "thresh": 2.24, "rell": 1.61, "shaco": 1.56, "velkoz": -3.04, "zilean": -2.60, "senna": -2.43, "zyra": -2.36, "seraphine": -2.09, "lulu": -1.95],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["레나타 글라스크의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "renekton",
            name: "레넥톤",
            englishName: "Renekton",
            initial: "레",
            accentHex: 0x945826,
            roles: [.top],
            tier: "3티어",
            baseScore: 49.76,
            tags: [.bruiser, .frontline, .engage],
            build: CoreBuild(
                keystoneRune: "집중 공격",
                runeTree: "정밀 · 결의 (뼈 방패 / 과잉성장)",
                coreItems: ["월식", "칠흑의 양날 도끼", "스테락의 도전"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["yasuo": 4.51, "riven": 3.76, "yone": 2.04, "irelia": 1.90, "ambessa": 1.87, "trundle": 1.55, "teemo": -4.49, "gangplank": -3.31, "kayle": -3.19, "mordekaiser": -2.82, "gnar": -2.76, "aurora": -2.67],
            synergies: [:],
            specificMatchupNotes: ["ambessa": "암베사 W 보호막을 분노 50 이상 무자비한 포식자(W)로 파괴하고 역딜교를 넣으세요.", "riven": "리븐의 분노 50 유지 시 Q 진입을 차단하고 강화 W로 보호막을 부수고 기절시키세요.", "yone": "요네가 Q3타를 모을 때 자르고 토막내기(E)로 파고들어 무자비한 포식자(W) 기절 후 Q-E로 빠지세요.", "yasuo": "야스오 E 진입 시 분노 W로 기절시키고 Q로 킬각을 내세요.", "mel": "멜의 W는 레넥톤의 E/Q를 반사하니 분노 50 이상일 때 E로 진입해 W 기절을 먼저 걸어야 합니다. Q로 패시브 스택을 쌓으며 꾸준히 포킹을 유지하세요."],
            tips: ["레넥톤의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "leona",
            name: "레오나",
            englishName: "Leona",
            initial: "레",
            accentHex: 0xA2592A,
            roles: [.sup],
            tier: "1티어",
            baseScore: 51.58,
            tags: [.frontline, .engage, .peel],
            build: CoreBuild(
                keystoneRune: "여진",
                runeTree: "결의 · 영감 (비스킷 배달 / 우주적 통찰력)",
                coreItems: ["강철의 솔라리 펜던트", "지크의 융합", "기사의 맹세"],
                boots: "신속의 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["elise": 5.32, "yuumi": 4.57, "ashe": 3.07, "blitzcrank": 2.73, "nautilus": 2.27, "zyra": 1.76, "morgana": -2.72, "taric": -2.37, "zilean": -1.78, "swain": -1.69, "galio": -1.18, "rakan": -0.91],
            synergies: [:],
            specificMatchupNotes: ["nami": "나미 Q는 E 슬로우나 R 에어본 후 연계하고, 레오나는 W 켜고 E로 부쉬 시야를 장악한 뒤 진입해 적중률을 낮춰주세요.", "blitzcrank": "블리츠 Q를 허공에 쏘면 레오나의 W로 방어력이 상승해 진입 타이밍을 잡기 좋고, 3레벨에 강제 진입해 W와 여진 상태에서 강철 주먹(E)으로 마무리하세요.", "yuumi": "레오나의 접근을 천공의 검(E)으로 받아치고 2~3레벨 일식(W)으로 보호막을 켠 뒤 여진과 함께 돌진해 킬각을 잡아야 합니다.", "zyra": "자이라의 Q나 E 직후 W를 발사해 슬로우를 맞히고, 오브젝트 앞에서는 패시브 씨앗을 미리 깔아두세요."],
            tips: ["레오나의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "reksai",
            name: "렉사이",
            englishName: "RekSai",
            initial: "렉",
            accentHex: 0x266D94,
            roles: [.jungle, .top],
            tier: "1티어",
            baseScore: 51.93,
            tags: [.bruiser, .frontline, .engage],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 영감 (마법의 신발 / 우주적 통찰력)",
                coreItems: ["칠흑의 양날 도끼", "거대한 히드라", "스테락의 도전"],
                boots: "판금 장화",
                spells: ["강타", "점멸"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["evelynn": 3.89, "jayce": 3.56, "masteryi": 2.52, "qiyana": 2.50, "naafiri": 2.23, "zac": 2.05, "taliyah": -1.99, "graves": -1.86, "udyr": -1.71, "skarner": -1.62, "kindred": -1.42, "chogath": -1.04],
            synergies: [:],
            specificMatchupNotes: ["shaco": "샤코의 깜짝 상자(W)는 땅굴(E)로 완전히 우회하고 땅굴 각도를 조절해 등 뒤에서 에어본을 꽂으세요.", "evelynn": "이블린의 6레벨 전에는 땅굴(E)로 안전하게 카정을 다니세요."],
            tips: ["렉사이의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "rell",
            name: "렐",
            englishName: "Rell",
            initial: "렐",
            accentHex: 0xB3764F,
            roles: [.sup],
            tier: "1티어",
            baseScore: 51.83,
            tags: [.frontline, .engage, .peel],
            build: CoreBuild(
                keystoneRune: "착취의 손아귀",
                runeTree: "결의 · 영감",
                coreItems: ["태양불꽃 방패", "가시 갑옷", "케이닉 루컨"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["nautilus": 4.36, "yuumi": 2.33, "shaco": 1.94, "ashe": 1.90, "pyke": 1.88, "braum": 1.68, "swain": -2.16, "renata": -1.61, "janna": -1.38, "zilean": -1.36, "amumu": -1.26, "alistar": -0.99],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["렐의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "rengar",
            name: "렝가",
            englishName: "Rengar",
            initial: "렝",
            accentHex: 0xB76B35,
            roles: [.jungle, .top],
            tier: "5티어",
            baseScore: 48.18,
            tags: [.assassin, .pick, .bruiser],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 영감 (마법의 신발 / 우주적 통찰력)",
                coreItems: ["불경한 히드라", "기회", "도미닉 경의 인사"],
                boots: "명석함의 아이오니아 장화",
                spells: ["점멸", "강타"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["qiyana": 4.97, "talon": 4.09, "khazix": 3.76, "lillia": 3.41, "zed": 3.31, "jayce": 3.23, "wukong": -4.47, "warwick": -4.25, "xinzhao": -3.86, "darius": -2.75, "masteryi": -2.73, "diana": -2.66],
            synergies: [:],
            specificMatchupNotes: ["evelynn": "이블린의 W가 채워질 때까지 풀캠프를 돌며 레벨을 올려주세요.", "ivern": "아이번의 보호의 씨앗(E)으로 둔화를 미리 부여하고, 렝가의 4스택 Q-평-E로 암살을 시도하세요."],
            tips: ["렝가의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "locke",
            name: "로크",
            englishName: "Locke",
            initial: "로",
            accentHex: 0x945950,
            roles: [.mid],
            tier: "4티어",
            baseScore: 48.99,
            tags: [.assassin, .pick, .burst],
            build: CoreBuild(
                keystoneRune: "감전",
                runeTree: "지배 · 정밀",
                coreItems: ["요우무의 유령검", "기회", "세릴다의 원한"],
                boots: "명석함의 아이오니아 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["smolder": 4.01, "syndra": 3.54, "malphite": 3.06, "pantheon": 2.63, "orianna": 2.19, "veigar": 2.18, "katarina": -3.23, "ekko": -3.12, "akali": -2.97, "qiyana": -2.89, "galio": -2.84, "leblanc": -2.71],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["로크의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "lucian",
            name: "루시안",
            englishName: "Lucian",
            initial: "루",
            accentHex: 0x945750,
            roles: [.adc],
            tier: "4티어",
            baseScore: 49.13,
            tags: [.hypercarry, .assassin, .pick],
            build: CoreBuild(
                keystoneRune: "집중 공격",
                runeTree: "정밀 · 영감 (마법의 신발 / 비스킷 배달)",
                coreItems: ["정수 약탈자", "나보리 명멸검", "무한의 대검"],
                boots: "명석함의 아이오니아 장화",
                spells: ["점멸", "방어막"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["ezreal": 2.80, "nilah": 1.90, "twitch": 1.71, "tristana": 1.55, "sivir": 1.28, "vayne": 0.99, "kogmaw": -2.73, "hwei": -2.50, "yasuo": -2.25, "veigar": -2.12, "varus": -2.06, "kalista": -1.74],
            synergies: [:],
            specificMatchupNotes: ["jhin": "진의 Q는 미니언 3마리 처치 후 4번째 튕김으로 폭발적인 데미지를 주니, 루시안은 E로 접근해 Q를 끊고 딜교를 유리하게 이끌어보세요.", "varus": "루시안의 E로 바루스의 W 역병 3회 중첩을 좁히고 패시브 2연타로 평Q평E 콤보를 넣어 폭딜을 쏟아내세요."],
            tips: ["루시안의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "lulu",
            name: "룰루",
            englishName: "Lulu",
            initial: "룰",
            accentHex: 0x945148,
            roles: [.sup],
            tier: "3티어",
            baseScore: 49.79,
            tags: [.peel, .burst],
            build: CoreBuild(
                keystoneRune: "콩콩이 소환",
                runeTree: "마법 · 결의 (뼈 방패 / 소생)",
                coreItems: ["불타는 향로", "월석 재생기", "미카엘의 축복"],
                boots: "명석함의 아이오니아 장화",
                spells: ["점멸", "탈진"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["shaco": 5.06, "ashe": 4.30, "renata": 1.95, "pantheon": 1.71, "shen": 1.62, "milio": 1.61, "amumu": -3.37, "maokai": -2.00, "senna": -1.69, "velkoz": -1.63, "blitzcrank": -1.55, "braum": -1.42],
            synergies: [:],
            specificMatchupNotes: ["rakan": "라칸 W 진입 시 변이(W)로 무력화하고 콩콩이(E)로 지속 피해를 입히며, 궁(R) 매혹은 탈진으로 해제해 한타에서 우위를 점하세요.", "pyke": "파이크의 W 은신 기동력을 룰루의 E 변이로 무력화하고 Q-콩콩이로 체력을 깎아 로밍을 방해하세요. 6레벨 후 Q-콩콩이로 R 시전 타이밍을 끊고 킬각을 잡아보세요.", "swain": "스웨인의 E를 콩콩이로 무력화하고 라일라이 완성 후 W로 장판을 끊으세요."],
            tips: ["룰루의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "leblanc",
            name: "르블랑",
            englishName: "Leblanc",
            initial: "르",
            accentHex: 0x945058,
            roles: [.mid],
            tier: "3티어",
            baseScore: 49.78,
            tags: [.assassin, .pick, .burst],
            build: CoreBuild(
                keystoneRune: "감전",
                runeTree: "지배 · 마법 (마나순환 팔찌 / 깨달음)",
                coreItems: ["루덴의 메아리", "그림자불꽃", "라바돈의 죽음모자"],
                boots: "마법사의 신발",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["syndra": 3.09, "orianna": 2.82, "azir": 2.82, "locke": 2.71, "yone": 2.65, "zoe": 1.71, "vex": -4.87, "malzahar": -4.76, "akshan": -2.65, "twistedfate": -2.32, "kassadin": -2.05, "naafiri": -2.04],
            synergies: [:],
            specificMatchupNotes: ["orianna": "오리아나 Q 구체를 뒤로 숨기면 W로 접근해 Q-평-점화로 감전을 터뜨리세요.", "azir": "아지르의 Q에 E로 속박을 걸어 무력화한 뒤 W-Q-R 콤보로 체력을 깎고, 슈퍼 토스를 시도하면 E-R로 끊고 점화로 마무리하세요."],
            tips: ["르블랑의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "leesin",
            name: "리 신",
            englishName: "LeeSin",
            initial: "리",
            accentHex: 0x992F3C,
            roles: [.jungle],
            tier: "5티어",
            baseScore: 48.56,
            tags: [.bruiser, .assassin, .pick],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 영감 (마법의 신발 / 우주적 통찰력)",
                coreItems: ["칠흑의 양날 도끼", "갈라진 하늘", "스테락의 도전"],
                boots: "판금 장화",
                spells: ["점멸", "강타"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["zed": 3.10, "qiyana": 2.74, "jax": 2.32, "ambessa": 1.17, "maokai": 0.87, "talon": 0.81, "zaahen": -2.78, "zyra": -2.63, "shyvana": -2.40, "volibear": -2.33, "naafiri": -2.31, "shaco": -2.08],
            synergies: [:],
            specificMatchupNotes: ["graves": "리 신의 E로 그레이브즈의 Q 벽을 넘고 좁은 정글에서 접근해 갱킹 각을 잡아보세요.", "nocturne": "녹턴의 Q로 CC기를 막기 전에 E로 접근해 슬로우를 걸고 W로 그의 Q를 무력화한 뒤 Q로 확정 킬을 내세요. 6레벨 이후에는 그의 궁이 빠졌을 때 W로 접근해 E 슬로우와 Q 콤보로 이니시를 걸어 이득을 챙기세요.", "kindred": "킨드레드의 Q 표식 4스택은 사거리가 길어지므로 갱킹 시 표식을 먼저 채우지 못하게 방해하세요. 리 신의 E 슬로우와 Q 연계로 킨드레드의 R 타이밍을 뺏어 역전을 노려보세요.", "kayn": "케인의 Q로 접근 시 W로 벽을 통과해 우회한 뒤 E로 슬로우를 먼저 맞추세요. 그림자 암살자 변신 후 R로 진입해 패시브와 Q를 연계하세요.", "shaco": "샤코의 깜짝 상자(W)는 리 신의 E 슬로우로 무력화하고 Q를 등 뒤에서 확정 적중시키세요.", "fiddlesticks": "피들스틱의 Q로 와드를 지운 뒤 W로 접근해 E 슬로우를 먼저 맞추세요.", "evelynn": "이블린의 W가 채워지기 전에 Q-E-R 콤보로 암살을 시도하세요.", "shyvana": "쉬바나의 Q로 접근할 때 W로 접근해 E 슬로우를 먼저 묻히고 Q를 확정 타격하세요."],
            tips: ["리 신의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "riven",
            name: "리븐",
            englishName: "Riven",
            initial: "리",
            accentHex: 0x94532C,
            roles: [.top],
            tier: "4티어",
            baseScore: 49.67,
            tags: [.bruiser, .assassin, .pick],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 마법 (빛의 망토 / 깨달음)",
                coreItems: ["월식", "갈라진 하늘", "죽음의 무도"],
                boots: "명석함의 아이오니아 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["sylas": 3.49, "yasuo": 3.24, "shen": 3.09, "sion": 2.95, "yone": 2.94, "ksante": 2.87, "renekton": -3.76, "chogath": -3.33, "garen": -2.78, "zaahen": -2.53, "urgot": -2.17, "malphite": -2.16],
            synergies: [:],
            specificMatchupNotes: ["gwen": "그웬의 W를 경계선 끝자락에서 유지하며 Q를 끊어 쓰면 무빙을 강요하고, 4스택 Q와 E로 체력을 깎아 궁으로 마무리하세요."],
            tips: ["리븐의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "lissandra",
            name: "리산드라",
            englishName: "Lissandra",
            initial: "리",
            accentHex: 0x2B5594,
            roles: [.mid],
            tier: "2티어",
            baseScore: 51.00,
            tags: [.burst],
            build: CoreBuild(
                keystoneRune: "감전",
                runeTree: "지배 · 마법 (마나순환 팔찌 / 깨달음)",
                coreItems: ["존야의 모래시계", "그림자불꽃", "악의"],
                boots: "마법사의 신발",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["akali": 4.25, "yone": 3.26, "yasuo": 3.13, "naafiri": 2.34, "talon": 2.28, "irelia": 2.14, "swain": -3.62, "lux": -2.60, "anivia": -2.40, "azir": -2.20, "syndra": -1.98, "viktor": -1.92],
            synergies: [:],
            specificMatchupNotes: ["leblanc": "르블랑 W 진입 시 복귀 지점에 W를 깔아 속박하세요.", "katarina": "카타리나의 Q가 날아오면 미니언을 맞춰 파편을 퍼뜨려 체력을 깎고, 그녀의 W가 빠졌을 때 E로 벽 너머에서 기습하세요. 한타에서는 그녀의 R이 빠지거나 CC기가 빠지는 타이밍을 노려 존야와 R로 패시브 초기화를 방해하세요.", "talon": "탈론의 2레벨 갈퀴손(W) 왕복 2타를 얼음 파편(Q)으로 미리 끊으세요. 상대가 암살자의 길(E)로 벽 넘어 진입하면 즉시 얼음갈퀴 길(E)로 진입해 W-셀프 궁극기(R)로 연계하세요."],
            tips: ["리산드라의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "lillia",
            name: "릴리아",
            englishName: "Lillia",
            initial: "릴",
            accentHex: 0xB26251,
            roles: [.jungle],
            tier: "1티어",
            baseScore: 51.79,
            tags: [.bruiser, .burst],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 영감 (마법의 신발 / 우주적 통찰력)",
                coreItems: ["리안드리의 고통", "균열 생성기", "존야의 모래시계"],
                boots: "명석함의 아이오니아 장화",
                spells: ["점멸", "강타"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["sejuani": 5.39, "zac": 3.44, "jax": 3.07, "skarner": 2.85, "shyvana": 2.62, "rammus": 2.50, "rengar": -3.41, "ambessa": -2.13, "kindred": -1.90, "fiddlesticks": -1.30, "briar": -1.27, "diana": -1.22],
            synergies: [:],
            specificMatchupNotes: ["sejuani": "세주아니의 Q를 점멸로 피한 후 즉시 W-Q-R-존야로 연계해 빙하 감옥(R) 스턴을 무효화하고 역관광을 내세요.", "maokai": "마오카이의 뒤틀린 전진(W)은 대상 지정 불가 판정이니 Q 점멸로 진입한 후 W를 활용해 그의 진입을 무력화하세요. 오브젝트 생성 40초 전에 묘목(E)을 주요 길목에 설치해 스틸 시도를 차단하고 한타에서 이니시를 걸어보세요.", "wukong": "릴리아의 Q로 오공의 분신 갱킹을 예상해 정글Camp에 맞춰 이동 속도를 유지하고, 한타 시 존야로 딜로스를 유도한 뒤 Q 점멸로 킬각을 잡아내세요.", "rammus": "람머스가 Q로 달려들면 점멸로 거리를 좁히고, W-E로 역관광을 내세요."],
            tips: ["릴리아의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "masteryi",
            name: "마스터 이",
            englishName: "MasterYi",
            initial: "마",
            accentHex: 0x9E762B,
            roles: [.jungle],
            tier: "3티어",
            baseScore: 49.69,
            tags: [.bruiser, .assassin, .pick],
            build: CoreBuild(
                keystoneRune: "치명적 속도",
                runeTree: "정밀 · 지배 (돌발 일격 / 보물 사냥꾼)",
                coreItems: ["몰락한 왕의 검", "구인수의 격노검", "죽음의 무도"],
                boots: "광전사의 군화",
                spells: ["점멸", "강타"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["zed": 4.56, "ambessa": 2.86, "rengar": 2.73, "nocturne": 2.50, "graves": 2.22, "diana": 2.21, "wukong": -4.96, "shaco": -4.39, "reksai": -2.52, "sejuani": -2.45, "evelynn": -2.43, "zac": -1.78],
            synergies: [:],
            specificMatchupNotes: ["lillia": "릴리아의 Q가 몬스터나 미니언에 맞을 때 이동 속도 스택을 유지하므로, 마스터 이는 Q로 접근하지 말고 R로 걸어가 평타를 치며 W로 폭딜을 넣고 상대 CC기를 피하세요. 릴리아의 R이 시전되면 존야를 사용해 이니시를 막고, 풀리면 R로 재진입해 킬각을 잡아보세요."],
            tips: ["마스터 이의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "maokai",
            name: "마오카이",
            englishName: "Maokai",
            initial: "마",
            accentHex: 0x5878A3,
            roles: [.sup, .jungle, .top],
            tier: "2티어",
            baseScore: 51.29,
            tags: [.frontline, .engage, .peel],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 마법 (마법의 신발 / 우주적 통찰력)",
                coreItems: ["리안드리의 고통", "강철의 솔라리 펜던트", "가시 갑옷"],
                boots: "신속의 장화",
                spells: ["강타", "점멸"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["pantheon": 4.19, "camille": 3.00, "qiyana": 2.96, "karma": 2.69, "pyke": 2.50, "nocturne": 2.45, "braum": -3.53, "zilean": -3.23, "illaoi": -2.39, "irelia": -2.37, "mordekaiser": -2.18, "poppy": -1.98],
            synergies: [:],
            specificMatchupNotes: ["khazix": "카직스의 Q 진화는 고립 시 폭딜이 강하니 묘목으로 부쉬를 채우고, W 진화 슬로우는 뒤틀린 전진으로 무효화해 진입을 차단하세요.", "elise": "엘리스의 3레벨 E 타이밍에 묘목(E)을 부쉬에 설치해 다이브를 봉쇄하세요. 인간 폼 고치(E)를 맞출 때 뒤틀린 전진(W)으로 CC기를 씹고 진입해 킬각을 잡아보세요."],
            tips: ["마오카이의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "malzahar",
            name: "말자하",
            englishName: "Malzahar",
            initial: "말",
            accentHex: 0x6B2797,
            roles: [.mid],
            tier: "3티어",
            baseScore: 49.93,
            tags: [.burst],
            build: CoreBuild(
                keystoneRune: "신비로운 유성",
                runeTree: "마법 · 영감",
                coreItems: ["루덴의 메아리", "그림자불꽃", "라바돈의 죽음모자"],
                boots: "마법사의 신발",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["vladimir": 5.75, "leblanc": 4.76, "zoe": 4.06, "ryze": 3.17, "akali": 2.58, "yasuo": 1.87, "xerath": -4.36, "kayle": -2.98, "ekko": -2.72, "swain": -2.72, "aurelionsol": -2.56, "talon": -2.53],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["말자하의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "malphite",
            name: "말파이트",
            englishName: "Malphite",
            initial: "말",
            accentHex: 0xA36758,
            roles: [.top, .mid, .sup],
            tier: "2티어",
            baseScore: 51.26,
            tags: [.frontline, .engage, .burst],
            build: CoreBuild(
                keystoneRune: "착취의 손아귀",
                runeTree: "결의 · 마법 (마나순환 팔찌 / 깨달음)",
                coreItems: ["얼어붙은 심장", "태양불꽃 방패", "가시 갑옷"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["vayne": 6.74, "tryndamere": 4.95, "irelia": 3.85, "jayce": 3.78, "yasuo": 3.76, "gnar": 3.71, "sylas": -5.23, "ahri": -4.92, "drmundo": -4.63, "chogath": -4.31, "shen": -4.02, "sion": -3.90],
            synergies: [:],
            specificMatchupNotes: ["fiora": "말파이트는 피오라의 궁극기(R)를 피오라 응수(W)가 빠졌거나 근접 각에서만 쓰세요.", "renekton": "말파이트는 레넥톤의 Q 견제를 패시브가 있을 때만 하세요.", "jax": "말파이트는 잭스의 E를 선마하거나 3레벨로 공속을 깎아 맞딜을 성립시키세요.", "jayce": "말파이트 패시브 방어막이 있을 때만 Q로 견제하고 방어력 아이템 이후 원콤 각을 노리세요.", "zed": "제드가 W 그림자를 던지면 말파이트가 E로 슬로우를 걸고 Q로 견제하며 궁극기(R)로 역이니시에이팅하세요.", "yone": "요네가 Q3타 돌진을 준비할 때 지면 강타(E)로 공속을 깎고, 궁극기(R) 에어본으로 진입을 끊으세요.", "yasuo": "말파이트의 E로 야스오의 바람 장막을 넘고 궁으로 에어본을 걸어 점화로 킬을 내세요.", "pantheon": "판테온의 패시브 5스택 강화 W는 3연타 판정이므로 초반 E 선마로 피해를 100% 막으세요. Q로 견제하며 마나순환 팔찌 스택을 빠르게 채우세요.", "teemo": "티모의 실명 다트(Q)는 패시브가 켜진 상태에서 맞춰야 하며, 버섯(R) 설치 1분 전 진입로에 미리 깔아 체력을 깎으세요. E 선마로 평타 딜을 봉쇄하고 패시브가 차 있을 때만 Q 견제를 넣으세요.", "tryndamere": "트린다미어의 1~2레벨 분노 게이지를 계산하세요. 패시브가 차 있을 때 Q를 맞춰 견제한 뒤 분노가 50 이상 쌓이면 E로 진입해 평Q로 딜을 넣으세요.", "quinn": "말파이트는 Q 유성을 패시브가 차 있는 상태에서 안전하게 견제하고, 퀸의 R 합류를 순간이동으로 차단하세요.", "qiyana": "키아나의 E-Q-W-Q 콤보를 받기 위해 패시브가 차 있는 상태에서 Q 유성을 즉시 발사하고, 상대가 물 원소 E를 사용하면 W로 속박을 걸어 딜로스를 유도하세요."],
            tips: ["말파이트의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "mel",
            name: "멜",
            englishName: "Mel",
            initial: "멜",
            accentHex: 0x945650,
            roles: [.mid, .sup],
            tier: "4티어",
            baseScore: 49.45,
            tags: [.burst, .peel],
            build: CoreBuild(
                keystoneRune: "신비로운 유성",
                runeTree: "마법 · 영감 (비스킷 배달 / 우주적 통찰력)",
                coreItems: ["어둠불꽃 횃불", "존야의 모래시계", "라바돈의 죽음모자"],
                boots: "헤르메스의 발걸음",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["irelia": 2.65, "ahri": 2.54, "smolder": 2.15, "akshan": 2.04, "zoe": 1.43, "vex": 1.05, "xerath": -4.48, "aurelionsol": -3.32, "yasuo": -3.13, "galio": -2.55, "diana": -1.95, "velkoz": -1.90],
            synergies: [:],
            specificMatchupNotes: ["ahri": "아리 매혹(E)이 날아올 때 W로 되받아 기절시키고 Q로 이동을 봉쇄하세요.", "syndra": "신드라 Q-E 스턴 각 시 멜 W로 되받아치고 존야로 생존하세요.", "lux": "럭스의 E를 W로 반사해 슬로우를 빼앗고 Q로 포킹해 체력을 깎으세요. 상대 R이 빠졌을 때 패시브로 마무리하거나 웨이브를 밀며 안전하게 딜교를 유지하세요."],
            tips: ["멜의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "mordekaiser",
            name: "모데카이저",
            englishName: "Mordekaiser",
            initial: "모",
            accentHex: 0x26946B,
            roles: [.top],
            tier: "3티어",
            baseScore: 50.29,
            tags: [.bruiser, .burst],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 결의 (뼈 방패 / 소생)",
                coreItems: ["라일라이의 수정홀", "균열 생성기", "존야의 모래시계"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["illaoi": 4.62, "chogath": 3.43, "renekton": 2.82, "malphite": 2.65, "maokai": 2.18, "gragas": 2.09, "vayne": -3.15, "fiora": -3.00, "ksante": -2.52, "heimerdinger": -2.22, "darius": -2.11, "singed": -1.88],
            synergies: [:],
            specificMatchupNotes: ["shen": "쉔의 Q를 예측해 라일라이로 슬로우를 걸고 Q로 접근해 패시브 추가 피해를 노리며, 궁 타이밍엔 존야로 버티고 역습 기회를 노려주세요.", "gragas": "그라가스의 Q를 미리 밟아 체력 회복과 출혈을 확보한 후, E로 돌진을 끊은 후 패시브 슬로우로 도주를 봉쇄하세요.", "illaoi": "일라오이의 촉수 2개가 겹치는 벽 근처에서 Q로 체력 우위를 점하고, 라일라이 완성 후 E-W로 마무리해 1:1을 압도하세요.", "urgot": "우르곳의 Q는 선딜레이가 짧아 모데카이저의 Q를 맞히기 어렵습니다. W 3타 후 평타를 섞어 딜레이를 줄이고 경멸(E) 돌진 중 Q를 맞히면 체력 우위를 점하세요."],
            tips: ["모데카이저의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "morgana",
            name: "모르가나",
            englishName: "Morgana",
            initial: "모",
            accentHex: 0x943B8C,
            roles: [.sup, .mid, .jungle],
            tier: "4티어",
            baseScore: 49.58,
            tags: [.peel, .burst],
            build: CoreBuild(
                keystoneRune: "신비로운 유성",
                runeTree: "마법 · 영감 (비스킷 배달 / 우주적 통찰력)",
                coreItems: ["자자크의 세계가시", "존야의 모래시계", "리안드리의 고통"],
                boots: "명석함의 아이오니아 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["hwei": 3.58, "leona": 2.72, "pantheon": 2.67, "swain": 2.19, "taric": 1.80, "zoe": 1.76, "yuumi": -3.30, "milio": -2.97, "velkoz": -2.08, "janna": -1.99, "xerath": -1.86, "karma": -1.62],
            synergies: [:],
            specificMatchupNotes: ["nautilus": "노틸러스 Q는 칠흑의 방패(E)로 무력화하고, 폭뢰(R)는 어둠의 속박(Q)으로 방해한 뒤 존야로 버티며 역관광하세요.", "leona": "레오나의 2·3레벨 타이밍에 칠흑의 방패(E)로 CC를 무력화하고, W 켜둔 상태에서 Q로 견제해 킬각을 잡아보세요.", "blitzcrank": "블리츠 Q는 칠흑의 방패(E)로 무력화하고, W 접근 시 어둠의 속박(Q)으로 묶으며 CC 면역을 유지해 킬각을 잡아보세요.", "nunu": "누누의 Q+W로 체력을 깎은 후 칠흑의 방패(E)로 CC 면역을 유지하세요."],
            tips: ["모르가나의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "drmundo",
            name: "문도 박사",
            englishName: "DrMundo",
            initial: "문",
            accentHex: 0x6B5094,
            roles: [.top],
            tier: "3티어",
            baseScore: 50.22,
            tags: [.frontline, .engage, .bruiser],
            build: CoreBuild(
                keystoneRune: "착취의 손아귀",
                runeTree: "결의 · 영감 (마법의 신발 / 쾌속 접근)",
                coreItems: ["워모그의 갑옷", "강철심장", "정령의 형상"],
                boots: "신속의 장화",
                spells: ["유체화", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["malphite": 4.63, "jayce": 3.74, "pantheon": 3.58, "jax": 3.47, "chogath": 3.41, "kennen": 3.27, "gwen": -6.14, "aatrox": -4.78, "nasus": -3.63, "illaoi": -3.60, "tryndamere": -3.28, "yorick": -3.23],
            synergies: [:],
            specificMatchupNotes: ["malphite": "말파이트 궁극기(R) 에어본을 패시브로 무효화당하니 오염된 톱니(Q)로 깎아내세요.", "teemo": "티모의 실명 다트(Q)는 문도 박사가 Q 사용 직후나 체력 50% 이하일 때 맞춰 쓰세요. 티모가 버섯(R)을 설치한 지역은 문도가 W로 제거한 후 순간이동을 활용해 한타로 넘어가세요."],
            tips: ["문도 박사의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "missfortune",
            name: "미스 포츈",
            englishName: "MissFortune",
            initial: "미",
            accentHex: 0xA8582C,
            roles: [.adc],
            tier: "2티어",
            baseScore: 50.79,
            tags: [.hypercarry, .burst],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 마법 (절대 집중 / 폭풍의 결집)",
                coreItems: ["피바라기", "정수 약탈자", "무한의 대검"],
                boots: "광전사의 군화",
                spells: ["점멸", "방어막"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["aphelios": 2.56, "kalista": 2.48, "vayne": 2.34, "ezreal": 2.21, "varus": 1.35, "lucian": 1.34, "swain": -3.32, "yasuo": -2.65, "zeri": -2.58, "ziggs": -2.24, "hwei": -2.24, "nilah": -1.72],
            synergies: [:],
            specificMatchupNotes: ["jhin": "진의 Q는 미니언 3마리 처치 후 4번째 튕김으로 딜교가 가능하니, W로 속박을 걸어 미니언 뒤에 숨은 적을 노려 Q를 튕기세요."],
            tips: ["미스 포츈의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "milio",
            name: "밀리오",
            englishName: "Milio",
            initial: "밀",
            accentHex: 0xB46D42,
            roles: [.sup],
            tier: "3티어",
            baseScore: 50.39,
            tags: [.peel, .burst],
            build: CoreBuild(
                keystoneRune: "콩콩이 소환",
                runeTree: "마법 · 결의 (소생 / 뼈 방패)",
                coreItems: ["꿈 생성기", "월석 재생기", "슈렐리아의 군가"],
                boots: "신속의 장화",
                spells: ["점멸", "탈진"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["pantheon": 3.20, "swain": 3.03, "morgana": 2.97, "seraphine": 2.10, "shaco": 2.05, "neeko": 1.87, "blitzcrank": -2.78, "tahmkench": -2.13, "thresh": -1.97, "lulu": -1.61, "rakan": -1.13, "senna": -1.12],
            synergies: [:],
            specificMatchupNotes: ["thresh": "쓰레쉬 E 돌진 시 밀리오 Q로 끊고 W로 원딜 사거리를 늘리세요.", "leona": "레오나의 E는 부쉬 시야를 장악한 뒤 맞아주고, W로 레오나의 진입을 무력화해 킬각을 잡아보세요."],
            tips: ["밀리오의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "bard",
            name: "바드",
            englishName: "Bard",
            initial: "바",
            accentHex: 0xCB8C35,
            roles: [.sup],
            tier: "4티어",
            baseScore: 49.60,
            tags: [.peel, .burst],
            build: CoreBuild(
                keystoneRune: "수호자",
                runeTree: "결의 · 영감",
                coreItems: ["강철의 솔라리 펜던트", "기사의 맹세", "구원"],
                boots: "명석함의 아이오니아 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["ashe": 3.13, "xerath": 2.39, "brand": 2.28, "lux": 1.68, "shaco": 1.16, "alistar": 1.09, "swain": -1.70, "blitzcrank": -1.46, "elise": -1.33, "thresh": -1.29, "galio": -1.17, "sona": -1.09],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["바드의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "varus",
            name: "바루스",
            englishName: "Varus",
            initial: "바",
            accentHex: 0x942634,
            roles: [.adc],
            tier: "4티어",
            baseScore: 49.63,
            tags: [.hypercarry, .burst],
            build: CoreBuild(
                keystoneRune: "치명적 속도",
                runeTree: "정밀 · 영감 (비스킷 배달 / 우주적 통찰력)",
                coreItems: ["몰락한 왕의 검", "구인수의 격노검", "경계"],
                boots: "광전사의 군화",
                spells: ["점멸", "방어막"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["ezreal": 2.07, "lucian": 2.06, "yunara": 1.93, "kalista": 1.85, "smolder": 1.82, "kogmaw": 1.77, "yasuo": -3.91, "tristana": -2.39, "samira": -1.73, "zeri": -1.63, "missfortune": -1.35, "ziggs": -1.31],
            synergies: [:],
            specificMatchupNotes: ["vayne": "베인의 Q 구르기 후 1초 은신 시간을 이용해 바루스의 W 역병 중첩을 쌓은 뒤 E로 벽꿍을 유도해 폭딜을 넣으세요. 3스택 시 즉시 E로 킬각을 잡아야 합니다."],
            tips: ["바루스의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "vi",
            name: "바이",
            englishName: "Vi",
            initial: "바",
            accentHex: 0x94385A,
            roles: [.jungle],
            tier: "4티어",
            baseScore: 49.21,
            tags: [.bruiser, .assassin, .pick],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 영감 (마법의 신발 / 우주적 통찰력)",
                coreItems: ["칠흑의 양날 도끼", "스테락의 도전", "갈라진 하늘"],
                boots: "판금 장화",
                spells: ["점멸", "강타"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["fiddlesticks": 2.16, "nidalee": 1.84, "rengar": 1.71, "skarner": 1.31, "trundle": 1.09, "udyr": 1.00, "wukong": -3.68, "volibear": -2.54, "briar": -2.19, "elise": -2.14, "viego": -2.09, "zaahen": -1.83],
            synergies: [:],
            specificMatchupNotes: ["leesin": "리신의 Q를 맞기 전에 W로 접근해 E 슬로우를 묻히고 Q-평-E로 패시브 보호막을 벗겨내세요.", "ekko": "에코의 W는 시야 밖에서 미리 깔아 광역 기절과 보호막을 챙기세요. Q-평-E 캔슬로 패시브를 무력화한 뒤 점멸-Q-R로 빠르게 접근하세요."],
            tips: ["바이의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "veigar",
            name: "베이가",
            englishName: "Veigar",
            initial: "베",
            accentHex: 0x332694,
            roles: [.mid, .adc],
            tier: "3티어",
            baseScore: 50.28,
            tags: [.burst],
            build: CoreBuild(
                keystoneRune: "신비로운 유성",
                runeTree: "마법 · 영감",
                coreItems: ["루덴의 메아리", "그림자불꽃", "라바돈의 죽음모자"],
                boots: "마법사의 신발",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["akali": 4.55, "zeri": 3.91, "tristana": 3.70, "draven": 3.64, "galio": 3.29, "samira": 2.93, "xerath": -4.49, "akshan": -2.95, "vladimir": -2.61, "katarina": -2.48, "hwei": -2.45, "locke": -2.18],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["베이가의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "vayne",
            name: "베인",
            englishName: "Vayne",
            initial: "베",
            accentHex: 0x942A6B,
            roles: [.adc, .top],
            tier: "4티어",
            baseScore: 49.34,
            tags: [.hypercarry, .assassin, .pick],
            build: CoreBuild(
                keystoneRune: "치명적 속도",
                runeTree: "정밀 · 결의 (뼈 방패 / 과잉성장)",
                coreItems: ["몰락한 왕의 검", "경계", "구인수의 격노검"],
                boots: "광전사의 군화",
                spells: ["점멸", "유체화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["ezreal": 3.52, "sett": 3.34, "mordekaiser": 3.15, "volibear": 2.03, "garen": 1.97, "darius": 1.93, "teemo": -7.33, "malphite": -6.74, "gangplank": -4.28, "aphelios": -3.22, "kennen": -3.22, "jayce": -3.04],
            synergies: [:],
            specificMatchupNotes: ["sivir": "시비르의 Q로 라인이 밀려 들어오면 구르기(Q)로 은신 후 W 타이밍을 노려라. 시비르의 궁(R)이 날아오면 구르기(Q)로 타게팅을 분산시킨 후 선고(E)로 밀어내어 딜교를 유리하게 이끌어보세요."],
            tips: ["베인의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "vex",
            name: "벡스",
            englishName: "Vex",
            initial: "벡",
            accentHex: 0x277196,
            roles: [.mid],
            tier: "1티어",
            baseScore: 51.92,
            tags: [.burst],
            build: CoreBuild(
                keystoneRune: "감전",
                runeTree: "지배 · 마법 (마나순환 팔찌 / 깨달음)",
                coreItems: ["루덴의 메아리", "존야의 모래시계", "모렐로노미콘"],
                boots: "판금 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["leblanc": 4.87, "yone": 4.42, "sylas": 4.00, "akali": 3.67, "yasuo": 2.90, "akshan": 1.99, "swain": -3.47, "anivia": -2.84, "hwei": -2.72, "vladimir": -2.51, "lux": -2.49, "xerath": -2.13],
            synergies: [:],
            specificMatchupNotes: ["yasuo": "야스오 E 진입 시 공포(W)로 역이니시를 걸고 Q로 피를 깎으세요.", "leblanc": "르블랑의 W 돌진을 존야로 버티고 Q 표식이 터지기 전에 점멸로 피한 뒤 R-W-Q-E 역콤보로 킬을 내세요.", "qiyana": "키아나의 공포 스택을 내 W로 채운 후 존야로 버티고, R2타-W-Q-E로 역관광하세요."],
            tips: ["벡스의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "belveth",
            name: "벨베스",
            englishName: "Belveth",
            initial: "벨",
            accentHex: 0x5B67A8,
            roles: [.jungle],
            tier: "1티어",
            baseScore: 51.43,
            tags: [.bruiser],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 결의",
                coreItems: ["삼위일체", "갈라진 하늘", "스테락의 도전"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["nocturne": 3.66, "zed": 3.29, "qiyana": 2.14, "khazix": 2.08, "karthus": 1.89, "kayn": 1.88, "kindred": -2.80, "jax": -2.08, "zac": -1.94, "reksai": -1.84, "rammus": -1.65, "wukong": -1.62],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["벨베스의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "velkoz",
            name: "벨코즈",
            englishName: "Velkoz",
            initial: "벨",
            accentHex: 0xBA46B0,
            roles: [.sup, .mid],
            tier: "2티어",
            baseScore: 50.78,
            tags: [.burst, .peel],
            build: CoreBuild(
                keystoneRune: "신비로운 유성",
                runeTree: "마법 · 영감 (비스킷 배달 / 우주적 통찰력)",
                coreItems: ["루덴의 메아리", "지평선의 초점", "그림자불꽃"],
                boots: "신속의 장화",
                spells: ["점멸", "방어막"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["irelia": 3.73, "corki": 3.14, "renata": 3.04, "syndra": 3.04, "ashe": 2.94, "shaco": 2.88, "zoe": -4.33, "fizz": -3.19, "ekko": -2.91, "katarina": -2.80, "akshan": -2.68, "blitzcrank": -2.20],
            synergies: [:],
            specificMatchupNotes: ["braum": "벨코즈의 Q 2차 투사체는 방패를 무시하니 대각선으로 피해를 흘려보내세요. 브라움의 궁(R)이 오면 패시브 3스택으로 고정 피해를 먹여 탱커도 삭제하세요.", "taric": "타릭의 보호막을 벗기려면 플라즈마 분열(Q)을 대각선으로 쏘세요. 보호막이 벗겨지면 즉시 황홀한 강타(E)로 기절을 연계해 킬각을 잡으세요."],
            tips: ["벨코즈의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "volibear",
            name: "볼리베어",
            englishName: "Volibear",
            initial: "볼",
            accentHex: 0x425E94,
            roles: [.top, .jungle],
            tier: "4티어",
            baseScore: 48.86,
            tags: [.bruiser, .frontline, .engage],
            build: CoreBuild(
                keystoneRune: "착취의 손아귀",
                runeTree: "결의 · 정밀 (침착 / 최후의 저항)",
                coreItems: ["영겁의 지팡이", "나보리 명멸검", "가시 갑옷"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["yasuo": 3.28, "yorick": 3.10, "vi": 2.54, "diana": 2.46, "leesin": 2.33, "xinzhao": 2.31, "jax": -5.35, "kennen": -4.06, "wukong": -3.51, "kled": -3.14, "gnar": -2.91, "kayle": -2.88],
            synergies: [:],
            specificMatchupNotes: ["riven": "리븐이 Q-W로 치고 빠질 때 볼리베어가 천둥 강타(Q)로 쫓아가 보호막과 딜을 동시에 챙기세요.", "irelia": "이렐리아가 미니언을 타고 들어오면 볼리베어가 E를 깔고 Q와 W로 압도하세요."],
            tips: ["볼리베어의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "braum",
            name: "브라움",
            englishName: "Braum",
            initial: "브",
            accentHex: 0x34B1C9,
            roles: [.sup],
            tier: "1티어",
            baseScore: 51.65,
            tags: [.frontline, .engage, .peel],
            build: CoreBuild(
                keystoneRune: "수호자",
                runeTree: "결의 · 영감 (비스킷 배달 / 우주적 통찰력)",
                coreItems: ["강철의 솔라리 펜던트", "기사의 맹세", "지크의 융합"],
                boots: "판금 장화",
                spells: ["점멸", "탈진"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["maokai": 3.53, "ashe": 3.30, "blitzcrank": 2.97, "shaco": 2.78, "tahmkench": 2.71, "nautilus": 2.54, "zilean": -2.78, "rakan": -2.40, "rell": -1.68, "morgana": -1.66, "sona": -1.60, "zyra": -1.33],
            synergies: [:],
            specificMatchupNotes: ["nautilus": "노틸러스 Q는 브라움 W로 무력화하고, 폭뢰(R)는 불굴(E)로 에어본을 차단한 뒤 탈진으로 체력 회복을 막고 아군 CC로 킬각을 잡아주세요.", "rakan": "라칸의 W 진입 시 E(불굴)로 첫 피해를 무효화하고, 점멸-탈진으로 강제 이니시를 걸어보세요. 한타에서는 Q로 라칸의 점멸을 빼고 아군을 보호하는 데 집중하세요."],
            tips: ["브라움의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "briar",
            name: "브라이어",
            englishName: "Briar",
            initial: "브",
            accentHex: 0x94375D,
            roles: [.jungle],
            tier: "1티어",
            baseScore: 51.70,
            tags: [.bruiser, .assassin, .pick],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 결의",
                coreItems: ["삼위일체", "갈라진 하늘", "스테락의 도전"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["qiyana": 2.97, "diana": 2.72, "gwen": 2.56, "vi": 2.19, "zed": 2.14, "rengar": 1.97, "zaahen": -2.96, "zyra": -2.16, "masteryi": -2.08, "karthus": -1.98, "rammus": -1.56, "wukong": -1.53],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["브라이어의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "brand",
            name: "브랜드",
            englishName: "Brand",
            initial: "브",
            accentHex: 0x9E5D39,
            roles: [.sup, .jungle, .mid],
            tier: "4티어",
            baseScore: 49.21,
            tags: [.burst, .peel],
            build: CoreBuild(
                keystoneRune: "신비로운 유성",
                runeTree: "마법 · 영감",
                coreItems: ["루덴의 메아리", "그림자불꽃", "라바돈의 죽음모자"],
                boots: "마법사의 신발",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["yone": 2.59, "viktor": 2.21, "pantheon": 2.06, "morgana": 1.46, "thresh": 1.20, "galio": 1.18, "xerath": -3.15, "yuumi": -2.89, "zilean": -2.34, "zyra": -2.32, "bard": -2.28, "karma": -2.10],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["브랜드의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "vladimir",
            name: "블라디미르",
            englishName: "Vladimir",
            initial: "블",
            accentHex: 0x94382E,
            roles: [.mid, .top],
            tier: "1티어",
            baseScore: 51.48,
            tags: [.burst, .bruiser],
            build: CoreBuild(
                keystoneRune: "신비로운 유성",
                runeTree: "마법 · 영감",
                coreItems: ["루덴의 메아리", "그림자불꽃", "라바돈의 죽음모자"],
                boots: "마법사의 신발",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["katarina": 4.03, "yasuo": 3.94, "yone": 3.55, "veigar": 2.61, "vex": 2.51, "olaf": 2.35, "malzahar": -5.75, "nasus": -5.65, "yorick": -2.82, "annie": -2.52, "galio": -2.50, "camille": -2.50],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["블라디미르의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "blitzcrank",
            name: "블리츠크랭크",
            englishName: "Blitzcrank",
            initial: "블",
            accentHex: 0xB06937,
            roles: [.sup],
            tier: "2티어",
            baseScore: 51.15,
            tags: [.frontline, .engage, .peel],
            build: CoreBuild(
                keystoneRune: "여진",
                runeTree: "결의 · 영감 (뼈 방패 / 과잉성장)",
                coreItems: ["강철의 솔라리 펜던트", "개척자", "지크의 융합"],
                boots: "신속의 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["milio": 2.78, "pantheon": 2.77, "karma": 2.73, "ashe": 2.51, "velkoz": 2.20, "xerath": 2.00, "braum": -2.97, "rakan": -2.92, "leona": -2.73, "alistar": -1.77, "taric": -1.70, "rell": -1.39],
            synergies: [:],
            specificMatchupNotes: ["lulu": "룰루의 E-평-Q 콤보는 로켓(Q)으로 끊거나 변이(W)로 무력화하고, 블리츠의 W 접근 시 Q로 킬각을 잡아보세요.", "nami": "나미의 해일(R)이나 E가 시전되는 타이밍에 로켓(Q)을 던지면 확정 적중하고, 슬로우 후 강철 주먹(E)으로 CC를 걸며 Q로 끌어당기세요.", "karma": "카르마의 Q-W-E 콤보가 나오기 전에 블리츠크랭크의 Q로 강제 이탈을 유도하고, 6레벨 후 W 폭주로 접근해 E-E-Q 콤보로 킬각을 잡아보세요.", "milio": "밀리오의 Q를 블리츠크랭크의 Q로 받아치듯 W를 깔아줄 때 접근해 E로 강제 이니시를 걸어보세요.", "janna": "잔나의 Q를 블리츠크랭크의 Q로 먼저 맞춰 끊고, E 보호막을 걸어준 뒤 W 폭주로 접근해 Q를 꽂아 킬각을 잡아보세요.", "bard": "바드의 Q는 블리츠크랭크가 접근할 때 맞춰지니, E로 접근해 W 폭주로 강철 주먹을 먼저 맞히고 도망가세요.", "seraphine": "세라핀의 W(소리 장막) 시전 중엔 Q(로켓 손)를 아끼세요. 앙코르(R)가 아군 앞라인 뒤에서 시전될 땐 로밍으로 뒷라인을 노리세요. 보호막과 힐이 빠진 틈을 타 강철 주먹(E)으로 맞히고 도망가는 상대에게 Q를 확정으로 맞추세요.", "senna": "세나의 Q-평타 2타 콤보를 맞기 전에 로켓 손(Q)으로 끌어당기고, W로 접근해 강철 주먹(E)을 맞히고 도망가는 상대에게 Q를 다시 맞추세요.", "yuumi": "블리츠크랭크가 접근하기 전에 로켓 손(Q)을 설치해 견제하세요. 보호막이 켜졌을 때는 강철 주먹(E)으로 벗기고 Q로 끌어당기면 킬각이 좋아집니다.", "soraka": "소라카의 별부름(Q)을 맞히고 은하의 마력(W)을 사용하면 체력 소모가 줄어드니 블리츠크랭크는 로켓 손(Q)으로 끊으세요.", "zilean": "질리언의 E 둔화를 먼저 맞히고 Q-W-Q 콤보로 블리츠크랭크의 로켓 손(Q)을 피하세요.", "brand": "블리츠크랭크의 로켓 손 Q을 맞기 전에 브랜드 Q로 끌어당기고, E-강철 주먹 E 콤보로 패시브를 묻히고 강제 이니시를 걸 수 있습니다.", "sona": "소나의 Q 견제와 W 보호막을 의식해 로켓 손(Q)을 미리 쏘고, 강화 평타와 E로 마무리하세요."],
            tips: ["블리츠크랭크의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "viego",
            name: "비에고",
            englishName: "Viego",
            initial: "비",
            accentHex: 0x5989A5,
            roles: [.jungle],
            tier: "3티어",
            baseScore: 50.07,
            tags: [.bruiser, .assassin, .pick],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 영감 (마법의 신발 / 우주적 통찰력)",
                coreItems: ["삼위일체", "갈라진 하늘", "스테락의 도전"],
                boots: "판금 장화",
                spells: ["점멸", "강타"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["diana": 3.56, "sylas": 2.89, "xinzhao": 2.79, "jarvaniv": 2.50, "zed": 2.44, "pantheon": 2.34, "nidalee": -3.26, "sejuani": -2.48, "amumu": -2.25, "karthus": -2.09, "zaahen": -1.85, "gragas": -1.84],
            synergies: [:],
            specificMatchupNotes: ["jarvaniv": "자르반의 E-Q 깃창 콤보를 맞기 전에 W로 접근해 패시브를 터트리고, 깃창 플을 맞아도 흡혈로 버티며 R로 마무리하세요.", "udyr": "비에고는 우디르의 W로 CC기를 무력화하고 패시브 평타로 정복자 스택을 maximization하세요."],
            tips: ["비에고의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "viktor",
            name: "빅토르",
            englishName: "Viktor",
            initial: "빅",
            accentHex: 0x506E94,
            roles: [.mid],
            tier: "4티어",
            baseScore: 49.39,
            tags: [.burst],
            build: CoreBuild(
                keystoneRune: "봉인 풀린 주문서",
                runeTree: "마법 · 결의 (뼈 방패 / 보호막 강타)",
                coreItems: ["공허의 지팡이", "리안드리의 고통", "라바돈의 죽음모자"],
                boots: "마법사의 신발",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["malphite": 3.24, "yasuo": 2.87, "cassiopeia": 2.04, "tristana": 1.93, "lissandra": 1.92, "ryze": 1.84, "xerath": -3.94, "akali": -3.18, "fizz": -2.84, "ekko": -2.78, "talon": -2.69, "lux": -2.36],
            synergies: [:],
            specificMatchupNotes: ["galio": "빅토르의 Q로 갈리오의 W 도발 범위를 피하고 R 착지 순간 E 장판으로 킬각을 만드세요.", "taliyah": "탈리야의 땅이 생성되기 전에 E로 미리 끊고 대지의 파동으로 빅토르의 Q 보호막과 궁극기 연계를 예측하세요.", "vex": "벡스의 공포 게이지가 3스택 이상 쌓였을 때 W를 맞히고 진입하면 공포와 보호막으로 역관광합니다. 공포 스택을 채운 상태로 R2타-W-Q-E 콤보로 폭딜을 넣은 후 존야로 버티며 킬각을 잡아야 합니다."],
            tips: ["빅토르의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "poppy",
            name: "뽀삐",
            englishName: "Poppy",
            initial: "뽀",
            accentHex: 0x943441,
            roles: [.jungle, .sup, .top],
            tier: "2티어",
            baseScore: 50.68,
            tags: [.frontline, .engage, .bruiser],
            build: CoreBuild(
                keystoneRune: "착취의 손아귀",
                runeTree: "결의 · 영감 (비스킷 배달 / 시간 왜곡 물약)",
                coreItems: ["종말의 겨울", "얼어붙은 건틀릿", "가시 갑옷"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["pantheon": 4.42, "irelia": 4.01, "yuumi": 3.16, "sylas": 2.60, "fiora": 2.49, "tryndamere": 2.41, "soraka": -3.29, "darius": -3.26, "sona": -2.97, "kennen": -2.61, "kayle": -2.55, "senna": -2.10],
            synergies: [:],
            specificMatchupNotes: ["camille": "뽀삐는 카밀의 E1타을 W로 차단하고, E2타-Q2타로 일방적인 킬각을 잡으세요.", "ambessa": "암베사의 패시브 돌진을 굳건한 태세(W)로 차단하고 Q와 E로 고정시키세요.", "riven": "리븐의 모든 진입을 굳건한 태세(W)로 끊고 벽꿍으로 라인을 압도하세요.", "irelia": "이렐리아의 Q 4스택 전에 W로 돌진을 차단하고, 몰락한 왕의 검 타이밍엔 R로 진입을 막아 킬각을 잡아내세요.", "naafiri": "굳건한 태세(W)로 돌진을 차단한 뒤, 무리 개체를 분리시켜 딜로스를 유도하세요.", "hecarim": "헤카림의 Q 회오리 베기 3스택이 쌓이기 전에 굳건한 태세(W)로 돌진을 차단하세요.", "rengar": "렝가의 야성 4스택 전에는 W로 돌진을 차단하고 패시브로 딜교를 하세요.", "zac": "자크의 Q 1타를 W로 막은 뒤 패시브로 체력 손실을 최소화하세요."],
            tips: ["뽀삐의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "samira",
            name: "사미라",
            englishName: "Samira",
            initial: "사",
            accentHex: 0xA46159,
            roles: [.adc],
            tier: "3티어",
            baseScore: 49.93,
            tags: [.hypercarry, .assassin, .pick],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 지배 (돌발 일격 / 보물 사냥꾼)",
                coreItems: ["징수의 총", "무한의 대검", "피바라기"],
                boots: "판금 장화",
                spells: ["점멸", "정화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["ezreal": 3.78, "kaisa": 1.91, "aphelios": 1.89, "varus": 1.73, "lucian": 1.67, "twitch": 1.66, "jinx": -3.54, "nilah": -3.40, "veigar": -2.93, "xayah": -2.41, "corki": -1.82, "tristana": -1.70],
            synergies: [:],
            specificMatchupNotes: ["jhin": "진의 Q는 미니언 3마리를 맞히고 4번째 튕김을 상대에게 맞추는 타이밍에 E로 접근해 원형 검무(W)로 투사체를 삭제하고 딜을 넣으세요.", "varus": "바루스의 Q가 날아오면 즉시 E로 회피한 뒤 평타 3회로 W 중첩을 쌓고 R로 킬각을 잡아보세요. 정화를 키면 역관광을 당하지 않습니다.", "missfortune": "미스 포츈의 Q는 미니언 뒤에 숨은 적에게 튕기면 치명타가 터지므로, 라인전에서 미니언 뒤에 숨지 말고 딜교를 하세요. E로 접근해 W 2타 콤보로 반격하고, 미니언을 정리하며 체력을 유지하세요."],
            tips: ["사미라의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "sion",
            name: "사이온",
            englishName: "Sion",
            initial: "사",
            accentHex: 0x943326,
            roles: [.top],
            tier: "2티어",
            baseScore: 50.67,
            tags: [.frontline, .engage, .bruiser],
            build: CoreBuild(
                keystoneRune: "착취의 손아귀",
                runeTree: "결의 · 영감 (비스킷 배달 / 쾌속 접근)",
                coreItems: ["강철심장", "끝없는 절망", "가시 갑옷"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["teemo": 4.33, "akali": 4.05, "malphite": 3.90, "vladimir": 2.49, "sylas": 2.39, "jayce": 2.24, "yone": -3.60, "darius": -3.15, "riven": -2.95, "aatrox": -2.17, "gwen": -2.09, "camille": -1.47],
            synergies: [:],
            specificMatchupNotes: ["teemo": "티모의 실명 다트(Q)는 평타 기반 챔피언에게만 효과적이므로, 사이온은 Q를 차징해 부쉬에 숨어 상대 시야를 차단하세요. 티모의 버섯(R)을 E로 밀어내 방어력 감소와 슬로우로 딜교를 유리하게 이끌어 가세요."],
            tips: ["사이온의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "sylas",
            name: "사일러스",
            englishName: "Sylas",
            initial: "사",
            accentHex: 0x505994,
            roles: [.mid, .jungle, .top],
            tier: "4티어",
            baseScore: 48.59,
            tags: [.burst, .assassin, .pick],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 결의 (재생의 바람 / 과잉성장)",
                coreItems: ["마법공학 로켓 벨트", "균열 생성기", "존야의 모래시계"],
                boots: "명석함의 아이오니아 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["shyvana": 7.14, "malphite": 5.23, "irelia": 5.11, "hecarim": 3.94, "qiyana": 2.97, "kayle": 2.81, "sett": -4.12, "vex": -4.00, "garen": -3.98, "yasuo": -3.51, "riven": -3.49, "singed": -3.44],
            synergies: [:],
            specificMatchupNotes: ["malphite": "말파이트 Q를 국왕시해자(W)로 파고들어 패시브 보호막을 깨고 궁극기(R)를 강탈하세요.", "galio": "갈리오의 Q가 날아오면 W로 무적 상태로 피해를 무시하고 패시브로 라인을 밀어낸 뒤 6레벨에 영웅출현을 빼앗으세요.", "twistedfate": "트위스티드 페이트의 Q 카드 착지 직후 W를 돌려놓고 골드 카드 꽂는 타이밍에 맞춰 W 회복으로 체력을 유지하세요. 상대가 운명(R)을 사용하기 전 패시브 강화 평타로 딜을 넣어 골드 카드 타이밍을 빼앗아 킬각을 잡아야 합니다.", "kennen": "케넨의 Q 평타 5타 표식이 장전된 타이밍에 E로 접근해 W-Q 평타 콤보로 감전과 기절을 연계하세요. 케넨이 R로 도주하거나 돌격할 때 W-R로 패시브를 활용해 기절을 유도하고 순식간에 삭제하세요."],
            tips: ["사일러스의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "shaco",
            name: "샤코",
            englishName: "Shaco",
            initial: "샤",
            accentHex: 0x942839,
            roles: [.jungle, .sup],
            tier: "3티어",
            baseScore: 50.59,
            tags: [.assassin, .pick],
            build: CoreBuild(
                keystoneRune: "칼날비",
                runeTree: "지배 · 정밀 (전설: 민첩함 / 최후의 일격)",
                coreItems: ["요우무의 유령검", "징수의 총", "무한의 대검"],
                boots: "광전사의 군화",
                spells: ["점화", "강타"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["masteryi": 4.39, "warwick": 2.92, "malphite": 2.41, "zaahen": 2.34, "leesin": 2.08, "khazix": 2.07, "lulu": -5.06, "yuumi": -4.37, "karthus": -3.68, "thresh": -3.48, "sona": -3.39, "diana": -2.94],
            synergies: [:],
            specificMatchupNotes: ["karthus": "카서스의 고통의 벽(W)은 샤코의 속임수(Q) 은신으로 무시하고 암습 추가 피해로 빠르게 킬각을 잡으세요."],
            tips: ["샤코의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "senna",
            name: "세나",
            englishName: "Senna",
            initial: "세",
            accentHex: 0x266D94,
            roles: [.sup, .adc],
            tier: "2티어",
            baseScore: 51.33,
            tags: [.peel, .hypercarry],
            build: CoreBuild(
                keystoneRune: "기민한 발놀림",
                runeTree: "정밀 · 영감 (마법의 신발 / 쾌속 접근)",
                coreItems: ["칠흑의 양날 도끼", "고속 연사포", "지크의 융합"],
                boots: "신속의 장화",
                spells: ["점멸", "회복"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["shen": 3.11, "pantheon": 2.99, "swain": 2.90, "rakan": 2.66, "renata": 2.43, "poppy": 2.10, "hwei": -2.10, "lux": -2.06, "blitzcrank": -1.77, "shaco": -1.16, "amumu": -0.90, "velkoz": -0.86],
            synergies: [:],
            specificMatchupNotes: ["braum": "브라움의 Q(W) 투사체가 오면 E(불굴)로 막고 안개 영혼을 확보하세요. Q-평타 2타로 미니언을 처치해 W 광역 속박을 유도하고 킬각을 잡아보세요."],
            tips: ["세나의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "seraphine",
            name: "세라핀",
            englishName: "Seraphine",
            initial: "세",
            accentHex: 0xC64879,
            roles: [.sup, .adc, .mid],
            tier: "3티어",
            baseScore: 50.47,
            tags: [.peel, .burst],
            build: CoreBuild(
                keystoneRune: "콩콩이 소환",
                runeTree: "마법 · 결의 (소생 / 뼈 방패)",
                coreItems: ["꿈 생성기", "월석 재생기", "헬리아의 메아리"],
                boots: "명석함의 아이오니아 장화",
                spells: ["점멸", "회복"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["swain": 2.42, "shen": 2.21, "renata": 2.09, "pantheon": 2.05, "rakan": 1.89, "shaco": 1.69, "milio": -2.10, "zoe": -2.08, "velkoz": -1.70, "yuumi": -1.55, "taric": -1.50, "pyke": -1.31],
            synergies: [:],
            specificMatchupNotes: ["milio": "밀리오의 Q는 세라핀의 W로 차단할 수 있으니 Q 시전 타이밍을 노려 W를 깔아주세요. W 지속 힐을 앙코르로 끊고 패시브로 아군의 체력을 회복시켜 킬각을 잡아보세요."],
            tips: ["세라핀의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "sejuani",
            name: "세주아니",
            englishName: "Sejuani",
            initial: "세",
            accentHex: 0x323D94,
            roles: [.jungle],
            tier: "2티어",
            baseScore: 51.18,
            tags: [.frontline, .engage],
            build: CoreBuild(
                keystoneRune: "착취의 손아귀",
                runeTree: "결의 · 영감",
                coreItems: ["태양불꽃 방패", "가시 갑옷", "케이닉 루컨"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["zed": 4.16, "qiyana": 3.77, "nidalee": 3.70, "kindred": 3.37, "elise": 2.77, "viego": 2.48, "lillia": -5.39, "skarner": -2.75, "zac": -2.64, "wukong": -2.55, "trundle": -1.66, "rammus": -1.54],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["세주아니의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "sett",
            name: "세트",
            englishName: "Sett",
            initial: "세",
            accentHex: 0x945950,
            roles: [.top],
            tier: "3티어",
            baseScore: 50.44,
            tags: [.bruiser, .frontline, .engage],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 결의",
                coreItems: ["삼위일체", "갈라진 하늘", "스테락의 도전"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["sylas": 4.12, "fiora": 2.78, "yasuo": 2.74, "irelia": 2.63, "shen": 2.62, "olaf": 1.77, "vayne": -3.34, "ryze": -2.29, "gnar": -2.28, "riven": -2.01, "malphite": -2.01, "kayle": -1.91],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["세트의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "sona",
            name: "소나",
            englishName: "Sona",
            initial: "소",
            accentHex: 0x4C83A8,
            roles: [.sup],
            tier: "1티어",
            baseScore: 51.72,
            tags: [.peel, .burst],
            build: CoreBuild(
                keystoneRune: "콩콩이 소환",
                runeTree: "마법 · 결의 (소생 / 사전 준비)",
                coreItems: ["꿈 생성기", "헬리아의 메아리", "월석 재생기"],
                boots: "신속의 장화",
                spells: ["점멸", "회복"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["shaco": 3.39, "ashe": 3.20, "poppy": 2.97, "pantheon": 2.25, "xerath": 1.89, "maokai": 1.60, "tahmkench": -1.71, "taric": -1.65, "elise": -1.24, "amumu": -1.08, "soraka": -0.88, "nami": -0.77],
            synergies: [:],
            specificMatchupNotes: ["lulu": "룰루의 E-평-Q 콤보는 W 보호막으로 무력화하고, 변이(W)로 진입을 저지하며 파워 코드 강화 평타로 라인전을 우위 잡으세요.", "milio": "밀리오의 Q는 돌진기 차단용으로 아끼고, W를 깔아줄 때 소나의 W로 25% 공격력 감소를 걸어 진입을 방해하세요. R 시전 시 보호막과 회복으로 버티고 120스택을 채운 후 Q로 마무리하세요.", "soraka": "소라카의 Q를 맞기 전에 W 보호막으로 별의 가호를 받은 후 별부름을 맞춰 체력 소모를 최소화하세요."],
            tips: ["소나의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "soraka",
            name: "소라카",
            englishName: "Soraka",
            initial: "소",
            accentHex: 0x6D4FA2,
            roles: [.sup],
            tier: "2티어",
            baseScore: 51.00,
            tags: [.peel, .burst],
            build: CoreBuild(
                keystoneRune: "콩콩이 소환",
                runeTree: "마법 · 결의 (소생 / 뼈 방패)",
                coreItems: ["꿈 생성기", "월석 재생기", "구원"],
                boots: "명석함의 아이오니아 장화",
                spells: ["점멸", "방어막"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["ashe": 3.53, "tahmkench": 3.50, "poppy": 3.29, "swain": 3.11, "shen": 2.77, "shaco": 2.34, "yuumi": -2.49, "nami": -1.47, "senna": -1.19, "thresh": -0.93, "rell": -0.79, "blitzcrank": -0.79],
            synergies: [:],
            specificMatchupNotes: ["janna": "잔나의 Q는 포킹용으로 낭비하지 말고 돌진기나 이니시에를 끊는 타이밍에만 사용하세요. E 보호막은 별부름 버프로 무효화되니 아군이 평타를 치기 직전에 은하의 마력으로 보호막을 벗겨내고 침묵으로 이니시를 차단하세요."],
            tips: ["소라카의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "shen",
            name: "쉔",
            englishName: "Shen",
            initial: "쉔",
            accentHex: 0x404A94,
            roles: [.top, .sup],
            tier: "2티어",
            baseScore: 51.17,
            tags: [.frontline, .engage],
            build: CoreBuild(
                keystoneRune: "착취의 손아귀",
                runeTree: "결의 · 영감",
                coreItems: ["태양불꽃 방패", "가시 갑옷", "케이닉 루컨"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["malphite": 4.02, "tahmkench": 3.03, "ambessa": 2.91, "jax": 2.71, "camille": 2.32, "yorick": 1.98, "senna": -3.11, "riven": -3.09, "soraka": -2.77, "sett": -2.62, "illaoi": -2.51, "olaf": -2.39],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["쉔의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "shyvana",
            name: "쉬바나",
            englishName: "Shyvana",
            initial: "쉬",
            accentHex: 0x944D66,
            roles: [.jungle],
            tier: "2티어",
            baseScore: 51.21,
            tags: [.bruiser, .frontline, .engage],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 결의",
                coreItems: ["삼위일체", "갈라진 하늘", "스테락의 도전"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["zed": 3.59, "nocturne": 3.02, "leesin": 2.40, "zyra": 2.22, "qiyana": 2.10, "skarner": 1.99, "sylas": -7.14, "udyr": -2.66, "lillia": -2.62, "ivern": -1.76, "jax": -1.38, "wukong": -1.16],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["쉬바나의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "smolder",
            name: "스몰더",
            englishName: "Smolder",
            initial: "스",
            accentHex: 0xA94C3F,
            roles: [.adc, .mid],
            tier: "2티어",
            baseScore: 51.11,
            tags: [.hypercarry, .burst],
            build: CoreBuild(
                keystoneRune: "치명적 속도",
                runeTree: "정밀 · 영감",
                coreItems: ["크라켄 학살자", "유령 무희", "무한의 대검"],
                boots: "광전사의 군화",
                spells: ["점멸", "방어막"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["ezreal": 3.32, "vayne": 2.46, "kalista": 2.33, "nilah": 2.13, "xerath": 2.02, "caitlyn": 1.14, "yone": -4.26, "locke": -4.01, "ahri": -3.95, "zed": -2.88, "twistedfate": -2.85, "sivir": -2.65],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["스몰더의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "swain",
            name: "스웨인",
            englishName: "Swain",
            initial: "스",
            accentHex: 0x943C2D,
            roles: [.sup, .mid, .adc],
            tier: "5티어",
            baseScore: 48.02,
            tags: [.burst, .peel],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 결의 (뼈 방패 / 과잉성장)",
                coreItems: ["라일라이의 수정홀", "어둠불꽃 횃불", "지크의 융합"],
                boots: "판금 장화",
                spells: ["점멸", "유체화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["kaisa": 6.02, "ezreal": 5.45, "draven": 5.14, "caitlyn": 4.39, "xayah": 3.88, "jhin": 3.88, "zyra": -4.37, "katarina": -3.12, "soraka": -3.11, "milio": -3.03, "senna": -2.90, "karma": -2.81],
            synergies: [:],
            specificMatchupNotes: ["alistar": "스웨인의 E로 알리스타의 WQ를 라일라이로 묶어 끌어당기고 제국의 눈으로 슬로우와 회복을 노려보세요. 궁극기 타이밍을 빼앗아 포탑 다이브를 차단하세요."],
            tips: ["스웨인의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "skarner",
            name: "스카너",
            englishName: "Skarner",
            initial: "스",
            accentHex: 0xB96638,
            roles: [.jungle, .top],
            tier: "2티어",
            baseScore: 50.67,
            tags: [.frontline, .engage, .bruiser],
            build: CoreBuild(
                keystoneRune: "착취의 손아귀",
                runeTree: "결의 · 영감",
                coreItems: ["태양불꽃 방패", "가시 갑옷", "케이닉 루컨"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["qiyana": 3.44, "jayce": 3.23, "sejuani": 2.75, "rengar": 2.43, "naafiri": 2.40, "diana": 2.38, "lillia": -2.85, "zac": -2.57, "shyvana": -1.99, "trundle": -1.99, "fiddlesticks": -1.87, "belveth": -1.69],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["스카너의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "sivir",
            name: "시비르",
            englishName: "Sivir",
            initial: "시",
            accentHex: 0x95522D,
            roles: [.adc],
            tier: "2티어",
            baseScore: 50.82,
            tags: [.hypercarry],
            build: CoreBuild(
                keystoneRune: "치명적 속도",
                runeTree: "정밀 · 영감 (마법의 신발 / 비스킷 배달)",
                coreItems: ["나보리 명멸검", "무한의 대검", "윤 탈 야생화살"],
                boots: "광전사의 군화",
                spells: ["점멸", "방어막"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["ezreal": 3.91, "smolder": 2.65, "swain": 2.36, "kalista": 1.68, "tristana": 1.04, "kaisa": 1.01, "zeri": -2.78, "hwei": -2.74, "twitch": -2.61, "kogmaw": -1.95, "yunara": -1.83, "lucian": -1.28],
            synergies: [:],
            specificMatchupNotes: ["ziggs": "직스의 Q는 시비르의 E로 막히니 거리를 유지하고, R로 포킹 시 부메랑(W)으로 거리를 벌리세요."],
            tips: ["시비르의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "xinzhao",
            name: "신 짜오",
            englishName: "XinZhao",
            initial: "신",
            accentHex: 0x9E555F,
            roles: [.jungle],
            tier: "3티어",
            baseScore: 50.29,
            tags: [.bruiser, .frontline, .engage],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 영감 (마법의 신발 / 우주적 통찰력)",
                coreItems: ["칠흑의 양날 도끼", "갈라진 하늘", "스테락의 도전"],
                boots: "판금 장화",
                spells: ["강타", "점멸"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["rengar": 3.86, "zed": 2.98, "ambessa": 2.34, "diana": 2.15, "shaco": 1.86, "qiyana": 1.74, "gwen": -2.85, "viego": -2.79, "amumu": -2.43, "volibear": -2.31, "evelynn": -1.86, "skarner": -1.85],
            synergies: [:],
            specificMatchupNotes: ["khazix": "카직스의 Q 진화는 1:1 폭딜이 강하니 W를 맞춘 후 E로 접근해 풍전참뢰(W) 후 평-E-평 콤보로 딜을 몰아넣으세요.", "nidalee": "니달리의 Q를 맞히기 전에 W(표범)로 거리를 좁히고 E로 접근해 킬각을 잡아보세요. 니달리의 R 지속시간 동안 존야나 현월수호(R)로 버티며 창을 맞히기 어려운 각도는 아군의 CC기와 연계하세요."],
            tips: ["신 짜오의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "syndra",
            name: "신드라",
            englishName: "Syndra",
            initial: "신",
            accentHex: 0x674C94,
            roles: [.mid],
            tier: "4티어",
            baseScore: 48.61,
            tags: [.burst],
            build: CoreBuild(
                keystoneRune: "선제공격",
                runeTree: "영감 · 마법 (마나순환 팔찌 / 깨달음)",
                coreItems: ["루덴의 메아리", "그림자불꽃", "라바돈의 죽음모자"],
                boots: "마법사의 신발",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["cassiopeia": 3.86, "tristana": 2.45, "orianna": 2.32, "ryze": 2.08, "lissandra": 1.98, "vex": 1.97, "katarina": -4.56, "fizz": -4.09, "ekko": -3.82, "xerath": -3.81, "locke": -3.54, "aurelionsol": -3.22],
            synergies: [:],
            specificMatchupNotes: ["azir": "아지르의 Q 견제를 패시브로 받아치며 라인전을 강하게 가져가세요. 한타에서 슈퍼 토스 전에 E로 거리를 벌리고 궁으로 받아치며 킬각을 잡아야 합니다.", "aurora": "오로라의 Q-E-Q2타 콤보를 E로 끊고 패시브 3타를 미리 맞춰 피해를 줄이세요. 장막 너머로 은신하는 타이밍에 E로 이니시를 걸어 킬각을 잡으세요.", "lissandra": "리산드라의 Q는 파편이 퍼지므로 미니언을 맞춰도 뒤에 있는 상대를 맞출 수 있지만 신드라는 패시브로 즉시 대응합니다. 리산드라의 E 진입 시 W-셀프 궁극기로 도주하는 패턴을 E로 저지한 뒤 패시브 40개 타이밍에 맞춰 Q-평-W 콤보로 킬각을 잡아야 합니다.", "ryze": "라이즈의 E-W 콤보를 받아칠 때는 패시브 파편을 빠르게 모아 E로 밀어내고 W로 속박을 걸세요. Q로 라이즈의 R 시전 타이밍을 끊거나 도주로를 차단하여 킬각을 잡아야 합니다.", "cassiopeia": "카시오페아의 W가 시야를 가릴 때 Q로 견제하고, R을 맞으면 E로 무력화하세요. 점멸로 거리를 유지하며 킬각을 잡아야 합니다.", "malzahar": "말자하의 Q를 맞기 전에 E로 슬로우를 걸어 거리를 유지하세요. 패시브 40개를 모아 Q-E-R로 딜을 연장하세요.", "annie": "애니의 Q가 미니언 막타를 칠 때 파편을 던져 스킬을 흡수하고, 패시브 3스택일 때 E를 켜면 즉시 4스택 기절로 킬각을 잡으세요."],
            tips: ["신드라의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "singed",
            name: "신지드",
            englishName: "Singed",
            initial: "신",
            accentHex: 0x39A847,
            roles: [.top],
            tier: "1티어",
            baseScore: 51.59,
            tags: [.frontline, .engage, .burst],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 마법 (기민함 / 물 위를 걷는 자)",
                coreItems: ["리안드리의 고통", "라일라이의 수정홀", "망자의 갑옷"],
                boots: "신속의 장화",
                spells: ["유체화", "점멸"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["ksante": 4.05, "jax": 3.76, "sylas": 3.44, "ornn": 2.93, "irelia": 2.75, "kled": 2.51, "kayle": -2.84, "jayce": -2.49, "gangplank": -2.27, "urgot": -1.87, "fiora": -1.82, "vayne": -1.76],
            synergies: [:],
            specificMatchupNotes: ["tryndamere": "트린다미어가 회전 베기(E)로 진입하면 초강력 접착제(W)를 깔아 이동기를 봉쇄하고 던져넘기기(E)로 거리를 벌리세요."],
            tips: ["신지드의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "thresh",
            name: "쓰레쉬",
            englishName: "Thresh",
            initial: "쓰",
            accentHex: 0x34C68E,
            roles: [.sup],
            tier: "2티어",
            baseScore: 50.98,
            tags: [.peel, .frontline, .engage],
            build: CoreBuild(
                keystoneRune: "여진",
                runeTree: "결의 · 영감 (비스킷 배달 / 우주적 통찰력)",
                coreItems: ["강철의 솔라리 펜던트", "기사의 맹세", "지크의 융합"],
                boots: "신속의 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["ashe": 6.40, "shaco": 3.48, "yuumi": 3.39, "pantheon": 2.54, "xerath": 2.05, "milio": 1.97, "renata": -2.24, "swain": -1.59, "rakan": -1.42, "alistar": -1.39, "seraphine": -1.26, "brand": -1.20],
            synergies: [:],
            specificMatchupNotes: ["rakan": "라칸 W 진입 시 E로 슬로우를 걸고 Q를 맞추면 기동력이 봉쇄되고, 궁(R) 시 어둠의 통로(W)로 보호하며 점멸-사형 선고(Q)로 역관광을 노리세요.", "rell": "렐의 Q로 보호막을 파괴하려 할 때 쓰레쉬의 E로 보호막을 유지한 채 Q로 사슬을 끊고 어둠의 통로로 아군을 보호하세요.", "pyke": "파이크의 W 은신 기동력은 쓰레쉬의 E 슬로우로 무력화시키고 Q로 끌어당기면 무력화시킬 수 있어요. 1코어 후 시야 장악으로 로밍 타이밍을 예측해 갱킹 호응을 하세요.", "renata": "레나타의 W는 부활 각을 보려는 타이밍에 쓰레쉬의 Q로 끌어당기거나 랜턴으로 구출하지 못하게 방해하세요. E 슬로우로 발을 묶고 점화로 마무리하세요.", "bard": "바드의 Q는 사슬 채찍으로 당기기 전에 E로 접근해 사슬을 끊고, 궁(R)은 어둠의 통로로 무력화한 뒤 벽에 Q를 꽂아 도망치는 적을 끊어내세요.", "seraphine": "세라핀의 패시브는 Q로 적중시킨 후 W로 보호막과 힐을 제공하니, 쓰레쉬는 E로 슬로우를 먼저 걸고 Q를 맞춰 패시브 발동을 방해한 뒤 어둠의 통로(W)로 보호하거나 점화로 마무리하세요.", "morgana": "칠흑의 방패(E)로 CC 면역을 미리 걸어주고, 어둠의 속박(Q)은 좁은 지형이나 이동기가 빠졌을 때 맞추어 킬각을 잡아보세요.", "senna": "세나의 평타-Q 또는 Q-평타 2타 콤보를 사형 선고(Q)로 끊어내고, 어둠의 통로(W) 랜턴으로 안전을 확보하세요.", "zilean": "질리언의 E 둔화를 사슬 채찍(E)으로 먼저 맞히고 사형 선고(Q)를 맞추세요.", "brand": "브랜드의 E는 사거리 밖에서 맞출 수 있지만, 쓰레쉬의 E로 슬로우를 걸고 Q를 맞추면 패시브 3스택을 미리 터뜨릴 수 있습니다.", "neeko": "니코의 칭칭 올가미 E는 미니언을 관통하면 커지니 사형 선고 Q를 미니언 너머로 던져 피하세요. 패시브로 변신한 니코는 미니맵에 표시되지 않으니 주의하세요.", "sona": "소나의 W로 적 공격력을 깎고 E로 슬로우를 건 뒤 Q로 견제하세요.", "swain": "스웨인의 E로 끌어당기며 슬로우를 걸고 Q를 맞추세요. 라일라이 완성 후 W로 슬로우를 중첩하세요.", "velkoz": "벨코즈의 Q를 사형 선고(Q)로 슬로우를 건 뒤 맞춰야 합니다. 패시브 3스택 시 랜턴으로 접근을 방해하세요."],
            tips: ["쓰레쉬의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "ahri",
            name: "아리",
            englishName: "Ahri",
            initial: "아",
            accentHex: 0x3C4A94,
            roles: [.mid],
            tier: "1티어",
            baseScore: 51.37,
            tags: [.burst, .assassin, .pick],
            build: CoreBuild(
                keystoneRune: "감전",
                runeTree: "지배 · 마법 (마나순환 팔찌 / 깨달음)",
                coreItems: ["라바돈의 죽음모자", "존야의 모래시계", "공허의 지팡이"],
                boots: "마법사의 신발",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["malphite": 4.92, "galio": 4.11, "pantheon": 4.05, "smolder": 3.95, "irelia": 2.83, "aurelionsol": 2.81, "mel": -2.54, "cassiopeia": -1.68, "katarina": -1.51, "naafiri": -1.49, "yasuo": -1.16, "aurora": -0.96],
            synergies: [:],
            specificMatchupNotes: ["aurora": "오로라의 Q-E-Q2타 콤보를 맞기 전에 W로 백스텝을 활용해 거리를 벌리세요. E 선타 성공 후 R로 3단 돌진하며 감전과 궁극기 피해를 연계해 킬각을 잡아야 합니다.", "lissandra": "리산드라의 Q 얼음 파편은 미니언을 맞춰도 뒤로 퍼지므로 아리도 미니언을 활용해 안전하게 견제하세요. 리산드라가 E로 진입하기 전 W 매혹(E)을 선사용하지 말고 상대가 돌진하는 순간에 확정으로 맞추어 킬각을 잡아야 합니다.", "vex": "벡스의 W 공포 게이지가 2~3스택 쌓였을 때 W를 맞혀 공포를 해제하고 보호막으로 버티세요. Q-R2타-W-E 콤보로 6레벨 이후 진입해 폭딜을 넣은 뒤 존야로 생존하세요.", "talon": "탈론의 2레벨 갈퀴손(W) 왕복 2타를 맞기 전에 미리 매혹(E)으로 제압하세요. 상대가 암살자의 길(E)로 벽을 넘으려 할 때 궁극기(R)로 추적해 패시브와 감전을 터뜨리며 킬각을 잡아야 합니다.", "cassiopeia": "카시오페아의 W가 시전되면 즉시 W-E 콤보로 매혹을 무력화하세요. 6레벨 이후 R로 후방 침투해 킬각을 잡아야 합니다.", "malzahar": "말자하의 Q를 맞히면 E 지속이 초기화되므로 Q-W-E로 딜을 연장하세요. 사라진 양피지 타이밍에 궁극기로 로밍을 다니며 성장을 차단하세요.", "vladimir": "블라디미르의 Q 게이지가 50% 이상 차면 W로 무적을 활용해 E를 선딜 없이 꽂아주세요. 상대가 E를 충전할 때 매혹으로 끊거나 역습을 가하세요.", "fizz": "피즈의 Q를 맞아주며 체력을 보존하고, 3레벨 이후 Q-평-W 감전 콤보로 딜교 후 E로 미끼를 피하세요. R을 던질 때 W로 거리를 좁혀 3단 돌진으로 킬각을 잡아야 합니다.", "locke": "로크의 Q 딜레이를 아리의 W 매혹(E) 적중 타이밍으로 활용하세요. 3레벨과 6레벨에 감전·점화로 로밍을 끊고 사이드 압박을 강하게 넣으세요.", "xerath": "제라스의 Q 패시브가 재충전되기 전 틈을 노려 W 매혹으로 제동을 걸어야 합니다. 슬로우가 걸리면 E로 포킹을 시작하고 R로 접근해 킬각을 잡으세요.", "anivia": "애니비아의 R 빙하 폭풍이 펼쳐지면 W 벽으로 진입로를 차단하세요. 빙결 상태가 쌓이면 Q-E 콤보로 최대 피해를 입히고 빙하 폭풍이 끝난 틈을 타 킬각을 잡아야 합니다.", "akshan": "아리는 2레벨에 E 매혹을 맞추고 Q로 접근해 패시브가 터지기 전에 킬각을 잡아야 합니다. 아크샨의 W 사용 순간을 노려 감전으로 빠르게 킬을 내세요.", "annie": "애니의 Q로 미니언을 칠 때 E를 선사용하고, 방화광 3스택 상태에서 E를 켜면 즉시 4스택 기절로 킬각을 잡으세요.", "aurelionsol": "아우렐리온 솔의 Q로 체력을 깎아둔 후 E 장판 안에서 웨이브를 수급하고, 라일라이 1코어 완료 시 W로 킬각을 잡기 좋습니다.", "qiyana": "키아나의 Q-W-E 콤보를 E로 끊고 라일라이로 슬로우를 걸어 암살을 방지하세요.", "zoe": "조이의 E를 벽 너머에서 사용하면 내 Q1타-W로 접근하고, R로 거리를 좁히세요."],
            tips: ["아리의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "amumu",
            name: "아무무",
            englishName: "Amumu",
            initial: "아",
            accentHex: 0x9C6646,
            roles: [.jungle, .sup],
            tier: "3티어",
            baseScore: 50.25,
            tags: [.frontline, .engage, .peel],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 결의 (사전 준비 / 과잉성장)",
                coreItems: ["리안드리의 고통", "태양불꽃 방패", "가시 갑옷"],
                boots: "판금 장화",
                spells: ["강타", "점멸"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["lulu": 3.37, "xinzhao": 2.43, "taliyah": 2.33, "viego": 2.25, "nautilus": 2.24, "nami": 2.22, "kayn": -2.27, "elise": -1.94, "gwen": -1.93, "zaahen": -1.92, "karthus": -1.84, "fiddlesticks": -1.65],
            synergies: [:],
            specificMatchupNotes: ["khazix": "카직스의 6레벨 Q 진화 후 붕대 2회로 묶고 패시브로 체력을 깎아, 11레벨 W 진화로 슬로우를 걸어 강타로 마무리하세요.", "masteryi": "붕대 던지기(Q) 2회를 미리 충전해 두고, 마스터 이의 접근을 저지한 뒤 패시브로 추가 피해를 입히세요."],
            tips: ["아무무의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "aurelionsol",
            name: "아우렐리온 솔",
            englishName: "AurelionSol",
            initial: "아",
            accentHex: 0x263694,
            roles: [.mid],
            tier: "2티어",
            baseScore: 51.00,
            tags: [.burst],
            build: CoreBuild(
                keystoneRune: "신비로운 유성",
                runeTree: "마법 · 정밀 (침착 / 체력차 극복)",
                coreItems: ["라일라이의 수정홀", "어둠불꽃 횃불", "리안드리의 고통"],
                boots: "마법사의 신발",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["mel": 3.32, "syndra": 3.22, "malzahar": 2.56, "vladimir": 2.14, "locke": 2.13, "yasuo": 2.06, "yone": -7.20, "fizz": -4.80, "ahri": -2.81, "ekko": -2.03, "galio": -1.71, "tristana": -1.65],
            synergies: [:],
            specificMatchupNotes: ["twistedfate": "트위스티드 페이트의 Q 골드 카드(W)를 미리 돌려놓고 착지 직후 확정 골드 카드를 꽂아 라일라이 슬로우로 카이팅을 방해하세요. 특이점(E) 장판 안에서 웨이브를 수급하며 Q 브레스로 체력을 깎아 라일라이 1코어 타이밍에 킬각을 잡아야 합니다.", "malzahar": "말자하의 Q를 맞기 전에 E 장판을 미리 깔아두세요. 라일라이 1코어 후 Q 브레스에 슬로우가 걸리면 W로 안전하게 킬각을 잡으세요."],
            tips: ["아우렐리온 솔의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "ivern",
            name: "아이번",
            englishName: "Ivern",
            initial: "아",
            accentHex: 0x948727,
            roles: [.jungle],
            tier: "1티어",
            baseScore: 52.17,
            tags: [.peel, .burst],
            build: CoreBuild(
                keystoneRune: "수호자",
                runeTree: "결의 · 영감",
                coreItems: ["강철의 솔라리 펜던트", "기사의 맹세", "구원"],
                boots: "명석함의 아이오니아 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["sylas": 3.08, "graves": 2.64, "warwick": 2.19, "hecarim": 2.17, "viego": 1.78, "shyvana": 1.76, "naafiri": -3.32, "jarvaniv": -2.19, "fiddlesticks": -1.97, "elise": -1.21, "lillia": -1.06, "rengar": -0.98],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["아이번의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "azir",
            name: "아지르",
            englishName: "Azir",
            initial: "아",
            accentHex: 0xAB5E2C,
            roles: [.mid],
            tier: "5티어",
            baseScore: 48.11,
            tags: [.burst, .hypercarry],
            build: CoreBuild(
                keystoneRune: "치명적 속도",
                runeTree: "정밀 · 결의 (뼈 방패 / 과잉성장)",
                coreItems: ["내셔의 이빨", "리안드리의 고통", "존야의 모래시계"],
                boots: "광전사의 군화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["yasuo": 4.81, "irelia": 2.27, "lissandra": 2.20, "akshan": 1.77, "ryze": 1.70, "mel": 1.57, "xerath": -4.85, "ekko": -3.46, "leblanc": -2.82, "lux": -2.55, "ahri": -2.45, "kassadin": -2.20],
            synergies: [:],
            specificMatchupNotes: ["orianna": "오리아나 Q 구체를 아지르로 먼저 부수고 W-Q 콤보로 진입하세요.", "taliyah": "탈리야의 강화 Q는 다져진 땅 위에서만 시전되므로 아지르는 땅을 밟아 마나를 소모시키세요."],
            tips: ["아지르의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "akali",
            name: "아칼리",
            englishName: "Akali",
            initial: "아",
            accentHex: 0x3B948A,
            roles: [.mid, .top],
            tier: "4티어",
            baseScore: 48.97,
            tags: [.assassin, .pick],
            build: CoreBuild(
                keystoneRune: "감전",
                runeTree: "지배 · 정밀",
                coreItems: ["요우무의 유령검", "기회", "세릴다의 원한"],
                boots: "명석함의 아이오니아 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["gwen": 3.54, "viktor": 3.18, "jax": 3.13, "trundle": 2.99, "locke": 2.97, "cassiopeia": 2.73, "veigar": -4.55, "twistedfate": -4.28, "lissandra": -4.25, "sion": -4.05, "vex": -3.67, "galio": -3.47],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["아칼리의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "akshan",
            name: "아크샨",
            englishName: "Akshan",
            initial: "아",
            accentHex: 0x945934,
            roles: [.mid, .top],
            tier: "3티어",
            baseScore: 50.24,
            tags: [.hypercarry, .assassin, .pick],
            build: CoreBuild(
                keystoneRune: "집중 공격",
                runeTree: "정밀 · 결의 (뼈 방패 / 보호막 강타)",
                coreItems: ["크라켄 학살자", "징수의 총", "무한의 대검"],
                boots: "공생형 밑창",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["veigar": 2.95, "hwei": 2.93, "velkoz": 2.68, "leblanc": 2.65, "zoe": 2.03, "xerath": 1.87, "yasuo": -5.93, "diana": -4.31, "annie": -2.79, "lux": -2.69, "kayle": -2.14, "mel": -2.04],
            synergies: [:],
            specificMatchupNotes: ["kassadin": "카사딘의 Q 부메랑으로 패시브 보호막과 집중 공격을 빠르게 터뜨려 주도권을 잡고, 균열 이동(R) 중첩을 쌓아 한 콤보에 삭제하세요.", "veigar": "베이가의 Q는 미니언 막타 2개를 맞히고, 사건의 지평선(E)으로 베이가의 좁은 길목을 막아 진형을 무너뜨리고 패시브 보호막을 빠르게 터뜨리세요.", "kayle": "케일의 6레벨 원거리 전환을 Q로 저지하세요. 잃은 체력 비례 피해가 있는 E로 막타를 빼앗아 킬각을 노리세요. 11레벨 광역 화염 파동은 패시브 보호막을 터뜨린 후 W로 거리를 벌리며 피하세요."],
            tips: ["아크샨의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "aatrox",
            name: "아트록스",
            englishName: "Aatrox",
            initial: "아",
            accentHex: 0x943D45,
            roles: [.top],
            tier: "3티어",
            baseScore: 50.03,
            tags: [.bruiser],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 결의 (재생의 바람 / 소생)",
                coreItems: ["갈라진 하늘", "벼락폭풍검", "스테락의 도전"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["drmundo": 4.78, "nasus": 3.37, "chogath": 2.62, "tahmkench": 2.55, "sion": 2.17, "rengar": 1.57, "singed": -2.39, "irelia": -2.35, "zaahen": -2.16, "fiora": -2.02, "heimerdinger": -1.94, "ambessa": -1.93],
            synergies: [:],
            specificMatchupNotes: ["rumble": "럼블의 Q가 과열 상태일 때 Q-E-W-Q2타-Q3타 콤보로 폭딜을 넣고, 마법 저항력이 감소된 상태에서 킬각을 잡아내세요.", "poppy": "뽀삐의 Q나 R 돌진을 예상해 E로 거리를 좁힌 뒤 Q1타-E-W-Q2타-Q3타 콤보로 패시브를 벗기고 딜교를 걸어야 합니다.", "tahmkench": "탐 켄치의 Q 3스택을 쌓은 후 E로 보호막을 벗기고 Q-E-W 콤보로 체력을 깎아 킬각을 잡아야 합니다. R 삼키기 시에는 점멸로 거리를 유지하세요.", "heimerdinger": "하이머딩거의 Q 포탑을 E로 밀치거나 W로 넘어가며 접근하세요. 포탑 강화 레이저가 발동하기 전에 E로 거리를 좁혀 킬각을 잡으세요.", "zaahen": "자헨의 Q 선딜을 E로 피해낸 뒤 정복자 스택이 쌓인 상태에서 W-E-Q 콤보로 중장기 맞딜을 펼치세요. 2코어 시점에서 유충·용 합류 타이밍을 노려 E로 진입해 Q-E-W-R 콤보로 킬각을 잡아야 합니다.", "sion": "사이온의 E 미니언 밀어내기 직후 Q 차징을 받아치세요. 부쉬 시야를 정리하고 풀차지 Q로 한타 광역 에어본을 쉽게 얻어내세요.", "quinn": "퀸의 공중제비(E)는 돌진기 후 받아쳐 거리를 벌리고, 6레벨 후 후방 지원(R)으로 수적 우위를 점하세요."],
            tips: ["아트록스의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "aphelios",
            name: "아펠리오스",
            englishName: "Aphelios",
            initial: "아",
            accentHex: 0x496394,
            roles: [.adc],
            tier: "3티어",
            baseScore: 49.75,
            tags: [.hypercarry],
            build: CoreBuild(
                keystoneRune: "치명적 속도",
                runeTree: "정밀 · 영감",
                coreItems: ["크라켄 학살자", "유령 무희", "무한의 대검"],
                boots: "광전사의 군화",
                spells: ["점멸", "방어막"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["ezreal": 3.40, "vayne": 3.22, "kaisa": 1.88, "tristana": 1.32, "sivir": 1.25, "kalista": 1.19, "yasuo": -3.03, "missfortune": -2.56, "nilah": -2.22, "ashe": -2.07, "samira": -1.89, "swain": -1.67],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["아펠리오스의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "alistar",
            name: "알리스타",
            englishName: "Alistar",
            initial: "알",
            accentHex: 0x5F4294,
            roles: [.sup],
            tier: "2티어",
            baseScore: 51.22,
            tags: [.frontline, .engage, .peel],
            build: CoreBuild(
                keystoneRune: "여진",
                runeTree: "결의 · 영감 (마법공학 점멸기 / 우주적 통찰력)",
                coreItems: ["천상의 이의", "강철의 솔라리 펜던트", "지크의 융합"],
                boots: "신속의 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["pantheon": 4.02, "ashe": 3.18, "nautilus": 2.63, "neeko": 2.03, "yuumi": 1.84, "blitzcrank": 1.77, "hwei": -3.33, "swain": -2.63, "janna": -2.31, "poppy": -2.22, "amumu": -2.01, "galio": -1.69],
            synergies: [:],
            specificMatchupNotes: ["blitzcrank": "블리츠 Q는 마법공학 점멸기로 벽 너머에서 WQ 진입 각을 잡고, R로 CC 해제와 피해 감소를 활용해 반격하며 킬각을 잡아보세요."],
            tips: ["알리스타의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "ambessa",
            name: "암베사",
            englishName: "Ambessa",
            initial: "암",
            accentHex: 0x945950,
            roles: [.top, .jungle],
            tier: "5티어",
            baseScore: 48.40,
            tags: [.bruiser, .assassin, .pick],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 결의 (뼈 방패 / 과잉성장)",
                coreItems: ["월식", "죽음의 무도", "칠흑의 양날 도끼"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["tahmkench": 3.43, "nasus": 2.82, "rumble": 2.54, "drmundo": 2.45, "lillia": 2.13, "yasuo": 1.95, "camille": -4.04, "irelia": -3.69, "warwick": -3.14, "shen": -2.91, "masteryi": -2.86, "zyra": -2.78],
            synergies: [:],
            specificMatchupNotes: ["gnar": "나르의 Q를 W로 받아내고 패시브로 접근해 강화 평타와 스킬을 섞어 딜을 넣고, 분노 80% 이상에서 E를 받아쳐 메가 나르로 변신하기 전에 역공을 가해주세요."],
            tips: ["암베사의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "annie",
            name: "애니",
            englishName: "Annie",
            initial: "애",
            accentHex: 0x943226,
            roles: [.mid, .sup],
            tier: "1티어",
            baseScore: 52.24,
            tags: [.burst, .peel],
            build: CoreBuild(
                keystoneRune: "신비로운 유성",
                runeTree: "마법 · 영감",
                coreItems: ["루덴의 메아리", "그림자불꽃", "라바돈의 죽음모자"],
                boots: "마법사의 신발",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["yone": 3.97, "irelia": 3.56, "taliyah": 3.52, "yasuo": 3.48, "tristana": 2.88, "akshan": 2.79, "diana": -3.30, "xerath": -2.32, "lux": -1.89, "syndra": -1.36, "anivia": -1.25, "ekko": -1.22],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["애니의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "anivia",
            name: "애니비아",
            englishName: "Anivia",
            initial: "애",
            accentHex: 0x2F87B5,
            roles: [.mid],
            tier: "3티어",
            baseScore: 50.27,
            tags: [.burst],
            build: CoreBuild(
                keystoneRune: "감전",
                runeTree: "지배 · 정밀 (침착 / 최후의 일격)",
                coreItems: ["영겁의 지팡이", "대천사의 지팡이", "리안드리의 고통"],
                boots: "신속의 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["vex": 2.84, "chogath": 2.58, "lissandra": 2.40, "malphite": 2.30, "viktor": 2.19, "vladimir": 2.19, "aurelionsol": -1.60, "xerath": -1.47, "naafiri": -1.37, "twistedfate": -1.27, "ahri": -1.22, "gragas": -1.14],
            synergies: [:],
            specificMatchupNotes: ["ryze": "라이즈의 Q-E 콤보를 W 벽으로 차단하세요. 상대가 R로 도주할 때 빙하 폭풍(R) 장판과 W 벽으로 포위해 Q-E 폭딜을 꽂아 킬각을 잡아야 합니다. 라이즈의 패시브 스택이 쌓이기 전에 빙결 상태로 몰아붙이세요.", "vladimir": "블라디미르의 Q 게이지가 절반 이하일 때 Q-E-R로 딜교를 걸고, 게이지가 차면 즉시 물러나세요. R로 장판을 지우고 W 벽을 활용해 Q-E 동상으로 킬각을 잡으세요."],
            tips: ["애니비아의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "ashe",
            name: "애쉬",
            englishName: "Ashe",
            initial: "애",
            accentHex: 0x283B9B,
            roles: [.adc, .sup],
            tier: "3티어",
            baseScore: 49.76,
            tags: [.hypercarry, .peel],
            build: CoreBuild(
                keystoneRune: "치명적 속도",
                runeTree: "정밀 · 영감 (마법의 신발 / 쾌속 접근)",
                coreItems: ["징수의 총", "크라켄 학살자", "무한의 대검"],
                boots: "광전사의 군화",
                spells: ["점멸", "방어막"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["aphelios": 2.07, "ezreal": 1.96, "xayah": 1.47, "smolder": 1.07, "sivir": 0.99, "vayne": 0.97, "thresh": -6.40, "yasuo": -4.79, "lulu": -4.30, "yuumi": -3.99, "karma": -3.76, "nautilus": -3.70],
            synergies: [:],
            specificMatchupNotes: ["caitlyn": "케이틀린의 긴 사거리와 W 덫을 미리 예측해 일제 사격(W)으로 견제하거나 매 날리기(E)로 덫을 제거하세요.", "lucian": "루시안의 Q 견제 시 즉시 긴 사거리 평타로 응수하며, 그의 E 진입 시 쾌속 접근으로 거리를 좁혀 패시브 2연타로 폭딜을 퍼부어 주도권을 잡아보세요.", "kalista": "칼리스타의 Q로 창을 꽂은 후 미니언을 E로 함께 처치해 쿨타임 초기화를 막고, 운명의 부름(R)을 미리 끊어내세요."],
            tips: ["애쉬의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "yasuo",
            name: "야스오",
            englishName: "Yasuo",
            initial: "야",
            accentHex: 0x498EC1,
            roles: [.mid, .top, .adc],
            tier: "4티어",
            baseScore: 49.35,
            tags: [.bruiser, .assassin, .pick],
            build: CoreBuild(
                keystoneRune: "치명적 속도",
                runeTree: "정밀 · 결의 (뼈 방패 / 과잉성장)",
                coreItems: ["몰락한 왕의 검", "불멸의 철갑궁", "무한의 대검"],
                boots: "공생형 밑창",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["akshan": 5.93, "ezreal": 5.21, "ashe": 4.79, "draven": 4.73, "varus": 3.91, "tristana": 3.65, "darius": -6.41, "azir": -4.81, "renekton": -4.51, "taliyah": -4.47, "garen": -4.13, "vladimir": -3.94],
            synergies: [:],
            specificMatchupNotes: ["ahri": "아리의 Q는 바람 장막으로 막고 6레벨 전에는 W로 돌진 타이밍을 노려 과감한 이니시로 킬각을 잡으세요.", "taliyah": "탈리야의 강화 Q는 바람 장막으로 막고 E로 야스오의 돌진을 끊은 뒤 점화로 킬각을 잡으세요.", "hwei": "흐웨이의 QE로 웨이브가 밀릴 때 바람 장막(W)으로 Q를 막고 E로 접근해 EE 모아 패시브 폭발을 무효화하세요. 상대가 WE로 마나 회복을 시도하면 점화로 딜교를 강제하세요.", "twistedfate": "트위스티드 페이트의 Q 카드를 바람 장막(W)으로 막은 뒤 미니언 웨이브를 타고 진입해 E로 공중에 떠 있는 상태에서 Q를 꽂아넣으세요. 운명(R) 사용 직후에는 즉시 바람 장막(W)으로 상대의 확정 골드 카드를 차단하세요.", "lux": "럭스의 Q는 바람 장막(W)으로 무력화하세요. 광휘의 특이점(E)을 미리 깔아 슬로우로 접근을 방해하고, 최후의 섬광(R) 타이밍을 노려 반사 피해를 입히세요.", "akshan": "아크샨의 Q 부메랑은 바람 장막 W으로 무력화하세요. 패시브 보호막이 벗겨지기 전에 E로 접근해 평Q평 콤보로 빠르게 킬각을 잡아야 합니다."],
            tips: ["야스오의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "ekko",
            name: "에코",
            englishName: "Ekko",
            initial: "에",
            accentHex: 0x94313F,
            roles: [.jungle, .mid],
            tier: "3티어",
            baseScore: 50.65,
            tags: [.assassin, .pick, .burst],
            build: CoreBuild(
                keystoneRune: "감전",
                runeTree: "지배 · 정밀",
                coreItems: ["요우무의 유령검", "기회", "세릴다의 원한"],
                boots: "명석함의 아이오니아 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["taliyah": 4.32, "syndra": 3.82, "zed": 3.69, "irelia": 3.61, "hwei": 3.52, "azir": 3.46, "akali": -1.78, "kindred": -1.50, "shaco": -1.46, "briar": -1.16, "hecarim": -1.10, "vi": -0.86],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["에코의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "elise",
            name: "엘리스",
            englishName: "Elise",
            initial: "엘",
            accentHex: 0x94264B,
            roles: [.jungle, .sup],
            tier: "2티어",
            baseScore: 51.15,
            tags: [.assassin, .pick, .burst],
            build: CoreBuild(
                keystoneRune: "감전",
                runeTree: "지배 · 정밀 (승전보 / 최후의 일격)",
                coreItems: ["그림자불꽃", "존야의 모래시계", "세릴다의 원한"],
                boots: "마법사의 신발",
                spells: ["강타", "점멸"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["kindred": 3.17, "zaahen": 2.96, "pantheon": 2.65, "qiyana": 2.50, "sylas": 2.47, "gwen": 2.45, "leona": -5.32, "sejuani": -2.77, "rakan": -2.49, "neeko": -2.14, "wukong": -2.12, "rammus": -1.97],
            synergies: [:],
            specificMatchupNotes: ["graves": "그레이브즈의 Q는 벽에 맞추고, 그의 E는 방어력 스택이 쌓이기 전에 인간 폼으로 접근해 스턴을 걸어 킬각을 잡으세요."],
            tips: ["엘리스의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "wukong",
            name: "오공",
            englishName: "MonkeyKing",
            initial: "오",
            accentHex: 0x943426,
            roles: [.jungle, .top],
            tier: "1티어",
            baseScore: 52.0,
            tags: [.bruiser, .frontline, .engage],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 영감 (마법의 신발 / 우주적 통찰력)",
                coreItems: ["칠흑의 양날 도끼", "갈라진 하늘", "삼위일체"],
                boots: "판금 장화",
                spells: ["점멸", "강타"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["masteryi": 4.96, "rengar": 4.47, "zed": 4.47, "nocturne": 4.09, "jayce": 4.09, "naafiri": 3.92, "tahmkench": -2.72, "malphite": -2.60, "taliyah": -2.30, "zaahen": -2.23, "kayle": -1.87, "chogath": -1.69],
            synergies: [:],
            specificMatchupNotes: ["viego": "오공의 W로 비에고의 Q 직후 패시브를 예측해 접근하고 E로 에어본을 낸 뒤 Q 평타로 체력을 깎아 킬각을 잡아보세요.", "graves": "그레이브즈의 Q는 벽에 맞히면 즉시 폭발하므로 좁은 정글에서 E 방어력 스택을 유지하며 오공의 분신을 피하세요.", "xinzhao": "신 짜오의 Q-W-E 콤보가 오면 분신(W)으로 은신 후 Q로 접근해 E로 에어본을 먼저 끊어내세요. 현월수호(R)를 켜면 삼위일체의 보호막으로 버티며 Q 평타를 섞어 딜러를 묶고 킬각을 잡아보세요."],
            tips: ["오공의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "aurora",
            name: "오로라",
            englishName: "Aurora",
            initial: "오",
            accentHex: 0x943A2D,
            roles: [.mid, .top],
            tier: "2티어",
            baseScore: 51.19,
            tags: [.burst, .assassin, .pick],
            build: CoreBuild(
                keystoneRune: "감전",
                runeTree: "지배 · 마법 (마나순환 팔찌 / 깨달음)",
                coreItems: ["모렐로노미콘", "존야의 모래시계", "라바돈의 죽음모자"],
                boots: "마법사의 신발",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["heimerdinger": 3.76, "renekton": 2.67, "kayle": 2.39, "darius": 2.06, "vladimir": 1.90, "sylas": 1.89, "katarina": -3.85, "swain": -2.20, "zoe": -1.92, "fiora": -1.91, "teemo": -1.69, "gragas": -1.67],
            synergies: [:],
            specificMatchupNotes: ["sylas": "사일러스가 Q를 던질 때 오로라가 W로 은신하고 Q-E-Q2타로 감전을 터뜨리세요."],
            tips: ["오로라의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "ornn",
            name: "오른",
            englishName: "Ornn",
            initial: "오",
            accentHex: 0x942631,
            roles: [.top],
            tier: "1티어",
            baseScore: 51.48,
            tags: [.frontline, .engage],
            build: CoreBuild(
                keystoneRune: "착취의 손아귀",
                runeTree: "결의 · 영감",
                coreItems: ["태양불꽃 방패", "가시 갑옷", "케이닉 루컨"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["chogath": 5.90, "malphite": 3.20, "vayne": 2.59, "volibear": 2.49, "jayce": 2.46, "teemo": 2.38, "singed": -2.93, "olaf": -2.18, "kayle": -1.94, "poppy": -1.70, "yone": -1.54, "fiora": -1.46],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["오른의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "orianna",
            name: "오리아나",
            englishName: "Orianna",
            initial: "오",
            accentHex: 0x945428,
            roles: [.mid],
            tier: "5티어",
            baseScore: 47.68,
            tags: [.burst, .peel],
            build: CoreBuild(
                keystoneRune: "콩콩이 소환",
                runeTree: "마법 · 영감 (비스킷 배달 / 우주적 통찰력)",
                coreItems: ["루덴의 메아리", "대천사의 지팡이", "라바돈의 죽음모자"],
                boots: "마법사의 신발",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["smolder": 2.59, "ryze": 1.67, "malphite": 1.13, "lissandra": 1.06, "mel": 1.04, "galio": 0.97, "xerath": -4.27, "ekko": -3.21, "leblanc": -2.82, "syndra": -2.32, "locke": -2.19, "veigar": -2.17],
            synergies: [:],
            specificMatchupNotes: ["galio": "갈리오의 Q를 미리 받아쳐 라인을 밀어내고 W로 이동 속도를 낮춰 진입을 방해한 뒤 E 보호막으로 한타를 지배하세요.", "aurora": "오로라의 Q-E-Q2타 콤보 시도는 구체(Q)로 미리 미니언 뒤에 배치해 막아내고, E 백스텝 타이밍에 W 보호막으로 반격을 차단하세요. 장막 너머 기습은 R로 파괴해 이니시를 무력화하세요.", "vladimir": "블라디미르의 Q 게이지가 차기 직전에는 Q를 그의 미니언 뒤로 배치해 딜교를 피하세요. W로 무적을 유지하며 R 범위 밖에서 지속적으로 압박하세요.", "annie": "애니의 E가 꺼졌을 때 Q를 미리 배치해 마나를 절약하고, 방화광 3스택일 때 W로 접근해 R로 기절을 연계하세요."],
            tips: ["오리아나의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "olaf",
            name: "올라프",
            englishName: "Olaf",
            initial: "올",
            accentHex: 0xB67B2F,
            roles: [.top, .jungle],
            tier: "3티어",
            baseScore: 50.54,
            tags: [.bruiser, .frontline, .engage],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 영감 (마법의 신발 / 쾌속 접근)",
                coreItems: ["발걸음 분쇄기", "갈라진 하늘", "죽음의 무도"],
                boots: "헤르메스의 발걸음",
                spells: ["유체화", "점멸"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["teemo": 3.58, "kennen": 2.61, "sylas": 2.51, "shen": 2.39, "yasuo": 2.20, "ornn": 2.18, "camille": -2.65, "kayle": -2.39, "vladimir": -2.35, "tryndamere": -2.03, "akali": -2.02, "volibear": -1.77],
            synergies: [:],
            specificMatchupNotes: ["mordekaiser": "모데카이저 궁극기(R) 시전 직후 라그나로크(R)로 해제하고 장기전 맞딜을 이기세요.", "amumu": "붕대 던지기(Q) 2회를 충전해 두고, 점멸이나 이동기를 낭비하게 만든 뒤 두 번째 Q로 확실하게 묶으세요.", "nasus": "나서스의 Q 스택이 20~30일 때 W 보호막을 켜고 역류(Q)로 후방에서 기습을 가하세요. 체력이 반 이하로 떨어지면 패시브 공속과 흡혈이 급증하니 지속적인 딜을 넣으세요.", "urgot": "우르곳의 경멸(E)은 선딜레이가 길어 CC기에 맞아도 돌진이 취소되지 않으므로, E 사용 직전 유체화나 점멸로 접근하세요. 체력이 절반 이하로 떨어졌을 때 W 보호막을 켜고 역류(Q)로 지속 피해를 넣으세요.", "warwick": "워윅의 Q를 길게 눌러 추적할 때 올라프의 W 보호막을 체력이 반 이하일 때 켜 피해를 흡수하세요.", "fiddlesticks": "피들스틱의 W로 더블 캠프링을 시도할 때 역류(Q)로 체력을 깎아주세요.", "skarner": "올라프는 벽 근처에서 W를 켜고 역류(Q)로 스카너를 밀어내고, 미리 뽑아둔 Q 바위로 빠르게 녹이세요."],
            tips: ["올라프의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "yone",
            name: "요네",
            englishName: "Yone",
            initial: "요",
            accentHex: 0x33B7C3,
            roles: [.mid, .top],
            tier: "3티어",
            baseScore: 49.85,
            tags: [.bruiser, .assassin, .pick],
            build: CoreBuild(
                keystoneRune: "치명적 속도",
                runeTree: "정밀 · 결의 (재생의 바람 / 과잉성장)",
                coreItems: ["몰락한 왕의 검", "불멸의 철갑궁", "무한의 대검"],
                boots: "광전사의 군화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["aurelionsol": 7.20, "smolder": 4.26, "yorick": 4.14, "rumble": 3.82, "naafiri": 3.81, "sion": 3.60, "vex": -4.42, "jax": -4.01, "annie": -3.97, "darius": -3.76, "vladimir": -3.55, "lux": -3.54],
            synergies: [:],
            specificMatchupNotes: ["aurelionsol": "아우렐리온 솔의 E 장판 안에서 웨이브를 수급하기 전에 Q로 체력을 깎아두고, Q3타 회오리로 딜을 넣은 뒤 영혼 해방 E으로 진입하세요."],
            tips: ["요네의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "yorick",
            name: "요릭",
            englishName: "Yorick",
            initial: "요",
            accentHex: 0x4F8A94,
            roles: [.top],
            tier: "4티어",
            baseScore: 48.89,
            tags: [.bruiser, .frontline, .engage],
            build: CoreBuild(
                keystoneRune: "착취의 손아귀",
                runeTree: "결의 · 영감 (마법의 신발 / 쾌속 접근)",
                coreItems: ["삼위일체", "거대한 히드라", "망자의 갑옷"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["drmundo": 3.23, "tahmkench": 3.10, "kennen": 3.07, "jayce": 2.84, "vladimir": 2.82, "akali": 1.95, "yone": -4.14, "trundle": -3.53, "gwen": -3.47, "fiora": -3.35, "kayle": -3.24, "volibear": -3.10],
            synergies: [:],
            specificMatchupNotes: ["jayce": "제이스가 Q-E 콤보 시 요릭이 E로 둔화시킨 뒤 W로 가두고 킬을 내세요.", "illaoi": "일라오이의 촉수 2개가 벽 사이에 있을 때 W로 벽을 가두고 E를 맞히세요. R로 점멸을 뺀 뒤 망령으로 역관광을 하세요."],
            tips: ["요릭의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "udyr",
            name: "우디르",
            englishName: "Udyr",
            initial: "우",
            accentHex: 0x338EC5,
            roles: [.jungle, .top],
            tier: "3티어",
            baseScore: 50.56,
            tags: [.bruiser, .frontline, .engage],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 마법 (기민함 / 물 위를 걷는 자)",
                coreItems: ["리안드리의 고통", "망자의 갑옷", "끝없는 절망"],
                boots: "신속의 장화",
                spells: ["강타", "유체화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["jayce": 4.19, "shyvana": 2.66, "zed": 2.64, "karthus": 2.51, "volibear": 1.79, "reksai": 1.71, "naafiri": -2.53, "wukong": -2.15, "evelynn": -1.47, "amumu": -1.37, "elise": -1.26, "vi": -1.00],
            synergies: [:],
            specificMatchupNotes: ["leesin": "리신의 Q를 각성 W로 접근해 슬로우를 걸고 E-Q-평 콤보로 패시브 기력 회복을 끊어 딜로스를 유도하세요.", "amumu": "붕대 던지기(Q) 2회를 충전해 두고, 각성 E로 CC를 무시하고 우디르의 폭딜로 킬각을 잡아보세요."],
            tips: ["우디르의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "urgot",
            name: "우르곳",
            englishName: "Urgot",
            initial: "우",
            accentHex: 0x419D32,
            roles: [.top],
            tier: "3티어",
            baseScore: 50.67,
            tags: [.bruiser, .frontline, .engage],
            build: CoreBuild(
                keystoneRune: "집중 공격",
                runeTree: "정밀 · 결의 (뼈 방패 / 과잉성장)",
                coreItems: ["칠흑의 양날 도끼", "스테락의 도전", "선체파괴자"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["ksante": 3.18, "jax": 3.00, "jayce": 2.44, "volibear": 2.25, "riven": 2.17, "fiora": 2.05, "yasuo": -3.05, "kayle": -2.20, "quinn": -2.01, "sion": -1.85, "teemo": -1.81, "illaoi": -1.65],
            synergies: [:],
            specificMatchupNotes: ["jax": "잭스가 반격(E)을 돌리며 도약(Q)으로 들어올 때 불화의 증오(E)를 타이밍 맞춰 써서 기절 시간을 상쇄하세요."],
            tips: ["우르곳의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "warwick",
            name: "워윅",
            englishName: "Warwick",
            initial: "워",
            accentHex: 0x5E9C54,
            roles: [.top, .jungle],
            tier: "1티어",
            baseScore: 51.66,
            tags: [.bruiser, .frontline, .engage],
            build: CoreBuild(
                keystoneRune: "치명적 속도",
                runeTree: "정밀 · 결의 (재생의 바람 / 소생)",
                coreItems: ["발걸음 분쇄기", "몰락한 왕의 검", "죽음의 무도"],
                boots: "판금 장화",
                spells: ["점멸", "방어막"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["rengar": 4.25, "gwen": 3.15, "ambessa": 3.14, "qiyana": 2.70, "diana": 2.57, "talon": 2.29, "teemo": -3.45, "zac": -3.30, "shaco": -2.92, "kindred": -2.75, "jax": -2.64, "ivern": -2.19],
            synergies: [:],
            specificMatchupNotes: ["irelia": "이렐리아의 4스택 맞딜을 야수의 송곳니(Q)와 흡혈로 이기세요.", "leesin": "리신의 Q를 야수의 송곳니로 접근해 패시브를 발동하고 저지 불가로 슬로우를 무시한 뒤 R로 공포를 확정 적중시키세요.", "diana": "다이애나의 Q로 달빛 표식이 묻은 대상에게 E를 사용해 쿨타임을 초기화하세요.", "reksai": "렉사이의 땅굴 갱킹 시 야수의 송곳니(Q)로 따라붙어 무한의 구속(R)으로 에어본을 강제하세요."],
            tips: ["워윅의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "yunara",
            name: "유나라",
            englishName: "Yunara",
            initial: "유",
            accentHex: 0x5243AE,
            roles: [.adc],
            tier: "4티어",
            baseScore: 49.54,
            tags: [.hypercarry],
            build: CoreBuild(
                keystoneRune: "치명적 속도",
                runeTree: "정밀 · 영감",
                coreItems: ["크라켄 학살자", "유령 무희", "무한의 대검"],
                boots: "광전사의 군화",
                spells: ["점멸", "방어막"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["kalista": 2.78, "kaisa": 2.30, "ezreal": 2.02, "sivir": 1.83, "nilah": 1.35, "smolder": 1.32, "ziggs": -3.88, "hwei": -2.74, "swain": -2.33, "veigar": -2.27, "varus": -1.93, "twitch": -1.62],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["유나라의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "yuumi",
            name: "유미",
            englishName: "Yuumi",
            initial: "유",
            accentHex: 0x4A6AAB,
            roles: [.sup],
            tier: "5티어",
            baseScore: 47.96,
            tags: [.peel, .burst],
            build: CoreBuild(
                keystoneRune: "콩콩이 소환",
                runeTree: "마법 · 정밀 (침착 / 체력차 극복)",
                coreItems: ["불타는 향로", "월석 재생기", "구원"],
                boots: "신발 구매 불필요 (아군 밀착)",
                spells: ["탈진", "회복"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["shaco": 4.37, "ashe": 3.99, "morgana": 3.30, "brand": 2.89, "soraka": 2.49, "xerath": 2.29, "nautilus": -4.95, "leona": -4.57, "thresh": -3.39, "poppy": -3.16, "rakan": -3.14, "rell": -2.33],
            synergies: [:],
            specificMatchupNotes: ["janna": "잔나의 Q는 돌진기 끊기에 쓰이고, E 보호막은 유미의 E와 중첩되지 않으니 보호막이 빠지기 전에 재사용해 원딜의 유지력을 극대화하세요."],
            tips: ["유미의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "irelia",
            name: "이렐리아",
            englishName: "Irelia",
            initial: "이",
            accentHex: 0xA04952,
            roles: [.top, .mid],
            tier: "3티어",
            baseScore: 50.40,
            tags: [.bruiser, .assassin, .pick],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 결의 (재생의 바람 / 과잉성장)",
                coreItems: ["몰락한 왕의 검", "선체파괴자", "죽음의 무도"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["kennen": 4.28, "ambessa": 3.69, "jayce": 3.00, "drmundo": 2.79, "gnar": 2.55, "teemo": 2.52, "jax": -5.15, "sylas": -5.11, "poppy": -4.01, "malphite": -3.85, "velkoz": -3.73, "ekko": -3.61],
            synergies: [:],
            specificMatchupNotes: ["jayce": "3레벨 이후 미니언 Q로 패시브 4스택을 쌓은 뒤 쌍검협무(E)를 적중시켜 한 번에 킬각을 잡으세요.", "ambessa": "암베사의 W 폭딜을 저항의 춤(W)으로 받아내고 패시브 4스택 평타로 압도하세요.", "gnar": "미니 나르의 E는 분노 100% 직전에 사용해 변신 후 이렐리아의 Q 4스택을 끊고, 분노 게이지를 80% 이하로 유지해 킬각을 잡아내세요.", "rumble": "럼블의 Q를 과열 전 맞춰 스택을 깎고, W-E 연계 후 Q-R로 폭딜을 넣어 라인을 밀어내고 로밍을 유리하게 이끌어내세요.", "yorick": "요릭의 무덤을 미리 설치하고 E로 망령을 즉시 도약시켜 폭딜을 넣으세요. W로 요릭을 가두고 1코어 타이밍에 사이드 킬각을 잡아야 합니다.", "kayle": "케일의 6레벨 원거리 전환 시 Q로 견제하고 패시브 스택을 미리 채우세요. 11레벨 화염 파동은 잃은 체력 비례 피해가 있으니 체력이 낮을 때는 맞딜을 피하세요.", "kennen": "케넨의 Q 평타 5타 표식이 장전된 상태에서 미니언 막타를 Q로 먹으며 패시브 4스택을 채우고, 상대가 나올 때 평-W-Q 콤보로 감전과 기절을 연계하세요. 한타에서는 케넨의 R 시전 후 점멸-로켓 벨트-날카로운 소용돌이(R)-W 광역 기절로 케넨을 삭제하세요.", "quinn": "이렐리아는 Q 4스택 후 W-E-Q 콤보로 거리를 좁히고, 퀸의 6레벨 로밍 타이밍에 탑 웨이브를 밀어 미드·바텀의 수적 우위를 확보하세요.", "akshan": "이렐리아는 1레벨부터 Q로 미니언 막타를 먹으며 패시브 4스택을 빠르게 채우고, 아크샨이 2연타 평타를 노릴 때 E로 거리를 좁혀 딜교를 하세요."],
            tips: ["이렐리아의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "evelynn",
            name: "이블린",
            englishName: "Evelynn",
            initial: "이",
            accentHex: 0x664994,
            roles: [.jungle],
            tier: "3티어",
            baseScore: 50.33,
            tags: [.assassin, .pick, .burst],
            build: CoreBuild(
                keystoneRune: "감전",
                runeTree: "지배 · 정밀",
                coreItems: ["요우무의 유령검", "기회", "세릴다의 원한"],
                boots: "명석함의 아이오니아 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["qiyana": 3.49, "diana": 2.91, "masteryi": 2.43, "graves": 2.29, "zed": 2.20, "zaahen": 1.88, "reksai": -3.89, "nunu": -2.86, "rengar": -2.41, "elise": -2.03, "maokai": -1.86, "skarner": -1.75],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["이블린의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "ezreal",
            name: "이즈리얼",
            englishName: "Ezreal",
            initial: "이",
            accentHex: 0xA26F51,
            roles: [.adc],
            tier: "1티어",
            baseScore: 52.0,
            tags: [.hypercarry, .burst],
            build: CoreBuild(
                keystoneRune: "집중 공격",
                runeTree: "정밀 · 영감 (마법의 신발 / 비스킷 배달)",
                coreItems: ["강철의 솔라리 펜던트", "세릴다의 원한", "종말의 겨울"],
                boots: "명석함의 아이오니아 장화",
                spells: ["점멸", "방어막"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["swain": -5.45, "yasuo": -5.21, "zeri": -4.19, "hwei": -4.15, "kalista": -4.10, "kaisa": -3.98],
            synergies: [:],
            specificMatchupNotes: ["xayah": "자야 Q 깃털을 W로 끊고 E로 모을 때 Q를 맞춰 딜교를 유리하게 이끌며, R 직후 Q를 꽂아 역속박을 노리세요.", "ashe": "애쉬 W를 Q로 미리 끊고 긴 사거리로 평타 견제를 받아치며, E로 동선 체크 후 점멸+Q로 킬각을 잡아보세요.", "draven": "드레이븐의 Q 평타 후 도끼가 떨어지는 타이밍에 맞춰 W(E)로 거리를 벌리면 도끼를 맞지 않고 안전하게 평타를 칠 수 있습니다. 비켜서(E)로 돌진할 때 Q로 미리 견제해 킬각을 노리세요.", "kogmaw": "코그모의 W가 꺼졌을 때 Q를 맞히고 평타를 섞어 맞딜을 하세요. W 쿨타임이 돌아오면 다시 공격적으로 포지션을 잡으세요.", "ziggs": "직스의 Q는 이즈리얼의 Q로 끊고, W는 포탑 철거용으로 사용하세요."],
            tips: ["이즈리얼의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "illaoi",
            name: "일라오이",
            englishName: "Illaoi",
            initial: "일",
            accentHex: 0x946728,
            roles: [.top],
            tier: "3티어",
            baseScore: 50.16,
            tags: [.bruiser, .frontline, .engage],
            build: CoreBuild(
                keystoneRune: "착취의 손아귀",
                runeTree: "결의 · 정밀 (침착 / 최후의 저항)",
                coreItems: ["얼어붙은 건틀릿", "스테락의 도전", "칠흑의 양날 도끼"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["jax": 4.77, "drmundo": 3.60, "tahmkench": 2.89, "volibear": 2.69, "shen": 2.51, "renekton": 2.46, "teemo": -5.47, "mordekaiser": -4.62, "kayle": -3.30, "gwen": -3.21, "garen": -2.84, "kennen": -2.65],
            synergies: [:],
            specificMatchupNotes: ["sett": "3레벨 이후 세트가 들어오는 타이밍에 영혼의 시험(E)을 적중시키고, 궁극기(R)로 맞받아치세요."],
            tips: ["일라오이의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "jarvaniv",
            name: "자르반 4세",
            englishName: "JarvanIV",
            initial: "자",
            accentHex: 0x945126,
            roles: [.jungle],
            tier: "3티어",
            baseScore: 50.34,
            tags: [.bruiser, .frontline, .engage],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 영감 (마법의 신발 / 우주적 통찰력)",
                coreItems: ["칠흑의 양날 도끼", "갈라진 하늘", "수호 천사"],
                boots: "판금 장화",
                spells: ["점멸", "강타"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["qiyana": 2.72, "ivern": 2.19, "jax": 2.01, "ambessa": 1.99, "amumu": 1.34, "maokai": 1.31, "viego": -2.50, "gwen": -2.36, "zaahen": -2.04, "zyra": -1.82, "kindred": -1.76, "wukong": -1.57],
            synergies: [:],
            specificMatchupNotes: ["vi": "바이의 Q-평-E 콤보를 E-Q 깃창으로 끊고, 6레벨 이후 점멸-Q-R로 핵심 딜러를 물어 킬각을 잡아보세요."],
            tips: ["자르반 4세의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "xayah",
            name: "자야",
            englishName: "Xayah",
            initial: "자",
            accentHex: 0x942652,
            roles: [.adc],
            tier: "1티어",
            baseScore: 51.41,
            tags: [.hypercarry],
            build: CoreBuild(
                keystoneRune: "치명적 속도",
                runeTree: "정밀 · 영감 (마법의 신발 / 비스킷 배달)",
                coreItems: ["정수 약탈자", "나보리 명멸검", "무한의 대검"],
                boots: "광전사의 군화",
                spells: ["점멸", "방어막"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["nilah": 3.33, "kaisa": 2.44, "samira": 2.41, "kalista": 2.30, "ezreal": 2.18, "yasuo": 1.33, "swain": -3.88, "ashe": -1.47, "hwei": -1.02, "smolder": -0.78, "jinx": -0.67, "missfortune": -0.62],
            synergies: [:],
            specificMatchupNotes: ["nilah": "닐라의 패시브로 인한 선 레벨업 타이밍을 노려 2레벨·6레벨에 깃털을 미리 깔아두세요."],
            tips: ["자야의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "zyra",
            name: "자이라",
            englishName: "Zyra",
            initial: "자",
            accentHex: 0x942D3B,
            roles: [.sup, .jungle],
            tier: "3티어",
            baseScore: 50.43,
            tags: [.burst, .peel],
            build: CoreBuild(
                keystoneRune: "신비로운 유성",
                runeTree: "마법 · 지배 (피의 맛 / 끈질긴 사냥꾼)",
                coreItems: ["리안드리의 고통", "라일라이의 수정홀", "공허의 지팡이"],
                boots: "마법사의 신발",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["swain": 4.37, "nidalee": 4.20, "naafiri": 3.53, "ambessa": 2.78, "leesin": 2.63, "graves": 2.41, "diana": -2.72, "shyvana": -2.22, "zac": -2.13, "yuumi": -2.10, "gwen": -1.97, "leona": -1.76],
            synergies: [:],
            specificMatchupNotes: ["thresh": "쓰레쉬 Q가 오면 E로 속박을 걸고 점화+유성으로 킬을 내세요."],
            tips: ["자이라의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "zac",
            name: "자크",
            englishName: "Zac",
            initial: "자",
            accentHex: 0x379426,
            roles: [.jungle, .top, .sup],
            tier: "2티어",
            baseScore: 51.08,
            tags: [.frontline, .engage, .bruiser],
            build: CoreBuild(
                keystoneRune: "착취의 손아귀",
                runeTree: "결의 · 영감",
                coreItems: ["태양불꽃 방패", "가시 갑옷", "케이닉 루컨"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["jayce": 3.55, "warwick": 3.30, "sejuani": 2.64, "skarner": 2.57, "qiyana": 2.54, "drmundo": 2.47, "lillia": -3.44, "zaahen": -2.17, "reksai": -2.05, "diana": -1.75, "briar": -1.44, "hecarim": -1.39],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["자크의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "zaahen",
            name: "자헨",
            englishName: "Zaahen",
            initial: "자",
            accentHex: 0x944E46,
            roles: [.top, .jungle],
            tier: "2티어",
            baseScore: 50.85,
            tags: [.bruiser],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 결의 (뼈 방패 / 과잉성장)",
                coreItems: ["칠흑의 양날 도끼", "죽음의 무도", "갈라진 하늘"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["nasus": 3.39, "talon": 3.01, "briar": 2.96, "qiyana": 2.80, "leesin": 2.78, "riven": 2.53, "teemo": -5.19, "elise": -2.96, "kayle": -2.53, "shaco": -2.34, "akali": -2.27, "khazix": -2.23],
            synergies: [:],
            specificMatchupNotes: ["sion": "사이온의 E로 미니언을 밀어 방어력 감소와 슬로우를 걸 때 즉시 Q를 차징해 딜교를 이기세요. 부쉬에서 풀차지 Q를 노려 한타 광역 에어본과 킬각을 만드세요."],
            tips: ["자헨의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "janna",
            name: "잔나",
            englishName: "Janna",
            initial: "잔",
            accentHex: 0x3C7294,
            roles: [.sup],
            tier: "2티어",
            baseScore: 51.23,
            tags: [.peel, .burst],
            build: CoreBuild(
                keystoneRune: "콩콩이 소환",
                runeTree: "마법 · 결의 (소생 / 뼈 방패)",
                coreItems: ["꿈 생성기", "월석 재생기", "구원"],
                boots: "신속의 장화",
                spells: ["점멸", "회복"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["neeko": 3.79, "pantheon": 3.69, "swain": 2.42, "alistar": 2.31, "shaco": 2.30, "xerath": 2.00, "milio": -1.50, "lulu": -1.43, "thresh": -1.10, "blitzcrank": -0.95, "nami": -0.67, "pyke": -0.53],
            synergies: [:],
            specificMatchupNotes: ["alistar": "잔나의 Q로 알리스타의 WQ를 끊고, R 사용 시 보호막으로 아군을 보호하세요. 6레벨 포탑 다이브 시 미리 포지션을 잡아두세요.", "rell": "렐의 Q로 보호막을 파괴하려 할 때 잔나의 E로 보호막을 유지한 채 Q1타로 돌진을 끊고 역공을 가하세요."],
            tips: ["잔나의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "jax",
            name: "잭스",
            englishName: "Jax",
            initial: "잭",
            accentHex: 0x475394,
            roles: [.top, .jungle],
            tier: "4티어",
            baseScore: 49.09,
            tags: [.bruiser],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 결의 (뼈 방패 / 과잉성장)",
                coreItems: ["삼위일체", "갈라진 하늘", "쇼진의 창"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["volibear": 5.35, "irelia": 5.15, "yone": 4.01, "trundle": 3.94, "warwick": 2.64, "yasuo": 2.30, "illaoi": -4.77, "garen": -4.54, "singed": -3.76, "chogath": -3.60, "drmundo": -3.47, "akali": -3.13],
            synergies: [:],
            specificMatchupNotes: ["camille": "잭스는 카밀의 강화 Q2타를 반격(E)으로 씹고, W로 견제할 때 Q로 압도하세요.", "fiora": "잭스는 피오라의 반격(E) 타이밍을 비틀어 응수(W) 심리전을 이기세요.", "irelia": "이렐리아가 칼날 쇄도(Q)로 들어오면 잭스가 반격(E)을 켜고 광역 기절로 역관광하세요.", "volibear": "볼리베어의 Q나 W가 터지기 전에 잭스의 Q로 기절을 걸어 평-W-착취로 딜을 넣고, R 시전 중엔 반격으로 거리를 유지하세요.", "zaahen": "자헨의 Q(W)를 E로 씹으며 착취 스택을 빠르게 쌓고, 1~2코어 타이밍에 패시브가 쌓이기 전에 강제 이니시로 킬각을 잡아야 합니다.", "kayle": "케일의 6레벨 원거리 전환을 노려 잭스의 Q-W-착취 콤보로 짧은 딜교를 하세요. 11레벨 광역 화염 파동은 반격(E)으로 무효화하고 각성 상태에서는 거리를 유지하며 평캔으로 딜을 넣으세요.", "tryndamere": "트린다미어의 1~2레벨 분노 게이지를 예상하고 Q-W-착취로 딜교를 하며 미니언을 쳐 분노를 소모시키세요. 반격(E)으로 핵심 평타 딜을 씹고 불사의 분노(R) 중 존야로 폭딜을 버텨내세요.", "trundle": "트런들의 1레벨 Q로 공격력이 감소해도 잭스의 Q-W-착취 콤보로 초반 딜교를 강하게 가져가세요.", "kled": "클레드가 버럭!(W)을 찍기 전에는 내 Q-W-착취로 짧게 딜교를 하며 체력을 관리하세요."],
            tips: ["잭스의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "zed",
            name: "제드",
            englishName: "Zed",
            initial: "제",
            accentHex: 0x943426,
            roles: [.mid, .jungle],
            tier: "4티어",
            baseScore: 49.32,
            tags: [.assassin, .pick],
            build: CoreBuild(
                keystoneRune: "감전",
                runeTree: "지배 · 정밀 (침착 / 최후의 일격)",
                coreItems: ["벼락폭풍검", "세릴다의 원한", "존야의 모래시계"],
                boots: "명석함의 아이오니아 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["taliyah": 4.08, "kassadin": 3.47, "smolder": 2.88, "galio": 1.90, "ryze": 1.86, "veigar": 1.67, "masteryi": -4.56, "wukong": -4.47, "sejuani": -4.16, "xerath": -3.93, "ekko": -3.69, "shyvana": -3.59],
            synergies: [:],
            specificMatchupNotes: ["orianna": "오리아나 Q 구체를 피하고 W로 접근해 감전+궁으로 킬을 노리세요.", "vi": "바이의 Q-평-E를 W-E-Q 감전으로 체력을 깎아두고 6레벨 이후 점멸-Q-R을 살아있는 그림자로 역관광시키세요.", "jarvaniv": "자르반의 2~3레벨 E-Q 깃창 콤보를 Q로 끊고, W-E-Q 감전 콤보로 체력을 깎아둔 뒤 점멸로 도주하거나 역공하세요.", "elise": "엘리스의 3레벨 E 타이밍을 노려 W-E-Q 콤보로 감전을 터뜨리고 체력을 깎아두세요. 인간 폼 고치(E)를 맞히기 전에 가까이 붙은 뒤 맞춰 적중률을 높이고 킬각을 잡아보세요.", "xinzhao": "신 짜오의 풍전참뢰(W)를 살아있는 그림자(W)로 피하고, 현월수호(R)가 끝나는 타이밍에 점화와 궁극기로 마무리하세요.", "nocturne": "녹턴의 Q로 CC기를 막기 전에 W로 거리를 좁히고 E로 체력을 깎아둔 뒤, 궁(R) 타이밍을 노려 감전 콤보로 마무리하세요. 녹턴의 R 사용 직후 W가 빠졌을 때를 노려 1대1로 이기세요.", "kindred": "킨드레드의 Q 4스택은 사거리가 길어지니 갱킹 시 Q를 맞춰 3스택만 쌓고 W-E-Q 콤보로 감전을 터뜨려 체력을 깎아두세요. R 지속시간이 끝나기 직전 E 3타가 터지도록 타이밍을 맞추면 킬각을 잡기 쉽습니다.", "wukong": "오공의 W 분신이 얇은 벽을 넘을 수 있어 갱킹 시 시야 회피에 주의하세요. Q-E-W 콤보로 감전을 터뜨린 후, 분신이 빠진 틈을 타 평타와 R로 마무리하세요. 첫 에어본 후 Q 평타를 섞고 두 번째 에어본으로 묶는 타이밍을 노리세요.", "hwei": "흐웨이의 QE로 웨이브가 밀리면 W-E-Q 콤보로 감전을 터뜨려 체력을 깎고, EE로 모은 미니언 폭발 딜을 R로 마무리해 킬각을 잡아요. WE를 켠 라인 클리어 시 W를 즉시 사용해 숨은 적을 노리세요.", "vex": "벡스의 Q로 공포 게이지를 채운 후 W-E-Q 감전 콤보로 체력을 깎아두세요. 공포 스택이 쌓인 상태에서 R2타-W-Q-E 폭딜로 킬각을 잡아야 합니다.", "cassiopeia": "카시오페아의 W는 제드의 진입을 차단합니다. W가 빠진 틈을 타 Q-E-R로 체력을 깎고, 점멸로 접근해 감전을 터뜨리세요.", "ekko": "에코의 Q는 시야 밖에서 미리 예측해 W-E-Q 콤보로 감전을 터뜨리세요. R은 패시브가 켜진 상태에서 맞춰야 하며, W로 빠르게 접근하고 후퇴하세요.", "kayn": "케인의 Q로 제드를 추적할 때는 살아있는 그림자(W)를 미리 설치한 뒤 E로 벽을 통과하세요. 그림자 암살자 변신 후 Q-R로 체력을 깎고, 그림자(W)가 빠지는 순간을 노려 감전으로 마무리하세요.", "fizz": "피즈의 Q-평-W 감전을 W-E-Q로 받아치고, 살아있는 그림자(W)가 빠진 후 Q로 미니언을 타고 들어가 R을 섞으며 변칙 각을 노리세요.", "mel": "멜의 W는 제드의 Q-E를 되받아치니 거리를 충분히 확보한 뒤 W를 사용하세요. 패시브 스택 3~4개가 쌓이면 Q로 꾸준히 스택을 쌓아두세요.", "locke": "로크의 Q는 초반 체력 손실을 최소화하세요. 3레벨과 6레벨에 W-E-Q로 감전을 터뜨려 체력을 깎고, 살아있는 그림자(W) 쿨타임에 갱킹을 시도하세요.", "naafiri": "Q 1타를 맞히고 즉시 W-E-Q 콤보로 감전을 터뜨려 체력을 깎아두고, 다르킨의 단검 2타 전에 포지션을 제압하세요.", "kassadin": "카사딘의 Q를 맞기 전에 W-E-Q 콤보로 감전을 터뜨려 체력을 깎아두고, 균열 이동(R) 사용 시 틈을 노려 진입하세요.", "xerath": "제라스의 Q가 오면 살아있는 그림자(W)로 접근해 감전을 터뜨리고 W-E-Q 콤보로 체력을 깎으세요. 슬로우가 걸리면 W로 접근해 마무리하세요.", "warwick": "워윅의 Q를 맞기 전에 W로 거리를 좁히고 E를 켜 피해를 최소화한 뒤 Q-E 콤보로 감전을 터뜨리세요.", "hecarim": "헤카림의 Q 회오리 베기 3스택이 유지된 상태에서 교전 시 제드는 W-E로 감전 콤보를 터뜨리세요.", "fiddlesticks": "피들스틱의 Q는 시야 밖에서 사용하므로 W로 접근해 감전을 터뜨려 체력을 깎아두세요.", "diana": "다이애나의 Q를 맞힌 후 W-E-Q 콤보로 체력을 최대한 깎아두세요.", "rengar": "렝가의 Q 3스택을 확인한 후 W-E-Q 콤보로 체력을 깎아두세요.", "zac": "자크의 Q 1타를 맞춘 후 W로 거리를 좁히고 2타를 유도하세요.", "nunu": "누누의 Q+W로 체력을 깎은 후 제드의 접근을 포착하세요.", "rammus": "람머스의 Q로 부딪힌 후 W-E로 여진+가시 갑옷 반사 피해를 받아내세요.", "udyr": "우디르의 R 슬로우를 활용해 살아있는 그림자(W)로 거리를 유지하며 Q-E-W 콤보로 체력을 깎아두세요.", "ivern": "제드는 3레벨 전에 Q로 CS를 챙기고 W-E-Q 콤보로 체력을 깎아둔 뒤 다이지를 먼저 제거하세요.", "belveth": "벨베스의 3분 변신 타이밍을 노려 Q-W-E 콤보로 감전을 터뜨리고 지속적인 추격을 이어가세요.", "briar": "브라이어의 Q 방어력 감소와 E 광분 해제 효과를 고려해 W로 거리를 좁히고 Q-E 콤보로 체력을 깎아두세요.", "reksai": "렉사이의 3레벨 갱킹은 땅굴로 와드를 우회하고, 제드는 W-E-Q 콤보로 체력을 깎아 킬각을 잡아야 합니다.", "skarner": "스카너의 Q 바위를 미리 뽑아두고, 제드는 이쉬탈(E)로 벽에 밀어넣을 때 W로 즉발 감전을 터뜨리고 도주하세요.", "shyvana": "쉬바나의 Q로 접근할 때 W를 활용해 거리를 유지하고, 분노 100을 채운 후 갱킹을 시도하세요."],
            tips: ["제드의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "xerath",
            name: "제라스",
            englishName: "Xerath",
            initial: "제",
            accentHex: 0x32419E,
            roles: [.sup, .mid],
            tier: "5티어",
            baseScore: 48.45,
            tags: [.burst, .peel],
            build: CoreBuild(
                keystoneRune: "신비로운 유성",
                runeTree: "마법 · 영감 (비스킷 배달 / 우주적 통찰력)",
                coreItems: ["루덴의 메아리", "지평선의 초점", "그림자불꽃"],
                boots: "마법사의 신발",
                spells: ["점멸", "방어막"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["azir": 4.85, "veigar": 4.49, "mel": 4.48, "malzahar": 4.36, "orianna": 4.27, "viktor": 3.94, "zilean": -3.21, "karma": -3.03, "fizz": -2.71, "bard": -2.39, "ekko": -2.35, "yuumi": -2.29],
            synergies: [:],
            specificMatchupNotes: ["azir": "아지르의 W로 패시브 마나를 수급하고 Q 견제 타이밍을 노리며, 슈퍼 토스 시 파멸의 눈으로 슬로우를 걸고 충격 구체로 마무리하세요.", "taric": "제라스가 Q를 맞기 전에 비전 파동(Q)으로 거리를 좁히세요. 패시브 평타를 유도한 뒤 황홀한 강타(E)로 기절을 연계해 킬각을 잡으세요.", "anivia": "애니비아가 R을 사용한 직후 W로 슬로우를 맞추고 Q-E 콤보로 포킹을 시도하세요. 애니비아가 W 벽을 넘으려 할 때는 E로 동상을 묻히고 Q-R로 마무리하세요.", "neeko": "니코의 칭칭 올가미 E는 미니언을 관통하면 커지므로 미니언 사이로 Q를 날려 패시브를 먼저 터뜨리고 E를 유도하세요.", "zyra": "자이라의 Q나 E 직후 W를 발사해 슬로우와 식물 공격을 동시에 맞히고, 오브젝트 앞에서는 패시브 씨앗을 미리 깔아두세요."],
            tips: ["제라스의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "zeri",
            name: "제리",
            englishName: "Zeri",
            initial: "제",
            accentHex: 0xA3AD55,
            roles: [.adc],
            tier: "2티어",
            baseScore: 51.27,
            tags: [.hypercarry],
            build: CoreBuild(
                keystoneRune: "치명적 속도",
                runeTree: "정밀 · 영감",
                coreItems: ["크라켄 학살자", "유령 무희", "무한의 대검"],
                boots: "광전사의 군화",
                spells: ["점멸", "방어막"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["ezreal": 4.19, "sivir": 2.78, "missfortune": 2.58, "varus": 1.63, "smolder": 1.25, "kaisa": 1.11, "veigar": -3.91, "draven": -2.18, "kogmaw": -1.57, "tristana": -1.53, "kalista": -0.89, "jinx": -0.77],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["제리의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "jayce",
            name: "제이스",
            englishName: "Jayce",
            initial: "제",
            accentHex: 0x94483A,
            roles: [.top, .mid],
            tier: "5티어",
            baseScore: 47.78,
            tags: [.bruiser, .hypercarry],
            build: CoreBuild(
                keystoneRune: "신비로운 유성",
                runeTree: "마법 · 영감 (비스킷 배달 / 우주적 통찰력)",
                coreItems: ["월식", "마나무네", "세릴다의 원한"],
                boots: "신속의 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["vayne": 3.04, "darius": 2.56, "singed": 2.49, "akali": 2.16, "riven": 2.12, "aatrox": 1.76, "udyr": -4.19, "talon": -4.15, "wukong": -4.09, "malphite": -3.78, "drmundo": -3.74, "reksai": -3.56],
            synergies: [:],
            specificMatchupNotes: ["sett": "1~5레벨에 캐논 폼 Q-E 포킹으로 체력을 깎고, 세트가 접근하면 해머 폼 천둥 강타(E)로 밀쳐내세요.", "gangplank": "갱플랭크의 E 화약통을 미리 감지하고 Q로 안전하게 포킹하세요. 6레벨 이후 포탄 세례(R) 시 E 가속 관문으로 빠르게 합류해 패시브 골드로 우위를 점하세요."],
            tips: ["제이스의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "zoe",
            name: "조이",
            englishName: "Zoe",
            initial: "조",
            accentHex: 0xB84F5B,
            roles: [.mid],
            tier: "2티어",
            baseScore: 50.69,
            tags: [.burst],
            build: CoreBuild(
                keystoneRune: "신비로운 유성",
                runeTree: "마법 · 영감",
                coreItems: ["루덴의 메아리", "그림자불꽃", "라바돈의 죽음모자"],
                boots: "마법사의 신발",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["velkoz": 4.33, "syndra": 2.31, "seraphine": 2.08, "aurora": 1.92, "akali": 1.86, "pantheon": 1.84, "malzahar": -4.06, "kassadin": -3.07, "ekko": -2.31, "katarina": -2.28, "akshan": -2.03, "karma": -2.02],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["조이의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "ziggs",
            name: "직스",
            englishName: "Ziggs",
            initial: "직",
            accentHex: 0x943829,
            roles: [.adc, .mid],
            tier: "2티어",
            baseScore: 51.16,
            tags: [.burst],
            build: CoreBuild(
                keystoneRune: "신비로운 유성",
                runeTree: "마법 · 영감 (비스킷 배달 / 우주적 통찰력)",
                coreItems: ["루덴의 메아리", "라일라이의 수정홀", "라바돈의 죽음모자"],
                boots: "마법사의 신발",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["yunara": 3.88, "caitlyn": 2.66, "galio": 2.47, "irelia": 2.33, "missfortune": 2.24, "ashe": 1.88, "locke": -2.02, "yasuo": -2.00, "vladimir": -1.94, "xerath": -1.94, "diana": -1.91, "ahri": -1.89],
            synergies: [:],
            specificMatchupNotes: ["jinx": "징크스의 Q 견제 시 직스 Q로 사거리 우위를 점하고 W로 회피하세요.", "caitlyn": "케이틀린의 W 덫+헤드샷 콤보를 받기 전에 E-Q-E로 거리를 좁히고, 핵폭발(R)로 포탑 주변 덫을 제거한 뒤 한방에 킬각을 잡아보세요."],
            tips: ["직스의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "jhin",
            name: "진",
            englishName: "Jhin",
            initial: "진",
            accentHex: 0x942652,
            roles: [.adc],
            tier: "3티어",
            baseScore: 50.09,
            tags: [.hypercarry, .burst],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 마법 (기민함 / 폭풍의 결집)",
                coreItems: ["징수의 총", "고속 연사포", "무한의 대검"],
                boots: "신속의 장화",
                spells: ["점멸", "방어막"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["ezreal": 3.54, "caitlyn": 1.39, "corki": 1.07, "lucian": 0.79, "missfortune": 0.68, "ashe": 0.51, "swain": -3.88, "kaisa": -2.17, "yasuo": -1.67, "hwei": -1.54, "veigar": -1.13, "vayne": -1.13],
            synergies: [:],
            specificMatchupNotes: ["caitlyn": "케이틀린의 긴 사거리를 활용한 라인 푸시와 W 덫을 미리 예측해 E-헤드샷으로 끊고, 서포터의 CC 연계 시 살상연희(W)로 속박 후 폭딜을 꽂아 킬각을 잡아보세요.", "ashe": "애쉬 W 견제는 Q로 제거하고, 긴 사거리 평타는 살상연희(W)로 끊으며, E 빠졌을 때 진으로 포킹하며 킬각을 잡아보세요.", "corki": "코르키의 개틀링 건 E을 켜기 전에 W 살상연희로 속박을 걸어 딜교를 방해하고, Q로 미니언을 정리하며 삼위일체 타이밍을 앞당기세요."],
            tips: ["진의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "zilean",
            name: "질리언",
            englishName: "Zilean",
            initial: "질",
            accentHex: 0x3E7494,
            roles: [.sup, .mid],
            tier: "1티어",
            baseScore: 51.56,
            tags: [.peel, .burst],
            build: CoreBuild(
                keystoneRune: "콩콩이 소환",
                runeTree: "마법 · 영감 (비스킷 배달 / 우주적 통찰력)",
                coreItems: ["천상의 이의", "존야의 모래시계", "슈렐리아의 군가"],
                boots: "명석함의 아이오니아 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["maokai": 3.23, "xerath": 3.21, "braum": 2.78, "renata": 2.60, "ashe": 2.44, "brand": 2.34, "sylas": -1.96, "sona": -1.44, "nami": -1.16, "shaco": -1.13, "pyke": -0.64, "thresh": -0.46],
            synergies: [:],
            specificMatchupNotes: ["zed": "제드가 그림자(W)로 들어오면 질리언이 존야로 궁을 피하고 Q-W-Q 콤보로 역킬을 노리세요."],
            tips: ["질리언의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "jinx",
            name: "징크스",
            englishName: "Jinx",
            initial: "징",
            accentHex: 0x9C288C,
            roles: [.adc],
            tier: "2티어",
            baseScore: 50.85,
            tags: [.hypercarry],
            build: CoreBuild(
                keystoneRune: "치명적 속도",
                runeTree: "정밀 · 영감 (마법의 신발 / 비스킷 배달)",
                coreItems: ["윤 탈 야생화살", "루난의 허리케인", "무한의 대검"],
                boots: "광전사의 군화",
                spells: ["점멸", "방어막"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["samira": 3.54, "nilah": 1.82, "ezreal": 1.51, "kalista": 1.16, "sivir": 1.11, "kaisa": 1.07, "hwei": -3.82, "swain": -3.18, "twitch": -1.86, "veigar": -1.49, "kogmaw": -0.73, "yasuo": -0.62],
            synergies: [:],
            specificMatchupNotes: ["lucian": "루시안 Q를 로켓으로 끊고 E로 후퇴를 차단한 뒤, 패시브 2연타로 E 쿨감을 활용해 킬각을 잡아보세요.", "xayah": "자야 Q 깃털을 E로 당기며 로켓(Q)을 맞추고, R 빠진 틈을 타 E 덫으로 킬각을 잡아보세요.", "varus": "바루스의 W 역병 중첩을 로켓(Q)으로 먼저 맞춰 제거하고, E를 상대 돌진 경로에 미리 설치해 생존과 킬 캐치를 노리세요. 상대가 W 중첩을 쌓기 전에 로켓(Q)으로 지속 딜을 넣으세요.", "missfortune": "미스 포츈의 Q는 미니언 뒤에 숨은 적에게 튕기면 치명타가 터지므로, 평타로 미니언을 정리한 후 Q를 날려 딜교를 이기세요. E를 상대 돌진 경로에 미리 설치해 생존과 킬 캐치를 노리세요.", "draven": "드레이븐의 도끼(Q)가 떨어지기 직전 로켓(Q)으로 거리를 좁히며 평타를 2~3대 맞추고 뒤로 빠져 도끼를 낭비하게 하세요. 비켜서(E)로 돌진할 때 와작와작 뻥!(E)을 미리 깔아 반격 기회를 잡으세요.", "aphelios": "아펠리오스의 반월검(흰) 탄약이 준비된 타이밍에 로켓(Q)으로 체력 60% 이하로 깎아내면 반월검의 근접 딜을 피할 수 있습니다. 와작와작 뻥!(E)을 미리 깔아 돌진 경로를 차단하고 킬 캐치를 노리세요.", "zeri": "제리의 W 레이저는 치명타가 적용돼 포킹이 강하지만, 징크스는 로켓(Q)으로 사거리 우위를 점하고 미니건으로 공속을 유지해 라인전을 이기세요. E 돌진은 와작와작 뻥!(E)으로 미리 포지션을 잡거나 CC 연계로 끊어내 킬각을 잡아야 합니다.", "samira": "사미라의 Q(플레이메이커)가 빠졌을 때 로켓(Q)으로 빠르게 진입해 미니건으로 공속을 유지하며 평-E-평 콤보로 킬각을 잡아보세요. 사미라가 W(원형 검무)로 돌진할 때 미리 와작와작 뻥!(E)을 깔아 생존과 킬 캐치를 노리세요.", "yunara": "유나라의 Q 강화 상태를 노리고 징크스의 로켓(Q)이 닿기 전에 E로 추노를 차단하세요. E를 미리 깔아 킬각을 잡아야 합니다.", "kalista": "칼리스타의 Q로 창을 꽂은 미니언을 징크스의 E로 함께 처치해 창의 쿨타임을 초기화하고, E가 발동된 상태에서 로켓(Q)을 명중시키세요.", "smolder": "스몰더의 Q 25스택 이후에는 원거리 미니언 3마리를 미리 체력을 깎아 한 번의 Q로 225스택을 빠르게 채우세요.", "nilah": "닐라의 패시브로 인한 선 레벨업과 승리의 장막(W) 회피를 예상해 징크스의 로켓(Q)으로 접근을 차단하세요.", "kogmaw": "코그모의 W가 꺼졌을 때 로켓 Q로 맞히고, 부식성 침 Q이 빠졌을 때 와작와작 뻥! E으로 킬각을 노리세요.", "twitch": "트위치의 Q 은신 타이밍을 노려 로켓(Q)으로 선제 공격을 하고, E와 R로 깜짝 킬을 노리세요."],
            tips: ["징크스의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "chogath",
            name: "초가스",
            englishName: "Chogath",
            initial: "초",
            accentHex: 0x94264C,
            roles: [.top, .mid],
            tier: "3티어",
            baseScore: 50.50,
            tags: [.frontline, .engage, .burst],
            build: CoreBuild(
                keystoneRune: "착취의 손아귀",
                runeTree: "결의 · 영감 (비스킷 배달 / 쾌속 접근)",
                coreItems: ["강철심장", "정령의 형상", "끝없는 절망"],
                boots: "신속의 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["qiyana": 4.40, "malphite": 4.31, "jax": 3.60, "riven": 3.33, "zed": 3.21, "talon": 3.00, "ornn": -5.90, "mordekaiser": -3.43, "drmundo": -3.41, "swain": -2.72, "aatrox": -2.62, "anivia": -2.58],
            synergies: [:],
            specificMatchupNotes: ["akali": "아칼리가 황혼의 장막(W)으로 은신하면 장막 중앙에 파열(Q)을 깔고, 흉포한 울부짖음(W) 침묵으로 돌진을 막으세요."],
            tips: ["초가스의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "karma",
            name: "카르마",
            englishName: "Karma",
            initial: "카",
            accentHex: 0x32C2A7,
            roles: [.sup, .mid],
            tier: "5티어",
            baseScore: 48.53,
            tags: [.burst, .peel],
            build: CoreBuild(
                keystoneRune: "신비로운 유성",
                runeTree: "마법 · 결의 (소생 / 뼈 방패)",
                coreItems: ["꿈 생성기", "헬리아의 메아리", "미카엘의 축복"],
                boots: "신속의 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["ashe": 3.76, "hwei": 3.26, "xerath": 3.03, "swain": 2.81, "shen": 2.35, "brand": 2.10, "blitzcrank": -2.73, "maokai": -2.69, "nautilus": -2.65, "rakan": -2.26, "galio": -2.09, "braum": -2.01],
            synergies: [:],
            specificMatchupNotes: ["thresh": "쓰레쉬 E 슬로우 시 카르마 E 실드로 사형 선고(Q)를 피하세요.", "braum": "브라움 Q는 카르마 E로 무효화하고 E 보호막으로 W 후딜을 커버하며, R-E 보호막으로 생존력을 높이고 Q-W 콤보로 킬각을 잡아 역전하세요.", "renata": "레나타의 W는 부활 각을 보기에 최적화된 스킬이니 카르마의 E로 아군의 체력을 미리 보전하고 Q로 선제 포킹을 날려 진입 타이밍을 빼앗아보세요.", "bard": "바드의 Q는 시전 딜레이가 길어 카르마의 E로 쉽게 끊을 수 있어요. R은 보호막을 씌운 뒤 Q-R 연계로 포킹해 킬각을 잡아보세요.", "morgana": "어둠의 속박(Q) 전에 칠흑의 방패(E)로 CC 면역을 걸어주고, 좁은 지형에서 정확하게 맞춰 킬각을 잡아보세요.", "taric": "타릭의 Q(W) 직후 패시브 평타를 맞히고 황홀한 강타(E)로 기절을 연계하세요. 수호의 고리(W)를 돌진형 아군에게 연결해 기절을 연장하고 보호막으로 딜을 차단하세요.", "zilean": "질리언의 E 둔화를 카르마의 E로 무효화한 후 Q-W-Q 콤보로 라인전을 주도하세요."],
            tips: ["카르마의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "camille",
            name: "카밀",
            englishName: "Camille",
            initial: "카",
            accentHex: 0x946349,
            roles: [.top],
            tier: "2티어",
            baseScore: 50.88,
            tags: [.bruiser, .assassin, .pick],
            build: CoreBuild(
                keystoneRune: "착취의 손아귀",
                runeTree: "결의 · 영감 (마법의 신발 / 비스킷 배달)",
                coreItems: ["삼위일체", "굶주린 히드라", "죽음의 무도"],
                boots: "판금 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["garen": 4.64, "ambessa": 4.04, "yasuo": 2.85, "olaf": 2.65, "yone": 2.62, "vladimir": 2.50, "maokai": -3.00, "darius": -2.40, "shen": -2.32, "warwick": -2.09, "jax": -2.03, "wukong": -1.83],
            synergies: [:],
            specificMatchupNotes: ["aatrox": "카밀은 아트록스의 Q1타을 패시브로 받아내거나 E로 파고들어 Q2타로 압승하세요.", "gnar": "미니 나르의 E는 분노 80% 이하에서 끊고, 메가 나르로 변신 직전 W로 진입해 유지력을 유지하며 딜교를 우위에서 이끌어내세요.", "heimerdinger": "하이머딩거의 Q 포탑 3개를 삼각형으로 배치할 때 카밀은 W로 포탑 사이를 지나며 E로 기절을 유도하고 Q2타로 포탑을 철거하세요. E 수류탄을 던지면 패시브와 W로 피해를 흡수한 뒤 순간이동으로 역관광을 시도하세요.", "olaf": "올라프의 Q를 맞기 전에 W로 거리를 좁히고 Q2타를 맞춰 패시브 보호막과 착취 스택을 쌓으세요. 체력이 절반 이하로 떨어졌을 때 W 보호막을 켜고 삼위일체 Q2타로 역공하세요."],
            tips: ["카밀의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "kassadin",
            name: "카사딘",
            englishName: "Kassadin",
            initial: "카",
            accentHex: 0x5A3994,
            roles: [.mid],
            tier: "3티어",
            baseScore: 50.07,
            tags: [.assassin, .pick, .burst],
            build: CoreBuild(
                keystoneRune: "기민한 발놀림",
                runeTree: "정밀 · 결의 (재생의 바람 / 과잉성장)",
                coreItems: ["영겁의 지팡이", "대천사의 지팡이", "존야의 모래시계"],
                boots: "마법사의 신발",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["akali": 3.11, "zoe": 3.07, "locke": 2.53, "fizz": 2.27, "azir": 2.20, "leblanc": 2.05, "zed": -3.47, "talon": -2.65, "pantheon": -2.64, "yone": -2.44, "qiyana": -1.83, "lux": -1.70],
            synergies: [:],
            specificMatchupNotes: ["veigar": "베이가의 Q로 미니언 막타 2개를 맞히고, 카사딘은 W로 마나를 회복하며 Q 막타를 노리세요. 균열 이동(R)으로 빠르게 진입해 킬각을 잡아야 합니다."],
            tips: ["카사딘의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "karthus",
            name: "카서스",
            englishName: "Karthus",
            initial: "카",
            accentHex: 0x397594,
            roles: [.jungle],
            tier: "5티어",
            baseScore: 48.44,
            tags: [.burst],
            build: CoreBuild(
                keystoneRune: "어둠의 수확",
                runeTree: "지배 · 정밀 (침착 / 최후의 저항)",
                coreItems: ["어둠불꽃 횃불", "그림자불꽃", "라바돈의 죽음모자"],
                boots: "마법사의 신발",
                spells: ["탈진", "강타"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["shaco": 3.68, "qiyana": 2.92, "taliyah": 2.12, "viego": 2.09, "briar": 1.98, "amumu": 1.84, "udyr": -2.51, "sejuani": -2.37, "nidalee": -2.35, "kayn": -2.35, "skarner": -1.91, "belveth": -1.89],
            synergies: [:],
            specificMatchupNotes: ["maokai": "마오카이의 묘목(E)으로 부쉬를 장악하려 할 때 카서스는 W로 부쉬를 파괴하고 Q로 추가 피해를 입혀 정글링을 방해하세요. 뒤틀린 전진(W) 돌진 시에는 침묵을 걸어 CC기를 무력화하고 W를 먼저 깔아 딜교를 유리하게 이끌어보세요.", "amumu": "붕대 던지기가 날아오기 직전 고통의 벽(W)을 깔아 둔화를 먼저 적용하고, Q로 포킹을 꽂아 킬각을 잡아내세요."],
            tips: ["카서스의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "cassiopeia",
            name: "카시오페아",
            englishName: "Cassiopeia",
            initial: "카",
            accentHex: 0x94512B,
            roles: [.mid, .top],
            tier: "5티어",
            baseScore: 47.76,
            tags: [.burst],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 마법 (마나순환 팔찌 / 깨달음)",
                coreItems: ["영겁의 지팡이", "라일라이의 수정홀", "존야의 모래시계"],
                boots: "신발 구매 불가 (패시브 이동 속도)",
                spells: ["점멸", "유체화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["ryze": 1.72, "mel": 1.69, "ahri": 1.68, "vex": 1.46, "azir": 1.09, "twistedfate": 1.08, "syndra": -3.86, "akali": -2.73, "taliyah": -2.34, "viktor": -2.04, "zoe": -1.75, "hwei": -1.54],
            synergies: [:],
            specificMatchupNotes: ["sylas": "사일러스 E 돌진 시 독기의 늪(W)을 깔아 이동을 봉쇄하세요.", "ryze": "라이즈의 Q-E 콤보로 접근할 때 독기의 늪(W)을 미리 깔아 모든 이동기를 봉쇄하세요. E-Q로 웨이브를 정리한 후 확정 속박을 활용해 정글과 연계해 갱킹을 성공시키세요."],
            tips: ["카시오페아의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "kaisa",
            name: "카이사",
            englishName: "Kaisa",
            initial: "카",
            accentHex: 0x764694,
            roles: [.adc],
            tier: "3티어",
            baseScore: 49.76,
            tags: [.hypercarry, .burst],
            build: CoreBuild(
                keystoneRune: "치명적 속도",
                runeTree: "정밀 · 영감 (마법의 신발 / 비스킷 배달)",
                coreItems: ["구인수의 격노검", "내셔의 이빨", "세릴다의 원한"],
                boots: "광전사의 군화",
                spells: ["점멸", "방어막"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["ezreal": 3.98, "jhin": 2.17, "ziggs": 1.49, "caitlyn": 0.81, "tristana": 0.57, "vayne": 0.50, "swain": -6.02, "kogmaw": -3.10, "nilah": -2.68, "xayah": -2.44, "yunara": -2.30, "draven": -2.00],
            synergies: [:],
            specificMatchupNotes: ["ezreal": "이즈리얼의 Q가 날아오면 즉시 R로 거리를 좁혀 고립 대상을 노리고, 구인수의 격노검 2스택+Q 5발로 플라즈마를 터뜨리며 킬각을 잡아보세요.", "ashe": "카이사의 Q로 애쉬의 W를 끊고 E로 동선 차단한 뒤 R로 플라즈마 5스택을 터뜨려 킬각을 잡아보세요. 정글Camp 체크는 E로 미리 하세요.", "missfortune": "미스 포츈의 Q가 미니언 뒤에 숨은 적에게 튕기면 카이사의 고립 대상이 사라지므로, W로 거리를 좁혀 고립을 유지하세요. 사냥본능(R)으로 즉시 플라즈마 5스택을 터뜨려 폭딜로 킬을 따내세요.", "samira": "카이사의 Q를 사미라의 Q가 빠지거나 W 후 딜레이를 노려 고립 대상에게 3~4발을 모두 맞춰보세요. R로 합류해 5스택을 터뜨릴 타이밍은 E 사용 직후가 안전합니다.", "tristana": "트리스타나의 W는 선딜레이 동안 CC기를 맞아도 착지까지 이동하므로, Q로 거리를 좁히고 사냥본능(R)으로 합류하세요. E 4스택으로 W가 초기화되어 연쇄 추격을 안전하게 설계하세요.", "yunara": "유나라의 Q 강화 상태는 평타 스택 3개로 유지됩니다. 카이사는 고립 대상이 아닐 때 Q를 2회 모두 맞추고 E로 거리를 유지하며 평타 사거리에서 딜을 넣으세요.", "ziggs": "직스의 W로 포탑을 철거하고, 카이사가 고립되지 않을 때 Q로 거리를 유지하세요."],
            tips: ["카이사의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "khazix",
            name: "카직스",
            englishName: "Khazix",
            initial: "카",
            accentHex: 0x583399,
            roles: [.jungle],
            tier: "4티어",
            baseScore: 49.41,
            tags: [.assassin, .pick],
            build: CoreBuild(
                keystoneRune: "어둠의 수확",
                runeTree: "지배 · 영감 (마법의 신발 / 우주적 통찰력)",
                coreItems: ["요우무의 유령검", "불경한 히드라", "세릴다의 원한"],
                boots: "명석함의 아이오니아 장화",
                spells: ["점멸", "강타"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["zed": 3.23, "taliyah": 2.70, "sylas": 2.28, "pantheon": 2.24, "zaahen": 2.23, "ambessa": 2.08, "rengar": -3.76, "naafiri": -3.49, "gragas": -2.88, "sejuani": -2.18, "fiddlesticks": -2.13, "belveth": -2.08],
            synergies: [:],
            specificMatchupNotes: ["nidalee": "니달리의 Q 평타-창(Q) 콤보를 카직스의 W 슬로우(E)로 끊고, 6레벨 이후에는 벽 넘기(E)로 접근해 고립된 니달리를 암살하세요. 니달리의 W 상태에서는 카직스의 R 은신으로 1:1을 강요하세요.", "kindred": "킨드레드의 Q 표식 4스택을 노리면 사거리가 길어져 카직스의 진입이 위험하니 갱킹 시 표식 1~2스택만 노려보세요. R이 끝나기 직전 W 3타가 터지도록 E로 접근해 폭딜로 킬각을 잡거나 역전하세요.", "karthus": "카서스의 고통의 벽(W)은 카직스의 Q 진화로 무시하고 빠르게 킬각을 잡은 뒤 레벨과 아이템 격차를 벌리세요.", "ivern": "6레벨 전 카직스는 정글 동선을 숨기며 버프를 독식하고, 11레벨 W로 오브젝트 싸움에서 우위를 점하세요."],
            tips: ["카직스의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "katarina",
            name: "카타리나",
            englishName: "Katarina",
            initial: "카",
            accentHex: 0x942637,
            roles: [.mid],
            tier: "2티어",
            baseScore: 51.07,
            tags: [.assassin, .pick, .burst],
            build: CoreBuild(
                keystoneRune: "감전",
                runeTree: "지배 · 결의 (돌발 일격 / 과잉성장)",
                coreItems: ["내셔의 이빨", "그림자불꽃", "존야의 모래시계"],
                boots: "마법사의 신발",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["taliyah": 4.61, "syndra": 4.56, "aurora": 3.85, "locke": 3.23, "swain": 3.12, "velkoz": 2.80, "vladimir": -4.03, "yasuo": -2.94, "diana": -2.72, "galio": -2.67, "fizz": -2.33, "kayle": -1.66],
            synergies: [:],
            specificMatchupNotes: ["viktor": "빅토르의 Q 보호막이 빠진 틈을 노려 점멸+점화로 킬을 내고 한타에선 W가 빠진 뒤 궁으로 진입하세요.", "hwei": "흐웨이가 QE로 웨이브를 밀고 EE로 숨은 적을 노릴 때 W로 접근해 패시브를 터트리며 딜교를 받아치세요. WE를 켠 흐웨이를 상대로 점화+R로 순간 폭딜을 넣어 킬각을 잡으세요."],
            tips: ["카타리나의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "kalista",
            name: "칼리스타",
            englishName: "Kalista",
            initial: "칼",
            accentHex: 0x2F9FB3,
            roles: [.adc],
            tier: "4티어",
            baseScore: 49.18,
            tags: [.hypercarry],
            build: CoreBuild(
                keystoneRune: "치명적 속도",
                runeTree: "정밀 · 지배 (돌발 일격 / 보물 사냥꾼)",
                coreItems: ["몰락한 왕의 검", "경계", "구인수의 격노검"],
                boots: "광전사의 군화",
                spells: ["점멸", "방어막"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["ezreal": 4.10, "vayne": 2.17, "lucian": 1.74, "ziggs": 1.62, "ashe": 1.14, "zeri": 0.89, "swain": -3.22, "yunara": -2.78, "hwei": -2.51, "missfortune": -2.48, "draven": -2.45, "smolder": -2.33],
            synergies: [:],
            specificMatchupNotes: ["ezreal": "이즈리얼의 Q가 날아오면 즉시 E로 회피하고, 창을 꽂은 뒤 미니언을 같이 처리해 쿨타임을 초기화하세요."],
            tips: ["칼리스타의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "kennen",
            name: "케넨",
            englishName: "Kennen",
            initial: "케",
            accentHex: 0xA760B2,
            roles: [.top, .mid],
            tier: "3티어",
            baseScore: 50.20,
            tags: [.burst],
            build: CoreBuild(
                keystoneRune: "신비로운 유성",
                runeTree: "마법 · 결의 (뼈 방패 / 과잉성장)",
                coreItems: ["마법공학 로켓 벨트", "그림자불꽃", "존야의 모래시계"],
                boots: "신속의 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["volibear": 4.06, "vayne": 3.22, "illaoi": 2.65, "poppy": 2.61, "gnar": 2.25, "quinn": 2.15, "irelia": -4.28, "drmundo": -3.27, "yorick": -3.07, "olaf": -2.61, "ryze": -2.25, "nasus": -1.65],
            synergies: [:],
            specificMatchupNotes: ["darius": "케넨은 다리우스가 유체화로 달려들 때 번개 질주와 난입으로 거리를 벌리세요.", "renekton": "케넨은 레넥톤이 E로 파고들면 번개 질주(E)로 받아치고 W로 역딜교를 넣으세요."],
            tips: ["케넨의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "caitlyn",
            name: "케이틀린",
            englishName: "Caitlyn",
            initial: "케",
            accentHex: 0x945550,
            roles: [.adc],
            tier: "5티어",
            baseScore: 48.35,
            tags: [.hypercarry],
            build: CoreBuild(
                keystoneRune: "집중 공격",
                runeTree: "정밀 · 마법 (폭풍의 결집 / 깨달음)",
                coreItems: ["징수의 총", "무한의 대검", "고속 연사포"],
                boots: "광전사의 군화",
                spells: ["점멸", "방어막"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["yunara": 1.54, "ezreal": 1.10, "corki": 0.96, "kalista": 0.68, "zeri": 0.65, "lucian": 0.47, "swain": -4.39, "yasuo": -3.11, "ziggs": -2.66, "veigar": -2.22, "hwei": -1.67, "jhin": -1.39],
            synergies: [:],
            specificMatchupNotes: ["kaisa": "카이사의 Q 진화 전에는 긴 사거리로 안전하게 CS를 먹으며 라인을 밀어라. R 사용 시 덫(W)으로 발을 묶고 헤드샷-E-Q-헤드샷 콤보로 킬각을 잡아보세요.", "lucian": "루시안의 E 돌진 타이밍에 미리 W 덫을 깔아 발을 묶고, Q 헤드샷(E) 이후 연계해 패시브 2연타로 폭딜을 쏟아내어 2레벨 선취를 노려보세요.", "xayah": "자야의 Q 깃털을 W로 당기며 헤드샷-E-Q 콤보로 폭딜을 넣고, R 이니시 시 덫으로 역관광하세요.", "vayne": "베인의 Q-구르기 후 1초 은신 시간을 노려 덫으로 강제 진입을 방해하고 헤드샷-E-Q 콤보로 체력을 깎아 킬각을 잡아보세요.", "draven": "드레이븐의 Q 평타 후 도끼가 떨어지는 타이밍에 맞춰 W 덫을 깔아 도끼를 낭비하게 하세요. 비켜서(E)로 돌진할 때 헤드샷-E-Q-헤드샷 콤보로 체력을 깎아 킬각을 잡아보세요.", "aphelios": "케이틀린의 E-Q 헤드샷 콤보로 아펠리오스의 반월검(흰)이나 화염포(파) 탄약을 전환시키세요. 반월검(흰) 탄약이 부족할 때 W 덫을 깔고 헤드샷-E-Q로 폭딜을 넣어 킬각을 잡아내세요.", "zeri": "제리의 W 레이저는 치명타가 적용되므로 헤드샷(E) 사거리 밖에서 덫(W)으로 견제해 딜로스를 유도하세요. 스파크 돌진(E)으로 합류할 땐 덫(W)을 깔아 둔 후 헤드샷(Q)-평타-헤드샷(R) 콤보로 폭딜을 넣어 킬각을 잡아보세요.", "tristana": "트리스타나의 W는 선딜레이 동안 CC기를 맞아도 착지까지 이동하므로, 헤드샷(E)으로 W를 끊거나 점멸로 거리를 벌리세요. 덫(W)으로 발을 묶고 헤드샷-평타로 킬각을 잡으세요.", "kalista": "칼리스타의 Q가 날아오면 요들 잡이 덫(W)을 깔아 그녀의 이동을 방해하고, E-Q-헤드샷 콤보로 체력이 적은 상태에서 킬각을 잡아내세요.", "smolder": "스몰더의 Q 25스택 이후에는 원거리 미니언 3마리를 미리 처치해 225스택을 빠르게 채우도록 유도하세요.", "nilah": "닐라의 패시브로 인한 레벨 우위를 공략해 선 2레벨 타이밍에 덫(W)을 깔아 CS를 방해하세요.", "corki": "코르키의 개틀링 건 E을 켜기 전에 헤드샷 Q을 맞히고, 요들 잡이 덫 W을 깔아 발을 묶은 뒤 헤드샷-E-Q 콤보로 킬각을 잡아내세요."],
            tips: ["케이틀린의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "kayn",
            name: "케인",
            englishName: "Kayn",
            initial: "케",
            accentHex: 0x944B65,
            roles: [.jungle],
            tier: "3티어",
            baseScore: 49.93,
            tags: [.bruiser, .assassin, .pick],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 영감 (마법의 신발 / 우주적 통찰력)",
                coreItems: ["월식", "칠흑의 양날 도끼", "스테락의 도전"],
                boots: "판금 장화",
                spells: ["점멸", "강타"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["naafiri": 3.31, "qiyana": 2.46, "karthus": 2.35, "amumu": 2.27, "nidalee": 1.80, "xinzhao": 1.62, "wukong": -3.25, "rammus": -2.13, "volibear": -2.06, "belveth": -1.88, "reksai": -1.67, "trundle": -1.55],
            synergies: [:],
            specificMatchupNotes: ["sejuani": "케인의 E로 세주아니의 Q를 피하고 그림자의 길로 우회 갱킹을 시도해 변신 게이지를 빠르게 채운 뒤, 변신 후 E-Q-W2타-평-W1타 콤보로 킬각을 잡아내세요.", "maokai": "마오카이의 묘목(E)을 미리 확인하고 그림자의 길(E)로 우회해 와드를 무시한 채 변신 게이지를 빠르게 채우세요. 뒤틀린 전진(W)으로 그의 CC기를 씹고, 변신 후에는 보호막과 흡혈로 그의 딜을 버티며 킬각을 잡아보세요."],
            tips: ["케인의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "kayle",
            name: "케일",
            englishName: "Kayle",
            initial: "케",
            accentHex: 0x945427,
            roles: [.top, .mid],
            tier: "1티어",
            baseScore: 51.99,
            tags: [.hypercarry, .burst],
            build: CoreBuild(
                keystoneRune: "기민한 발놀림",
                runeTree: "정밀 · 마법 (기민함 / 폭풍의 결집)",
                coreItems: ["내셔의 이빨", "라바돈의 죽음모자", "그림자불꽃"],
                boots: "신속의 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["ksante": 5.14, "garen": 3.58, "gangplank": 3.35, "illaoi": 3.30, "yorick": 3.24, "renekton": 3.19, "malphite": -3.10, "hwei": -2.82, "sylas": -2.81, "teemo": -2.61, "gragas": -2.58, "irelia": -2.49],
            synergies: [:],
            specificMatchupNotes: ["garen": "케일은 가렌의 Q 슬로우를 맞히고, 6레벨 이후 맞궁(R) 각에만 맞궁을 아끼세요.", "singed": "신지드의 W 접착제 범위 밖에서 평캔으로 딜을 넣고, 11레벨까지 성장해 킬각을 노리세요."],
            tips: ["케일의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "kogmaw",
            name: "코그모",
            englishName: "KogMaw",
            initial: "코",
            accentHex: 0x946144,
            roles: [.adc],
            tier: "1티어",
            baseScore: 52.48,
            tags: [.hypercarry, .burst],
            build: CoreBuild(
                keystoneRune: "치명적 속도",
                runeTree: "정밀 · 결의 (사전 준비 / 과잉성장)",
                coreItems: ["몰락한 왕의 검", "구인수의 격노검", "루난의 허리케인"],
                boots: "광전사의 군화",
                spells: ["점멸", "유체화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["kaisa": 3.10, "ezreal": 2.97, "lucian": 2.73, "draven": 2.64, "sivir": 1.95, "tristana": 1.95, "hwei": -2.01, "veigar": -1.86, "varus": -1.77, "swain": -1.29, "missfortune": -1.08, "aphelios": -0.89],
            synergies: [:],
            specificMatchupNotes: ["kaisa": "카이사의 Q가 켜지기 전에 부식성 침(Q)으로 방어력을 깎고 W를 켜서 사거리 710을 활용해 평타를 넣으세요."],
            tips: ["코그모의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "corki",
            name: "코르키",
            englishName: "Corki",
            initial: "코",
            accentHex: 0x944D43,
            roles: [.adc, .mid],
            tier: "3티어",
            baseScore: 50.37,
            tags: [.hypercarry, .burst],
            build: CoreBuild(
                keystoneRune: "집중 공격",
                runeTree: "정밀 · 영감 (마법의 신발 / 비스킷 배달)",
                coreItems: ["삼위일체", "마나무네", "수호 천사"],
                boots: "판금 장화",
                spells: ["점멸", "정화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["nilah": 2.38, "twitch": 2.24, "kalista": 1.86, "samira": 1.82, "ezreal": 1.72, "vayne": 1.70, "velkoz": -3.14, "swain": -3.02, "hwei": -2.48, "syndra": -1.53, "aurelionsol": -1.33, "xayah": -1.21],
            synergies: [:],
            specificMatchupNotes: ["jinx": "징크스의 Q 견제 시 W로 회피하고 E 켠 상태에서 Q-평타로 반격하세요.", "ezreal": "이즈리얼의 Q를 맞히면 즉시 E를 켜고 평Q를 섞어 패시브 스택을 빼앗아 삼위일체 완성 후 무라마나 평타+E로 킬각을 잡아보세요."],
            tips: ["코르키의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "quinn",
            name: "퀸",
            englishName: "Quinn",
            initial: "퀸",
            accentHex: 0x94444E,
            roles: [.top],
            tier: "2티어",
            baseScore: 51.20,
            tags: [.hypercarry, .assassin, .pick],
            build: CoreBuild(
                keystoneRune: "신비로운 유성",
                runeTree: "마법 · 정밀 (침착 / 전설: 민첩함)",
                coreItems: ["요우무의 유령검", "징수의 총", "도미닉 경의 인사"],
                boots: "신속의 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["tryndamere": 3.32, "garen": 2.70, "ambessa": 2.59, "jayce": 2.20, "renekton": 2.18, "urgot": 2.01, "kennen": -2.15, "ornn": -1.91, "kayle": -1.91, "irelia": -1.89, "malphite": -1.54, "zac": -1.48],
            synergies: [:],
            specificMatchupNotes: ["darius": "퀸은 다리우스의 공중제비를 포획(E)으로 당긴 직후 밀어내세요.", "garen": "퀸은 가렌의 Q로 달려올 때 E로 밀어내 침묵을 피하고 패시브를 끊으세요.", "renekton": "퀸은 레넥톤의 E1타을 E로 밀어내 강화 W 사거리를 주지 마세요."],
            tips: ["퀸의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "ksante",
            name: "크산테",
            englishName: "KSante",
            initial: "크",
            accentHex: 0x945244,
            roles: [.top],
            tier: "5티어",
            baseScore: 46.88,
            tags: [.frontline, .engage, .bruiser],
            build: CoreBuild(
                keystoneRune: "착취의 손아귀",
                runeTree: "결의 · 영감 (비스킷 배달 / 쾌속 접근)",
                coreItems: ["얼어붙은 건틀릿", "가시 갑옷", "해신 작쇼"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["mordekaiser": 2.52, "nasus": 2.12, "sylas": 1.62, "malphite": 1.38, "gragas": 1.22, "maokai": 1.13, "kayle": -5.14, "singed": -4.05, "fiora": -3.49, "garen": -3.23, "urgot": -3.18, "darius": -2.94],
            synergies: [:],
            specificMatchupNotes: ["jayce": "제이스가 해머 폼으로 들어오려 할 때 크산테가 길을 여는 자(W)로 씹고 방어력 아이템으로 추격하세요."],
            tips: ["크산테의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "kled",
            name: "클레드",
            englishName: "Kled",
            initial: "클",
            accentHex: 0xA4762B,
            roles: [.top],
            tier: "1티어",
            baseScore: 51.62,
            tags: [.bruiser],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 결의 (뼈 방패 / 불굴의 의지)",
                coreItems: ["불경한 히드라", "월식", "필멸자의 운명"],
                boots: "판금 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["drmundo": 3.20, "volibear": 3.14, "yone": 2.74, "jax": 2.10, "olaf": 1.75, "darius": 1.45, "fiora": -4.78, "singed": -2.51, "kennen": -1.07, "gragas": -1.02, "irelia": -0.84, "zaahen": -0.84],
            synergies: [:],
            specificMatchupNotes: ["aatrox": "클레드는 아트록스의 E1타-E2타를 Q1타·2타로 받아내고, 3~5레벨에 주도권을 완전히 굳히세요."],
            tips: ["클레드의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "qiyana",
            name: "키아나",
            englishName: "Qiyana",
            initial: "키",
            accentHex: 0xC56D3D,
            roles: [.mid, .jungle],
            tier: "4티어",
            baseScore: 48.73,
            tags: [.assassin, .pick],
            build: CoreBuild(
                keystoneRune: "감전",
                runeTree: "지배 · 정밀",
                coreItems: ["요우무의 유령검", "기회", "세릴다의 원한"],
                boots: "명석함의 아이오니아 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["syndra": 3.13, "locke": 2.89, "zed": 2.57, "kassadin": 1.83, "ambessa": 1.74, "leblanc": 1.61, "rengar": -4.97, "chogath": -4.40, "sejuani": -3.77, "evelynn": -3.49, "skarner": -3.44, "nocturne": -3.36],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["키아나의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "kindred",
            name: "킨드레드",
            englishName: "Kindred",
            initial: "킨",
            accentHex: 0x267094,
            roles: [.jungle],
            tier: "3티어",
            baseScore: 50.54,
            tags: [.hypercarry],
            build: CoreBuild(
                keystoneRune: "집중 공격",
                runeTree: "정밀 · 지배 (돌발 일격 / 보물 사냥꾼)",
                coreItems: ["칠흑의 양날 도끼", "크라켄 학살자", "삼위일체"],
                boots: "판금 장화",
                spells: ["강타", "점멸"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["pantheon": 3.73, "belveth": 2.80, "warwick": 2.75, "zed": 2.10, "ambessa": 2.04, "lillia": 1.90, "nidalee": -3.40, "sejuani": -3.37, "elise": -3.17, "wukong": -2.16, "talon": -1.93, "fiddlesticks": -1.37],
            synergies: [:],
            specificMatchupNotes: ["lillia": "릴리아의 Q를 맞춰 이동 속도 스택을 유지한 채 교전하려 할 때, E 3타로 체력 회복을 끊고 표식을 쌓아 갱킹으로 킬을 내세요. 릴리아의 R 존야 이니시가 시작되면 양의 안식처(R) 타이밍을 노려 E 3타로 회복을 방해하고 역관광하세요.", "karthus": "카서스의 고통의 벽(W)이 발동되기 전에 E로 거리를 좁히고 표식을 쌓은 뒤 양의 안식처(R)로 무적 상태를 활용하세요.", "shyvana": "쉬바나의 Q로 둔화가 걸릴 때 E로 무적 상태로 버텨내고, 표식을 미리 찍어 둔 상태에서 강타로 체력을 깎아두세요."],
            tips: ["킨드레드의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "taric",
            name: "타릭",
            englishName: "Taric",
            initial: "타",
            accentHex: 0x6C47AA,
            roles: [.sup],
            tier: "1티어",
            baseScore: 52.37,
            tags: [.peel, .frontline, .engage],
            build: CoreBuild(
                keystoneRune: "수호자",
                runeTree: "결의 · 정밀 (침착 / 전설: 가속)",
                coreItems: ["천상의 이의", "강철의 솔라리 펜던트", "기사의 맹세"],
                boots: "판금 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["nautilus": 3.23, "leona": 2.37, "tahmkench": 2.01, "pantheon": 1.95, "renata": 1.90, "neeko": 1.79, "senna": -1.96, "lux": -1.81, "morgana": -1.80, "soraka": -1.06, "zilean": -0.85, "pyke": -0.75],
            synergies: [:],
            specificMatchupNotes: ["nautilus": "노틸러스 Q는 타릭 W로 무력화하고, 폭뢰(R)는 황홀한 강타(E)로 기절을 연계해 킬각을 잡아보세요.", "leona": "레오나의 Q 진입 시 W(일식)을 켜 방어력을 높이고, 황홀한 강타(E)로 기절을 연계해 킬각을 잡아보세요.", "alistar": "타릭의 E로 알리스타의 WQ를 끊고 패시브로 버틴 뒤, 궁극기는 마법공학 점멸기 각을 노려보세요."],
            tips: ["타릭의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "talon",
            name: "탈론",
            englishName: "Talon",
            initial: "탈",
            accentHex: 0x342694,
            roles: [.mid, .jungle],
            tier: "2티어",
            baseScore: 50.84,
            tags: [.assassin, .pick],
            build: CoreBuild(
                keystoneRune: "감전",
                runeTree: "지배 · 마법 (빛의 망토 / 절대 집중)",
                coreItems: ["요우무의 유령검", "기회", "세릴다의 원한"],
                boots: "신속의 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["jayce": 4.15, "viktor": 2.69, "kassadin": 2.65, "malzahar": 2.53, "jax": 2.12, "xerath": 1.95, "rengar": -4.09, "zaahen": -3.01, "chogath": -3.00, "fiddlesticks": -2.31, "warwick": -2.29, "lissandra": -2.28],
            synergies: [:],
            specificMatchupNotes: ["viktor": "빅토르의 Q 보호막은 탈론의 W로 무력화시킬 수 있으니 Q가 빠졌을 때 W로 딜교를 이기세요.", "katarina": "카타리나의 Q(W)로 체력이 깎인 틈을 타 W-평타-감전 콤보로 패시브를 터뜨려 킬각을 잡으세요. 상대가 궁극기(R)를 사용하기 전 CC기가 빠지는 타이밍에 E로 접근해 패시브 초기화를 노리세요."],
            tips: ["탈론의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "taliyah",
            name: "탈리야",
            englishName: "Taliyah",
            initial: "탈",
            accentHex: 0x943326,
            roles: [.mid, .jungle],
            tier: "4티어",
            baseScore: 49.50,
            tags: [.burst, .peel],
            build: CoreBuild(
                keystoneRune: "신비로운 유성",
                runeTree: "마법 · 영감 (비스킷 배달 / 우주적 통찰력)",
                coreItems: ["모렐로노미콘", "대천사의 지팡이", "존야의 모래시계"],
                boots: "헤르메스의 발걸음",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["yasuo": 4.47, "qiyana": 3.16, "akali": 2.86, "malphite": 2.58, "sylas": 2.49, "cassiopeia": 2.34, "katarina": -4.61, "ekko": -4.32, "zed": -4.08, "annie": -3.52, "hwei": -3.32, "xerath": -2.80],
            synergies: [:],
            specificMatchupNotes: ["sylas": "사일러스 E 진입 시 대지의 파동(E)으로 기절시키고 W로 회복을 차단하세요.", "vi": "바이의 Q-평-E를 다져진 땅 위에서 강화 Q로 슬로우를 걸고 E로 진입을 끊어주세요.", "xinzhao": "신 짜오의 Q나 W 후 진입 타이밍을 노려 다져진 땅 위에서 강화 Q로 슬로우를 걸고 E로 돌진을 끊어주세요. 풍전참뢰(W) 적중 후에는 존야나 리안드로 버티며 킬각을 잡아보세요.", "nocturne": "녹턴의 Q 돌진 시 대지의 파동(E)으로 즉시 끊고 슬로우를 걸어 도망치세요. 녹턴의 W 사용 시에는 강화 Q로 견제해 맞딜을 이기고, 6레벨 이후에는 궁(R)으로 그의 이동 경로를 차단해 킬각을 잡아보세요.", "wukong": "오공의 분신 갱킹을 예상해 다져진 땅(E)으로 진입을 끊고 Q로 견제해 마나를 소모시키세요. 두 번째 에어본 시 대지의 파동(E)으로 묶어 연계해 킬각을 잡아야 합니다.", "ekko": "에코의 Q가 날아오기 전에 다져진 땅 위에서 강화 Q를 미리 깔아 시야를 확보하세요. E로 W 돌진을 끊고 R 시전 중인 에코에게 Q-E로 킬각을 잡아야 합니다.", "kayn": "케인의 그림자의 길(E)로 벽을 통과하는 변칙 갱킹을 예상하세요. 다져진 땅 위에서 강화 Q로 슬로우와 마나 효율을 낮추세요.", "naafiri": "강화 Q로 슬로우를 걸고, 적출(E)으로 체력 회복을 끊고 포지션을 잡은 뒤 대지의 파동(E)으로 킬각을 잡아보세요.", "warwick": "워윅의 Q를 길게 눌러 따라붙는 순간 다져진 땅 위에서 강화 Q로 슬로우를 걸고 점멸로 거리를 벌리세요.", "diana": "탈리야의 강화 Q를 미리 맞히고 다이애나의 R 돌진을 대지의 파동(E)으로 끊으세요.", "rengar": "탈리야의 다져진 땅 위에서 E 슬로우를 걸어 렝가의 Q를 견제하세요.", "zac": "자크의 Q 1타를 맞기 전에 대지의 파동(E)으로 진입로를 차단하세요.", "nunu": "탈리야의 E로 거리를 벌린 후 눈덩이(E)로 속박을 걸어 킬각을 잡아내세요.", "udyr": "우디르의 각성 R 슬로우 타이밍에 대지의 파동(E)을 미리 깔아 거리를 끊으세요.", "belveth": "벨베스의 변신 타이밍을 노려 강화 Q와 E로 슬로우와 공허충을 끊고 추격 각을 잡아 킬을 내세요.", "briar": "브라이어의 Q는 도주·추격용으로 활용하고, 강화 Q로 슬로우를 걸어 거리를 유지하세요."],
            tips: ["탈리야의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "tahmkench",
            name: "탐 켄치",
            englishName: "TahmKench",
            initial: "탐",
            accentHex: 0x944958,
            roles: [.top, .sup],
            tier: "3티어",
            baseScore: 50.05,
            tags: [.frontline, .engage, .peel],
            build: CoreBuild(
                keystoneRune: "착취의 손아귀",
                runeTree: "결의 · 영감",
                coreItems: ["태양불꽃 방패", "가시 갑옷", "케이닉 루컨"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["malphite": 3.18, "wukong": 2.72, "gangplank": 2.48, "tryndamere": 2.15, "milio": 2.13, "chogath": 2.00, "soraka": -3.50, "ambessa": -3.43, "yorick": -3.10, "shen": -3.03, "illaoi": -2.89, "rakan": -2.87],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["탐 켄치의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "trundle",
            name: "트런들",
            englishName: "Trundle",
            initial: "트",
            accentHex: 0x457EA0,
            roles: [.top, .jungle],
            tier: "5티어",
            baseScore: 48.58,
            tags: [.bruiser, .frontline, .engage],
            build: CoreBuild(
                keystoneRune: "치명적 속도",
                runeTree: "정밀 · 결의 (철거 / 뼈 방패)",
                coreItems: ["굶주린 히드라", "삼위일체", "선체파괴자"],
                boots: "헤르메스의 발걸음",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["yorick": 3.53, "hecarim": 2.29, "irelia": 2.24, "gangplank": 2.00, "skarner": 1.99, "sejuani": 1.66, "jax": -3.94, "akali": -2.99, "wukong": -2.68, "zaahen": -2.28, "tahmkench": -1.93, "mordekaiser": -1.75],
            synergies: [:],
            specificMatchupNotes: ["ksante": "크산테가 총공세(R)를 켠 직후 진압(R)으로 방어력을 빼앗고, 얼음 기둥(E)으로 퇴로를 차단하세요.", "sejuani": "트런들의 W1타-W2타로 세주아니의 Q-W 콤보를 맞아주며 4스택을 채우고 E로 기절시킨 뒤 R로 빙하 감옥을 연계해 킬각을 잡아보세요.", "ornn": "오른의 Q는 저지 불가이므로 트런들의 Q로 맞딜을 약화시키고, W 타이밍에 얼음 기둥으로 점멸을 빼거나 패시브로 유지력을 높여주세요.", "hecarim": "헤카림의 Q 회오리 베기 3스택이 쌓이기 전에 1레벨 Q 깨물기로 맞딜을 약화시키세요.", "rammus": "람머스가 Q로 부딪히면 내 Q로 공격력을 감소시키고, W-E로 반사 피해를 줄이세요.", "reksai": "렉사이의 1레벨 Q는 트런들의 Q로 피해량을 낮추고, 분노 100 상태의 E는 Q 3타로 안전하게 받아치세요."],
            tips: ["트런들의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "tristana",
            name: "트리스타나",
            englishName: "Tristana",
            initial: "트",
            accentHex: 0x4A5194,
            roles: [.adc, .mid],
            tier: "3티어",
            baseScore: 49.86,
            tags: [.hypercarry, .assassin, .pick],
            build: CoreBuild(
                keystoneRune: "집중 공격",
                runeTree: "정밀 · 결의 (뼈 방패 / 철거)",
                coreItems: ["크라켄 학살자", "나보리 명멸검", "무한의 대검"],
                boots: "광전사의 군화",
                spells: ["점멸", "방어막"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["ezreal": 2.89, "varus": 2.39, "kalista": 1.78, "samira": 1.70, "aurelionsol": 1.65, "zeri": 1.53, "veigar": -3.70, "yasuo": -3.65, "annie": -2.88, "hwei": -2.73, "syndra": -2.45, "ekko": -2.26],
            synergies: [:],
            specificMatchupNotes: ["jinx": "징크스의 Q 견제 시 W 로켓 점프로 진입해 E 4스택을 터뜨리고 점멸로 회피하세요.", "kassadin": "카사딘의 Q를 로켓 점프(W)로 피하고, 균열 이동(R) 중첩을 2~3스택 쌓아 둔 상태로 E 4스택을 터뜨려 삭제하세요."],
            tips: ["트리스타나의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "tryndamere",
            name: "트린다미어",
            englishName: "Tryndamere",
            initial: "트",
            accentHex: 0x946850,
            roles: [.top],
            tier: "3티어",
            baseScore: 50.47,
            tags: [.bruiser, .assassin, .pick],
            build: CoreBuild(
                keystoneRune: "치명적 속도",
                runeTree: "정밀 · 결의 (재생의 바람 / 소생)",
                coreItems: ["굶주린 히드라", "무한의 대검", "유령 무희"],
                boots: "광전사의 군화",
                spells: ["점멸", "유체화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["gwen": 3.35, "drmundo": 3.28, "irelia": 2.99, "yasuo": 2.92, "ambessa": 2.69, "illaoi": 2.17, "malphite": -4.95, "quinn": -3.32, "darius": -3.19, "nasus": -2.83, "gragas": -2.72, "poppy": -2.41],
            synergies: [:],
            specificMatchupNotes: ["gwen": "그웬의 W는 경계선 끝자락에서 유지되므로 Q로 스택을 쌓고 E로 급습해 W의 시전 딜레이를 노려 킬각을 잡아내세요.", "yorick": "요릭의 망령이 소환된 직후 Q로 정리하고 W로 벽을 세워 E를 강제로 빼세요. 분노를 관리하며 E로 진입해 킬각을 잡아야 합니다."],
            tips: ["트린다미어의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "twistedfate",
            name: "트위스티드 페이트",
            englishName: "TwistedFate",
            initial: "트",
            accentHex: 0x946142,
            roles: [.mid],
            tier: "2티어",
            baseScore: 50.75,
            tags: [.burst, .hypercarry],
            build: CoreBuild(
                keystoneRune: "봉인 풀린 주문서",
                runeTree: "영감 · 결의 (뼈 방패 / 과잉성장)",
                coreItems: ["영겁의 지팡이", "리치베인", "존야의 모래시계"],
                boots: "신속의 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["akali": 4.28, "malphite": 3.34, "smolder": 2.85, "leblanc": 2.32, "yone": 2.02, "tristana": 1.90, "yasuo": -2.65, "swain": -2.44, "xerath": -2.40, "locke": -1.94, "veigar": -1.65, "aurora": -1.40],
            synergies: [:],
            specificMatchupNotes: ["akali": "아칼리가 장막(W)에 숨으면 운명(R)으로 시야를 밝힌 뒤 골드 카드를 맞히고 안전하게 거리를 유지하세요."],
            tips: ["트위스티드 페이트의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "twitch",
            name: "트위치",
            englishName: "Twitch",
            initial: "트",
            accentHex: 0x2A944F,
            roles: [.adc],
            tier: "2티어",
            baseScore: 51.15,
            tags: [.hypercarry, .assassin, .pick],
            build: CoreBuild(
                keystoneRune: "치명적 속도",
                runeTree: "정밀 · 지배 (돌발 일격 / 보물 사냥꾼)",
                coreItems: ["몰락한 왕의 검", "루난의 허리케인", "무한의 대검"],
                boots: "광전사의 군화",
                spells: ["점멸", "방어막"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["ezreal": 2.71, "sivir": 2.61, "jinx": 1.86, "yunara": 1.62, "smolder": 1.60, "kalista": 1.51, "nilah": -3.06, "swain": -2.67, "yasuo": -2.51, "corki": -2.24, "hwei": -2.04, "lucian": -1.71],
            synergies: [:],
            specificMatchupNotes: ["sivir": "시비르의 Q로 라인이 밀릴 때 매복(Q) 은신으로 뒤로 돌아가 평타+W로 딜을 넣고 방어막(E)으로 CC기를 차단하세요. 시비르의 R이 빠졌을 때 매복(Q)으로 측면 각을 잡아 무차별 난사(R)로 폭딜을 퍼부으세요."],
            tips: ["트위치의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "teemo",
            name: "티모",
            englishName: "Teemo",
            initial: "티",
            accentHex: 0x945F3A,
            roles: [.top],
            tier: "3티어",
            baseScore: 50.62,
            tags: [.hypercarry, .burst],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 결의 (뼈 방패 / 과잉성장)",
                coreItems: ["내셔의 이빨", "리안드리의 고통", "악의"],
                boots: "신속의 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["vayne": 7.33, "illaoi": 5.47, "zaahen": 5.19, "renekton": 4.49, "warwick": 3.45, "darius": 2.62, "sion": -4.33, "olaf": -3.58, "malphite": -2.82, "irelia": -2.52, "ornn": -2.38, "yasuo": -1.83],
            synergies: [:],
            specificMatchupNotes: ["trundle": "트런들의 1레벨 Q 깨물기는 공격력 증가와 감소를 동시에 주니 실명 다트(Q)로 평타를 맞추세요."],
            tips: ["티모의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "pyke",
            name: "파이크",
            englishName: "Pyke",
            initial: "파",
            accentHex: 0x34948C,
            roles: [.sup],
            tier: "4티어",
            baseScore: 49.44,
            tags: [.peel, .assassin, .pick],
            build: CoreBuild(
                keystoneRune: "칼날비",
                runeTree: "지배 · 결의 (뼈 방패 / 불굴의 의지)",
                coreItems: ["그림자 검", "피의 노래", "요우무의 유령검"],
                boots: "신속의 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["hwei": 3.05, "ashe": 3.04, "shen": 2.38, "tahmkench": 2.19, "swain": 2.03, "lux": 1.91, "maokai": -2.50, "renata": -2.37, "soraka": -2.00, "rell": -1.88, "poppy": -1.87, "thresh": -1.78],
            synergies: [:],
            specificMatchupNotes: ["karma": "카르마의 1레벨 Q 선푸쉬를 파이크의 W로 피한 뒤 2레벨 Q로 체력 압박 후 E로 보호막을 벗기고 점화로 킬각을 잡아보세요. 한타에서는 그림자 검으로 진입해 점화로 암살을 시도하세요.", "soraka": "소라카의 별부름(Q)으로 '별의 가호' 버프를 받은 상태에서 은신의 파이크가 접근해 점멸+점화로 킬각을 잡습니다.", "sona": "소나의 W로 보호막을 벗기고 Q로 120스택을 채운 뒤 E+R로 암살하세요."],
            tips: ["파이크의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "pantheon",
            name: "판테온",
            englishName: "Pantheon",
            initial: "판",
            accentHex: 0x946B50,
            roles: [.top, .jungle, .mid, .sup],
            tier: "3티어",
            baseScore: 50.36,
            tags: [.bruiser, .assassin, .pick],
            build: CoreBuild(
                keystoneRune: "집중 공격",
                runeTree: "정밀 · 결의 (뼈 방패 / 과잉성장)",
                coreItems: ["월식", "칠흑의 양날 도끼", "죽음의 무도"],
                boots: "판금 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["akali": 3.03, "yasuo": 2.71, "kassadin": 2.64, "sylas": 2.61, "ambessa": 1.99, "jax": 1.79, "poppy": -4.42, "maokai": -4.19, "ahri": -4.05, "alistar": -4.02, "rakan": -3.84, "kindred": -3.73],
            synergies: [:],
            specificMatchupNotes: ["fiora": "판테온은 피오라의 W를 피하기 위해 짧은 Q 견제로 압박하고, 응수 후 W-Q-E로 마무리하세요.", "yone": "요네가 Q3타를 시전할 때 판테온이 방패 돌격(E)으로 무효화하고 W로 기절시켜 킬각을 내세요."],
            tips: ["판테온의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "fiddlesticks",
            name: "피들스틱",
            englishName: "Fiddlesticks",
            initial: "피",
            accentHex: 0x943426,
            roles: [.jungle, .sup],
            tier: "2티어",
            baseScore: 50.85,
            tags: [.burst, .peel],
            build: CoreBuild(
                keystoneRune: "감전",
                runeTree: "지배 · 영감 (궁극의 사냥꾼 / 비열한 한 방)",
                coreItems: ["악의", "그림자불꽃", "존야의 모래시계"],
                boots: "마법사의 신발",
                spells: ["점멸", "강타"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["qiyana": 2.49, "graves": 2.42, "talon": 2.31, "khazix": 2.13, "ivern": 1.97, "skarner": 1.87, "vi": -2.16, "reksai": -2.03, "zyra": -2.03, "zaahen": -1.95, "shyvana": -1.55, "briar": -1.53],
            synergies: [:],
            specificMatchupNotes: ["viego": "비에고의 Q를 허수아비로 흘리고 W로 시야를 차단한 뒤 R로 공포를 걸어 체력이 적은 비에고를 끊으세요.", "masteryi": "허수아비로 와드를 제거하고, 시야 밖에서 까마귀 폭풍(R)으로 공포를 걸어 도망치게 만든 뒤 존야로 폭딜을 버텨내세요."],
            tips: ["피들스틱의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "fiora",
            name: "피오라",
            englishName: "Fiora",
            initial: "피",
            accentHex: 0xA74267,
            roles: [.top],
            tier: "2티어",
            baseScore: 50.73,
            tags: [.bruiser, .assassin, .pick],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 결의 (뼈 방패 / 과잉성장)",
                coreItems: ["굶주린 히드라", "삼위일체", "죽음의 무도"],
                boots: "판금 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["kled": 4.78, "ksante": 3.49, "yorick": 3.35, "yone": 3.01, "mordekaiser": 3.00, "drmundo": 2.95, "malphite": -2.90, "sett": -2.78, "heimerdinger": -2.53, "ryze": -2.49, "poppy": -2.49, "warwick": -2.08],
            synergies: [:],
            specificMatchupNotes: ["aatrox": "피오라는 아트록스의 Q 찌르기를 안쪽으로 파고들어 무효화하고, W 응수로 역기절을 노리세요.", "ksante": "크산테의 정직한 스킬을 응수(W)로 역기절시키고 맞궁(R)으로 압도하세요.", "mordekaiser": "모데카이저 궁극기(R) 시전 모션에 응수(W)를 맞춰 무효화하고 Q로 딜을 피하세요.", "ornn": "오른의 W는 저지 불가이므로 응수로 평타를 반사해 불안정 표식을 터뜨리고, 패시브로 방어 아이템을 빠르게 올려주세요.", "chogath": "초가스의 패시브 스택을 쌓기 전에 E 슬로우로 접근해 W 침묵과 평타로 급소를 때리세요. 패시브 6스택 전에 점멸로 접근해 R로 킬각을 잡거나 응수(W)로 CC를 반사하세요.", "kled": "클레드의 버럭!(W)은 1~2레벨에 찍지 말고 교전 직전에 찍어 폭딜을 줄이세요."],
            tips: ["피오라의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "fizz",
            name: "피즈",
            englishName: "Fizz",
            initial: "피",
            accentHex: 0x3B7494,
            roles: [.mid],
            tier: "2티어",
            baseScore: 51.26,
            tags: [.assassin, .pick, .bruiser],
            build: CoreBuild(
                keystoneRune: "감전",
                runeTree: "지배 · 정밀 (침착 / 최후의 일격)",
                coreItems: ["리치베인", "존야의 모래시계", "라바돈의 죽음모자"],
                boots: "명석함의 아이오니아 장화",
                spells: ["점멸", "점화"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["aurelionsol": 4.80, "syndra": 4.09, "velkoz": 3.19, "viktor": 2.84, "xerath": 2.71, "katarina": 2.33, "akali": -2.36, "sylas": -2.27, "kassadin": -2.27, "diana": -2.26, "vex": -1.75, "vladimir": -1.56],
            synergies: [:],
            specificMatchupNotes: ["syndra": "신드라 W-E 콤보 시 재간둥이로 피하고 Q로 진입해 감전 딜교를 넣으세요.", "viktor": "피즈의 Q로 빅토르의 보호막을 무시하고 재간둥이로 피한 뒤 Q-평-W 감전으로 역공을 가세요.", "lux": "럭스의 E로 슬로우와 시야를 확보한 뒤 Q로 거리를 좁히고, R로 거리를 벌리며 Q-평-W 감전 콤보로 킬각을 잡아야 합니다.", "mel": "멜의 W는 피즈의 Q-평-W를 되받아치니 3레벨 이후 Q-평-W로 딜교 후 즉시 E로 거리를 벌리세요. 패시브 스택이 쌓이면 Q로 꾸준히 포킹하며 스택을 억제하세요.", "veigar": "피즈는 Q-평-W로 딜교를 하며 미니언을 맞히고, 베이가의 E로 좁은 길목을 막아 역공을 가하세요.", "xerath": "제라스의 Q 패시브가 재충전되기 전 평타로 거리를 좁히세요. 미끼 뿌리기(R)를 Q로 연계해 W 슬로우를 맞기 전에 킬각을 잡으세요.", "anivia": "애니비아가 R로 웨이브를 지우는 타이밍에 R을 사용해 상어 크기를 최대화하세요. Q-평-W 감전 콤보로 빙결 상태에 추가 피해를 입히고 동상(E)까지 연계하세요.", "aurelionsol": "아우렐리온 솔의 Q로 체력을 깎아둔 뒤 E 장판 안에서 웨이브를 수급하고, 라일라이 1코어 완료 시 W로 킬각을 잡아야 합니다.", "zoe": "조이의 E를 벽 너머에서 재우고 W-평-R로 빠르게 킬각을 잡으세요."],
            tips: ["피즈의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "heimerdinger",
            name: "하이머딩거",
            englishName: "Heimerdinger",
            initial: "하",
            accentHex: 0x9F7429,
            roles: [.top, .mid, .sup],
            tier: "4티어",
            baseScore: 49.57,
            tags: [.burst, .peel],
            build: CoreBuild(
                keystoneRune: "신비로운 유성",
                runeTree: "마법 · 영감 (비스킷 배달 / 우주적 통찰력)",
                coreItems: ["어둠불꽃 횃불", "라일라이의 수정홀", "존야의 모래시계"],
                boots: "마법사의 신발",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["tahmkench": 2.85, "ksante": 2.78, "fiora": 2.53, "yorick": 2.35, "volibear": 2.32, "jax": 2.32, "aurora": -3.76, "yasuo": -3.61, "gangplank": -3.60, "garen": -2.69, "gragas": -2.69, "sion": -1.70],
            synergies: [:],
            specificMatchupNotes: ["sett": "포탑을 삼각형으로 배치해 세트의 진입을 견제하고, 세트가 달려들면 E 수류탄 기절로 거리를 벌리세요.", "darius": "다리우스가 W 둔화 후 평타를 넣으려 할 때 하이머딩거가 포탑 뒤로 빠져 거리를 벌리고 Q로 회복을 차단하세요.", "volibear": "볼리베어의 Q를 포탑 3개로 피하고 E로 수류탄을 맞춰 포탑 강화 레이저로 역관광한 뒤, 장기전을 유리하게 이끌어 가세요."],
            tips: ["하이머딩거의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "hecarim",
            name: "헤카림",
            englishName: "Hecarim",
            initial: "헤",
            accentHex: 0x32B7AC,
            roles: [.jungle],
            tier: "3티어",
            baseScore: 49.72,
            tags: [.bruiser, .frontline, .engage],
            build: CoreBuild(
                keystoneRune: "정복자",
                runeTree: "정밀 · 결의",
                coreItems: ["삼위일체", "갈라진 하늘", "스테락의 도전"],
                boots: "판금 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["naafiri": 4.01, "qiyana": 2.91, "rengar": 2.57, "nocturne": 2.29, "rammus": 2.20, "zed": 1.87, "sylas": -3.94, "trundle": -2.29, "ivern": -2.17, "skarner": -2.15, "reksai": -1.80, "amumu": -1.72],
            synergies: [:],
            specificMatchupNotes: [:],
            tips: ["헤카림의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        ),
        Champion(
            id: "hwei",
            name: "흐웨이",
            englishName: "Hwei",
            initial: "흐",
            accentHex: 0x268294,
            roles: [.mid, .sup, .adc],
            tier: "2티어",
            baseScore: 51.03,
            tags: [.burst, .peel],
            build: CoreBuild(
                keystoneRune: "신비로운 유성",
                runeTree: "마법 · 정밀 (침착 / 전설: 가속)",
                coreItems: ["어둠불꽃 횃불", "지평선의 초점", "라바돈의 죽음모자"],
                boots: "명석함의 아이오니아 장화",
                spells: ["점멸", "순간이동"],
                skillMasterOrder: ["Q", "W", "E"]
            ),
            counters: ["ezreal": 4.15, "jinx": 3.82, "alistar": 3.33, "taliyah": 3.32, "pantheon": 3.23, "kayle": 2.82, "morgana": -3.58, "ekko": -3.52, "xerath": -3.48, "karma": -3.26, "pyke": -3.05, "akshan": -2.93],
            synergies: [:],
            specificMatchupNotes: ["lissandra": "리산드라의 Q 얼음 파편은 미니언을 맞춰도 뒤로 퍼지므로 흐웨이는 QE로 빠르게 웨이브를 밀고 상대가 Q를 사용하려 할 때 EE로 모아 패시브 폭발 딜을 넣으세요. E로 벽 너머에서 기습 진입한 뒤 W-셀프 궁극기(R)와 존야로 어그로 핑퐁을 하며 킬각을 잡아야 합니다."],
            tips: ["흐웨이의 핵심 스킬 쿨타임과 교전 거리를 유지하며 유리한 타이밍에만 딜교를 여세요.", "상대 핵심 스킬이 빠진 직후 과감하게 주도권을 잡고 오브젝트 시야를 먼저 확보하세요.", "한타에서는 아군 조합의 강점에 맞춰 포지션을 잡고 핵심 타겟을 집중 공략하세요."]
        )
    ]
}

// MARK: - FullCounterMatrix
enum FullCounterMatrix {
    /// 베이지안 표본 보정 + 순수 상성/실승률(6:4) 결합 카운터 지수 (양수=유리, 음수=불리)
    static func delta(for champID: String, against enemyID: String) -> Double? {
        if let v = table(for: champID)[enemyID] { return v }
        if let rev = table(for: enemyID)[champID] { return -rev }
        return nil
    }

    static func table(for champID: String) -> [String: Double] {
        switch champID {
        case "aatrox": return ["drmundo": 4.78, "nasus": 3.37, "vi": 2.79, "chogath": 2.62, "tahmkench": 2.55, "karthus": 2.37, "viego": 2.35, "sion": 2.17, "nocturne": 1.90, "talon": 1.83, "skarner": 1.81, "rengar": 1.57, "shaco": 1.56, "trundle": 1.48, "qiyana": 1.45, "rumble": 1.41, "shen": 1.35, "ryze": 1.26, "rammus": 1.21, "lillia": 1.20, "olaf": 1.20, "sylas": 1.16, "akali": 1.16, "fiddlesticks": 1.02, "tryndamere": 0.98, "khazix": 0.95, "jax": 0.94, "ornn": 0.94, "shyvana": 0.93, "zed": 0.86, "gangplank": 0.83, "camille": 0.77, "yorick": 0.76, "wukong": 0.74, "naafiri": 0.72, "reksai": 0.72, "vladimir": 0.65, "sett": 0.65, "garen": 0.54, "kled": 0.54, "zac": 0.51, "amumu": 0.45, "ksante": 0.35, "pantheon": 0.31, "renekton": 0.28, "vayne": 0.28, "yone": 0.12, "udyr": 0.09, "maokai": 0.08, "evelynn": 0.07, "nunu": -0.03, "taliyah": -0.06, "diana": -0.07, "swain": -0.07, "mordekaiser": -0.08, "sejuani": -0.13, "belveth": -0.14, "nidalee": -0.19, "ivern": -0.24, "riven": -0.27, "urgot": -0.29, "anivia": -0.32, "lissandra": -0.38, "teemo": -0.39, "kayle": -0.43, "darius": -0.46, "graves": -0.48, "yasuo": -0.48, "poppy": -0.50, "quinn": -0.52, "kayn": -0.56, "gwen": -0.59, "aurora": -0.60, "masteryi": -0.69, "gnar": -0.71, "volibear": -0.72, "zyra": -0.77, "leesin": -0.94, "kennen": -1.11, "malphite": -1.16, "kindred": -1.23, "elise": -1.26, "malzahar": -1.39, "illaoi": -1.41, "warwick": -1.46, "jarvaniv": -1.46, "briar": -1.54, "xinzhao": -1.61, "gragas": -1.73, "jayce": -1.76, "ambessa": -1.93, "heimerdinger": -1.94, "fiora": -2.02, "zaahen": -2.16, "irelia": -2.35, "singed": -2.39, "hecarim": -2.49, "ekko": -2.51]
        case "ahri": return ["malphite": 4.92, "ezreal": 4.28, "galio": 4.11, "pantheon": 4.05, "smolder": 3.95, "irelia": 2.83, "aurelionsol": 2.81, "riven": 2.64, "yone": 2.58, "azir": 2.45, "tristana": 2.05, "sion": 2.01, "ziggs": 1.89, "malzahar": 1.84, "locke": 1.36, "ryze": 1.30, "anivia": 1.22, "akali": 0.85, "syndra": 0.75, "orianna": 0.71, "talon": 0.59, "sylas": 0.53, "hwei": 0.51, "brand": 0.49, "lissandra": 0.41, "kayle": 0.40, "taliyah": 0.35, "vex": 0.27, "viktor": 0.20, "twistedfate": 0.20, "qiyana": 0.01, "kassadin": 0.00, "xerath": -0.15, "veigar": -0.21, "velkoz": -0.28, "zoe": -0.31, "akshan": -0.31, "swain": -0.39, "leblanc": -0.45, "zed": -0.45, "vladimir": -0.55, "fizz": -0.56, "lux": -0.64, "ekko": -0.71, "diana": -0.89, "annie": -0.92, "aurora": -0.96, "yasuo": -1.16, "naafiri": -1.49, "katarina": -1.51, "cassiopeia": -1.68, "mel": -2.54]
        case "akali": return ["ezreal": 4.88, "gwen": 3.54, "viktor": 3.18, "jax": 3.13, "trundle": 2.99, "locke": 2.97, "cassiopeia": 2.73, "vayne": 2.39, "irelia": 2.38, "kayle": 2.37, "fizz": 2.36, "zaahen": 2.27, "yone": 2.26, "rumble": 2.22, "olaf": 2.02, "smolder": 1.97, "ekko": 1.78, "ksante": 1.62, "darius": 1.50, "mel": 1.48, "ziggs": 1.32, "camille": 1.32, "tristana": 1.30, "azir": 1.22, "gnar": 1.19, "malphite": 1.03, "katarina": 1.03, "fiora": 0.96, "brand": 0.94, "orianna": 0.87, "naafiri": 0.54, "sylas": 0.42, "heimerdinger": 0.41, "ambessa": 0.22, "warwick": 0.14, "syndra": 0.10, "teemo": 0.08, "aurora": 0.06, "diana": 0.04, "quinn": 0.02, "annie": -0.05, "zed": -0.06, "gragas": -0.10, "singed": -0.14, "vladimir": -0.21, "leblanc": -0.23, "wukong": -0.28, "yasuo": -0.30, "mordekaiser": -0.39, "sett": -0.40, "kennen": -0.45, "maokai": -0.45, "ornn": -0.49, "qiyana": -0.53, "renekton": -0.67, "xerath": -0.70, "riven": -0.73, "anivia": -0.79, "kled": -0.81, "volibear": -0.82, "ahri": -0.85, "ryze": -0.87, "hwei": -0.96, "velkoz": -1.08, "aatrox": -1.16, "garen": -1.18, "gangplank": -1.29, "talon": -1.36, "chogath": -1.43, "aurelionsol": -1.49, "urgot": -1.50, "nasus": -1.60, "tahmkench": -1.62, "shen": -1.63, "tryndamere": -1.69, "akshan": -1.72, "poppy": -1.73, "lux": -1.76, "zoe": -1.86, "yorick": -1.95, "illaoi": -2.01, "drmundo": -2.16, "jayce": -2.16, "malzahar": -2.58, "taliyah": -2.86, "pantheon": -3.03, "kassadin": -3.11, "swain": -3.30, "galio": -3.47, "vex": -3.67, "sion": -4.05, "lissandra": -4.25, "twistedfate": -4.28, "veigar": -4.55]
        case "akshan": return ["ezreal": 6.92, "veigar": 2.95, "hwei": 2.93, "velkoz": 2.68, "leblanc": 2.65, "zoe": 2.03, "xerath": 1.87, "malzahar": 1.83, "orianna": 1.82, "akali": 1.72, "kassadin": 1.65, "aurora": 1.64, "tristana": 1.55, "smolder": 1.29, "aurelionsol": 1.25, "ryze": 1.17, "lissandra": 1.13, "taliyah": 1.06, "syndra": 0.82, "brand": 0.81, "fizz": 0.67, "katarina": 0.65, "cassiopeia": 0.65, "twistedfate": 0.55, "locke": 0.52, "naafiri": 0.47, "qiyana": 0.45, "zed": 0.42, "yone": 0.40, "irelia": 0.32, "ahri": 0.31, "ziggs": 0.01, "swain": -0.66, "galio": -0.75, "anivia": -0.79, "sion": -0.89, "viktor": -1.00, "talon": -1.06, "vladimir": -1.12, "riven": -1.24, "sylas": -1.25, "pantheon": -1.30, "ekko": -1.64, "azir": -1.77, "malphite": -1.97, "vex": -1.99, "mel": -2.04, "kayle": -2.14, "lux": -2.69, "annie": -2.79, "diana": -4.31, "yasuo": -5.93]
        case "alistar": return ["sylas": 4.89, "pantheon": 4.02, "camille": 3.23, "ashe": 3.18, "nautilus": 2.63, "zoe": 2.33, "neeko": 2.03, "yuumi": 1.84, "blitzcrank": 1.77, "maokai": 1.71, "shaco": 1.69, "shen": 1.56, "thresh": 1.39, "elise": 1.35, "tahmkench": 1.25, "zyra": 1.06, "rell": 0.99, "pyke": 0.91, "milio": 0.84, "karma": 0.70, "leblanc": 0.52, "nami": 0.35, "soraka": 0.34, "xerath": 0.28, "renata": 0.27, "rakan": 0.15, "braum": -0.02, "taric": -0.02, "leona": -0.29, "zilean": -0.44, "lulu": -0.47, "sona": -0.65, "velkoz": -0.81, "brand": -0.87, "bard": -1.09, "seraphine": -1.11, "lux": -1.45, "senna": -1.49, "morgana": -1.58, "galio": -1.69, "amumu": -2.01, "poppy": -2.22, "janna": -2.31, "swain": -2.63, "hwei": -3.33]
        case "ambessa": return ["tahmkench": 3.43, "nasus": 2.82, "rumble": 2.54, "drmundo": 2.45, "lillia": 2.13, "yasuo": 1.95, "aatrox": 1.93, "mordekaiser": 1.79, "gragas": 1.40, "sejuani": 1.26, "sion": 1.23, "ksante": 1.23, "aurora": 1.10, "urgot": 1.05, "zed": 1.04, "sett": 1.01, "locke": 0.89, "vladimir": 0.87, "gwen": 0.86, "chogath": 0.80, "jayce": 0.77, "naafiri": 0.57, "elise": 0.57, "kayn": 0.53, "anivia": 0.39, "gnar": 0.37, "ornn": 0.31, "malzahar": 0.30, "ekko": 0.23, "sylas": 0.22, "garen": 0.18, "yorick": 0.16, "zac": 0.13, "darius": 0.12, "talon": 0.08, "illaoi": -0.03, "reksai": -0.14, "yone": -0.16, "rammus": -0.17, "ivern": -0.17, "akali": -0.22, "vayne": -0.23, "skarner": -0.23, "fiora": -0.27, "zaahen": -0.30, "olaf": -0.32, "malphite": -0.33, "hecarim": -0.35, "belveth": -0.44, "jax": -0.48, "maokai": -0.48, "shaco": -0.49, "heimerdinger": -0.54, "fiddlesticks": -0.59, "kayle": -0.68, "rengar": -0.69, "vi": -0.82, "viego": -0.90, "briar": -0.98, "trundle": -1.03, "kled": -1.09, "leesin": -1.17, "volibear": -1.18, "evelynn": -1.18, "lissandra": -1.27, "taliyah": -1.32, "amumu": -1.35, "udyr": -1.35, "graves": -1.51, "nidalee": -1.58, "swain": -1.64, "qiyana": -1.74, "poppy": -1.82, "riven": -1.86, "renekton": -1.87, "shyvana": -1.89, "karthus": -1.89, "pantheon": -1.99, "jarvaniv": -1.99, "nocturne": -2.03, "kindred": -2.04, "gangplank": -2.06, "khazix": -2.08, "singed": -2.09, "kennen": -2.11, "nunu": -2.15, "diana": -2.18, "ryze": -2.26, "xinzhao": -2.34, "teemo": -2.51, "wukong": -2.52, "quinn": -2.59, "tryndamere": -2.69, "zyra": -2.78, "masteryi": -2.86, "shen": -2.91, "warwick": -3.14, "irelia": -3.69, "camille": -4.04]
        case "amumu": return ["lulu": 3.37, "xinzhao": 2.43, "taliyah": 2.33, "viego": 2.25, "nautilus": 2.24, "nami": 2.22, "nidalee": 2.12, "xerath": 2.12, "alistar": 2.01, "yuumi": 1.79, "hecarim": 1.72, "udyr": 1.37, "ambessa": 1.35, "karma": 1.30, "rell": 1.26, "belveth": 1.15, "camille": 1.13, "skarner": 1.12, "bard": 1.09, "sona": 1.08, "diana": 1.06, "evelynn": 1.02, "pantheon": 0.98, "vi": 0.96, "senna": 0.90, "rammus": 0.88, "briar": 0.83, "masteryi": 0.82, "warwick": 0.81, "gragas": 0.78, "velkoz": 0.77, "quinn": 0.73, "talon": 0.72, "volibear": 0.68, "milio": 0.65, "malphite": 0.65, "locke": 0.63, "drmundo": 0.60, "teemo": 0.57, "jax": 0.53, "ashe": 0.53, "zyra": 0.50, "lux": 0.47, "reksai": 0.40, "naafiri": 0.38, "morgana": 0.38, "kindred": 0.31, "fizz": 0.31, "sejuani": 0.29, "pyke": 0.22, "ekko": 0.12, "graves": 0.08, "zilean": 0.08, "qiyana": 0.06, "zed": 0.06, "maokai": 0.05, "swain": -0.07, "rengar": -0.14, "trundle": -0.16, "darius": -0.18, "wukong": -0.20, "tahmkench": -0.20, "leona": -0.21, "nunu": -0.23, "khazix": -0.25, "galio": -0.33, "blitzcrank": -0.36, "seraphine": -0.43, "aatrox": -0.45, "brand": -0.48, "lillia": -0.49, "leesin": -0.50, "nocturne": -0.51, "janna": -0.51, "poppy": -0.60, "braum": -0.65, "shaco": -0.65, "taric": -0.67, "ivern": -0.74, "renata": -0.80, "thresh": -0.84, "rakan": -0.86, "neeko": -0.90, "sion": -0.99, "jayce": -1.17, "soraka": -1.22, "jarvaniv": -1.34, "sylas": -1.35, "shyvana": -1.44, "zac": -1.56, "fiddlesticks": -1.65, "karthus": -1.84, "zaahen": -1.92, "gwen": -1.93, "elise": -1.94, "kayn": -2.27, "chogath": -2.46]
        case "anivia": return ["ezreal": 3.54, "renekton": 3.51, "illaoi": 3.07, "vex": 2.84, "chogath": 2.58, "darius": 2.52, "lissandra": 2.40, "malphite": 2.30, "viktor": 2.19, "vladimir": 2.19, "volibear": 2.09, "camille": 2.04, "gnar": 1.99, "singed": 1.82, "mordekaiser": 1.58, "syndra": 1.46, "taliyah": 1.40, "nasus": 1.34, "annie": 1.25, "jayce": 1.25, "trundle": 1.22, "cassiopeia": 1.12, "fiora": 1.08, "vayne": 1.07, "drmundo": 1.03, "azir": 0.96, "irelia": 0.90, "gwen": 0.84, "gangplank": 0.84, "ryze": 0.84, "ornn": 0.83, "garen": 0.82, "tristana": 0.80, "akali": 0.79, "akshan": 0.79, "shen": 0.77, "orianna": 0.69, "urgot": 0.66, "locke": 0.65, "galio": 0.62, "diana": 0.60, "yone": 0.57, "kennen": 0.56, "yorick": 0.52, "warwick": 0.48, "rumble": 0.41, "heimerdinger": 0.41, "teemo": 0.33, "aatrox": 0.32, "tahmkench": 0.29, "talon": 0.27, "mel": 0.26, "smolder": 0.25, "kled": 0.23, "velkoz": 0.19, "zaahen": 0.18, "sett": 0.11, "sion": 0.08, "qiyana": 0.05, "kayle": 0.02, "fizz": 0.01, "pantheon": -0.13, "lux": -0.18, "olaf": -0.23, "katarina": -0.24, "zoe": -0.29, "swain": -0.31, "ekko": -0.35, "ambessa": -0.39, "quinn": -0.44, "malzahar": -0.50, "brand": -0.51, "jax": -0.52, "kassadin": -0.55, "riven": -0.59, "yasuo": -0.65, "leblanc": -0.68, "hwei": -0.80, "ksante": -0.80, "zed": -0.81, "veigar": -0.85, "aurora": -0.85, "tryndamere": -0.85, "sylas": -1.07, "gragas": -1.14, "ahri": -1.22, "twistedfate": -1.27, "naafiri": -1.37, "xerath": -1.47, "aurelionsol": -1.60, "ziggs": -2.40]
        case "annie": return ["ezreal": 5.57, "yone": 3.97, "irelia": 3.56, "taliyah": 3.52, "yasuo": 3.48, "tristana": 2.88, "akshan": 2.79, "vladimir": 2.52, "malzahar": 2.28, "vex": 1.74, "kayle": 1.57, "brand": 1.15, "lissandra": 1.14, "riven": 1.00, "locke": 0.97, "sylas": 0.93, "ahri": 0.92, "orianna": 0.84, "mel": 0.82, "pantheon": 0.76, "ryze": 0.67, "twistedfate": 0.54, "viktor": 0.49, "aurelionsol": 0.49, "zed": 0.43, "smolder": 0.34, "qiyana": 0.29, "katarina": 0.27, "malphite": 0.23, "cassiopeia": 0.21, "talon": 0.17, "zoe": 0.07, "akali": 0.05, "hwei": -0.03, "veigar": -0.40, "ziggs": -0.43, "aurora": -0.48, "leblanc": -0.73, "velkoz": -0.77, "kassadin": -0.83, "naafiri": -1.05, "azir": -1.07, "galio": -1.08, "swain": -1.14, "sion": -1.14, "ekko": -1.22, "fizz": -1.22, "anivia": -1.25, "syndra": -1.36, "lux": -1.89, "xerath": -2.32, "diana": -3.30]
        case "aphelios": return ["ezreal": 3.40, "vayne": 3.22, "kaisa": 1.88, "tristana": 1.32, "sivir": 1.25, "kalista": 1.19, "smolder": 1.12, "kogmaw": 0.89, "zeri": 0.49, "lucian": 0.45, "draven": 0.34, "caitlyn": 0.07, "varus": 0.03, "jhin": -0.03, "yunara": -0.03, "xayah": -0.56, "jinx": -0.65, "corki": -0.77, "syndra": -0.80, "twitch": -0.98, "hwei": -1.11, "veigar": -1.43, "ziggs": -1.48, "swain": -1.67, "katarina": -1.67, "samira": -1.89, "ashe": -2.07, "nilah": -2.22, "viktor": -2.51, "missfortune": -2.56, "yasuo": -3.03, "mel": -3.04, "xerath": -3.45, "velkoz": -3.71, "aurelionsol": -3.95, "karthus": -5.36]
        case "ashe": return ["aphelios": 2.07, "ezreal": 1.96, "xayah": 1.47, "smolder": 1.07, "sivir": 0.99, "vayne": 0.97, "varus": 0.88, "caitlyn": 0.63, "draven": 0.57, "kaisa": 0.32, "lucian": 0.18, "jinx": 0.14, "missfortune": 0.12, "poppy": 0.04, "morgana": 0.03, "brand": -0.02, "corki": -0.02, "mel": -0.15, "zoe": -0.15, "neeko": -0.25, "shaco": -0.25, "pantheon": -0.31, "nilah": -0.38, "camille": -0.44, "samira": -0.46, "leblanc": -0.49, "jhin": -0.51, "amumu": -0.53, "yunara": -0.55, "sylas": -0.62, "senna": -0.67, "zeri": -0.74, "kogmaw": -0.93, "tristana": -1.03, "taric": -1.03, "maokai": -1.06, "kalista": -1.14, "katarina": -1.33, "viktor": -1.35, "twitch": -1.40, "renata": -1.42, "galio": -1.53, "janna": -1.58, "seraphine": -1.66, "syndra": -1.70, "milio": -1.76, "rakan": -1.77, "ziggs": -1.88, "tahmkench": -1.88, "rell": -1.90, "zyra": -1.96, "hwei": -2.00, "aurelionsol": -2.06, "swain": -2.21, "xerath": -2.21, "zilean": -2.44, "blitzcrank": -2.51, "veigar": -2.57, "lux": -2.58, "nami": -2.65, "velkoz": -2.94, "pyke": -3.04, "leona": -3.07, "bard": -3.13, "alistar": -3.18, "sona": -3.20, "braum": -3.30, "soraka": -3.53, "nautilus": -3.70, "karma": -3.76, "yuumi": -3.99, "lulu": -4.30, "karthus": -4.63, "yasuo": -4.79, "thresh": -6.40]
        case "aurelionsol": return ["aphelios": 3.95, "yunara": 3.94, "sivir": 3.71, "ezreal": 3.57, "jhin": 3.35, "mel": 3.32, "syndra": 3.22, "malzahar": 2.56, "kayle": 2.33, "kalista": 2.25, "vladimir": 2.14, "locke": 2.13, "yasuo": 2.06, "ashe": 2.06, "orianna": 1.95, "diana": 1.62, "anivia": 1.60, "akali": 1.49, "missfortune": 1.48, "veigar": 1.48, "draven": 1.40, "corki": 1.33, "twitch": 1.28, "irelia": 1.27, "viktor": 1.12, "varus": 1.07, "azir": 1.04, "caitlyn": 0.96, "ryze": 0.87, "sion": 0.87, "brand": 0.85, "ziggs": 0.82, "kogmaw": 0.64, "malphite": 0.49, "smolder": 0.48, "lucian": 0.47, "jinx": 0.47, "sylas": 0.45, "twistedfate": 0.44, "qiyana": 0.43, "xerath": 0.33, "talon": 0.33, "kaisa": 0.29, "aurora": 0.22, "nilah": 0.20, "cassiopeia": 0.20, "pantheon": 0.20, "lux": 0.07, "lissandra": 0.04, "zoe": 0.02, "katarina": -0.01, "taliyah": -0.04, "zeri": -0.06, "riven": -0.12, "vayne": -0.34, "zed": -0.43, "annie": -0.49, "samira": -0.51, "leblanc": -0.75, "swain": -0.90, "vex": -1.00, "kassadin": -1.05, "naafiri": -1.08, "xayah": -1.14, "akshan": -1.25, "hwei": -1.33, "velkoz": -1.51, "tristana": -1.65, "galio": -1.71, "ekko": -2.03, "ahri": -2.81, "fizz": -4.80, "yone": -7.20]
        case "aurora": return ["ezreal": 4.42, "heimerdinger": 3.76, "renekton": 2.67, "kayle": 2.39, "darius": 2.06, "vladimir": 1.90, "sylas": 1.89, "irelia": 1.85, "rumble": 1.81, "tristana": 1.70, "yone": 1.67, "viktor": 1.54, "twistedfate": 1.40, "sion": 1.37, "volibear": 1.36, "sett": 1.28, "jax": 1.26, "drmundo": 1.15, "hwei": 1.14, "leblanc": 1.13, "zaahen": 1.12, "ahri": 0.96, "diana": 0.95, "smolder": 0.88, "anivia": 0.85, "ksante": 0.79, "lissandra": 0.76, "velkoz": 0.66, "tahmkench": 0.63, "aatrox": 0.60, "kennen": 0.52, "ryze": 0.50, "cassiopeia": 0.49, "annie": 0.48, "illaoi": 0.46, "shen": 0.43, "vayne": 0.42, "mordekaiser": 0.37, "naafiri": 0.36, "locke": 0.36, "galio": 0.30, "lux": 0.28, "garen": 0.27, "singed": 0.27, "olaf": 0.27, "gnar": 0.26, "azir": 0.22, "wukong": 0.22, "orianna": 0.20, "ekko": 0.15, "tryndamere": 0.15, "yasuo": 0.13, "trundle": 0.04, "quinn": 0.00, "akali": -0.06, "kled": -0.08, "xerath": -0.13, "aurelionsol": -0.22, "ziggs": -0.25, "nasus": -0.26, "vex": -0.30, "pantheon": -0.31, "gwen": -0.43, "poppy": -0.45, "mel": -0.56, "urgot": -0.57, "camille": -0.63, "riven": -0.65, "malzahar": -0.65, "kassadin": -0.71, "talon": -0.76, "zed": -0.77, "ornn": -0.88, "veigar": -0.91, "syndra": -0.92, "warwick": -0.92, "brand": -0.95, "fizz": -0.96, "chogath": -1.04, "qiyana": -1.08, "ambessa": -1.10, "malphite": -1.15, "gangplank": -1.34, "taliyah": -1.35, "yorick": -1.59, "jayce": -1.60, "akshan": -1.64, "gragas": -1.67, "teemo": -1.69, "fiora": -1.91, "zoe": -1.92, "swain": -2.20, "katarina": -3.85]
        case "azir": return ["yasuo": 4.81, "ezreal": 3.24, "irelia": 2.27, "lissandra": 2.20, "akshan": 1.77, "ryze": 1.70, "mel": 1.57, "annie": 1.07, "riven": 1.07, "smolder": 0.93, "fizz": 0.88, "naafiri": 0.80, "diana": 0.74, "swain": 0.60, "orianna": 0.60, "kayle": 0.59, "pantheon": 0.42, "qiyana": 0.35, "vladimir": 0.32, "malphite": 0.21, "ziggs": 0.04, "katarina": -0.03, "malzahar": -0.10, "aurora": -0.22, "zed": -0.28, "talon": -0.44, "zoe": -0.52, "tristana": -0.53, "velkoz": -0.60, "sylas": -0.83, "yone": -0.89, "locke": -0.95, "anivia": -0.96, "galio": -1.01, "aurelionsol": -1.04, "cassiopeia": -1.09, "viktor": -1.19, "akali": -1.22, "taliyah": -1.38, "syndra": -1.60, "hwei": -1.68, "sion": -1.72, "veigar": -1.73, "vex": -1.73, "brand": -1.76, "twistedfate": -1.88, "kassadin": -2.20, "ahri": -2.45, "lux": -2.55, "leblanc": -2.82, "ekko": -3.46, "xerath": -4.85]
        case "bard": return ["leblanc": 3.29, "ashe": 3.13, "xerath": 2.39, "brand": 2.28, "lux": 1.68, "shaco": 1.16, "alistar": 1.09, "sylas": 0.89, "karma": 0.74, "seraphine": 0.71, "shen": 0.71, "velkoz": 0.70, "taric": 0.65, "camille": 0.53, "morgana": 0.43, "braum": 0.42, "yuumi": 0.26, "zoe": 0.19, "rakan": 0.13, "nami": 0.12, "pantheon": -0.03, "milio": -0.07, "poppy": -0.07, "soraka": -0.08, "renata": -0.14, "zilean": -0.16, "janna": -0.17, "neeko": -0.22, "leona": -0.22, "hwei": -0.28, "pyke": -0.41, "zyra": -0.41, "nautilus": -0.42, "maokai": -0.49, "senna": -0.56, "lulu": -0.71, "rell": -0.73, "tahmkench": -0.84, "sona": -1.09, "amumu": -1.09, "galio": -1.17, "thresh": -1.29, "elise": -1.33, "blitzcrank": -1.46, "swain": -1.70]
        case "belveth": return ["jayce": 5.67, "nocturne": 3.66, "zed": 3.29, "qiyana": 2.14, "khazix": 2.08, "karthus": 1.89, "kayn": 1.88, "fizz": 1.83, "maokai": 1.82, "zaahen": 1.81, "talon": 1.80, "leesin": 1.79, "naafiri": 1.75, "skarner": 1.69, "rengar": 1.60, "gwen": 1.49, "pantheon": 1.44, "warwick": 1.32, "nunu": 1.12, "diana": 0.99, "locke": 0.99, "lillia": 0.92, "viego": 0.86, "fiddlesticks": 0.75, "nidalee": 0.73, "briar": 0.69, "drmundo": 0.62, "trundle": 0.62, "zyra": 0.45, "ambessa": 0.44, "malphite": 0.28, "sylas": 0.26, "udyr": 0.17, "aatrox": 0.14, "vi": -0.17, "masteryi": -0.32, "shaco": -0.34, "ekko": -0.34, "volibear": -0.36, "graves": -0.44, "gragas": -0.45, "hecarim": -0.47, "chogath": -0.56, "quinn": -0.57, "teemo": -0.62, "xinzhao": -0.72, "taliyah": -0.99, "shyvana": -1.05, "sejuani": -1.05, "amumu": -1.15, "jarvaniv": -1.17, "sion": -1.25, "ivern": -1.31, "elise": -1.43, "evelynn": -1.50, "wukong": -1.62, "rammus": -1.65, "reksai": -1.84, "zac": -1.94, "jax": -2.08, "darius": -2.19, "kindred": -2.80]
        case "blitzcrank": return ["milio": 2.78, "pantheon": 2.77, "karma": 2.73, "ashe": 2.51, "velkoz": 2.20, "xerath": 2.00, "zoe": 2.00, "lux": 1.98, "yuumi": 1.82, "senna": 1.77, "sylas": 1.75, "camille": 1.67, "brand": 1.62, "lulu": 1.55, "nami": 1.47, "bard": 1.46, "zyra": 1.09, "shaco": 1.00, "morgana": 0.99, "janna": 0.95, "soraka": 0.79, "pyke": 0.77, "elise": 0.66, "shen": 0.44, "amumu": 0.36, "hwei": 0.29, "leblanc": 0.16, "tahmkench": -0.00, "swain": -0.01, "poppy": -0.02, "neeko": -0.12, "thresh": -0.22, "nautilus": -0.24, "renata": -0.41, "galio": -0.49, "sona": -0.58, "seraphine": -1.05, "maokai": -1.08, "zilean": -1.27, "rell": -1.39, "taric": -1.70, "alistar": -1.77, "leona": -2.73, "rakan": -2.92, "braum": -2.97]
        case "brand": return ["yone": 2.59, "vex": 2.27, "viktor": 2.21, "pantheon": 2.06, "azir": 1.76, "morgana": 1.46, "thresh": 1.20, "irelia": 1.20, "galio": 1.18, "lissandra": 1.17, "milio": 1.12, "orianna": 1.11, "locke": 1.02, "sylas": 0.96, "aurora": 0.95, "shaco": 0.94, "alistar": 0.87, "qiyana": 0.82, "braum": 0.73, "vladimir": 0.72, "rakan": 0.55, "swain": 0.54, "yasuo": 0.53, "anivia": 0.51, "amumu": 0.48, "mel": 0.42, "ryze": 0.41, "zoe": 0.32, "veigar": 0.25, "twistedfate": 0.18, "camille": 0.10, "hwei": 0.09, "pyke": 0.03, "malzahar": 0.02, "ashe": 0.02, "renata": -0.06, "ekko": -0.16, "katarina": -0.19, "nami": -0.22, "rell": -0.23, "zed": -0.23, "nautilus": -0.25, "leona": -0.39, "poppy": -0.41, "neeko": -0.43, "senna": -0.47, "sona": -0.47, "ahri": -0.49, "kassadin": -0.54, "talon": -0.66, "taric": -0.73, "elise": -0.80, "akshan": -0.81, "taliyah": -0.81, "aurelionsol": -0.85, "seraphine": -0.87, "soraka": -0.87, "akali": -0.94, "fizz": -0.95, "shen": -1.06, "lulu": -1.09, "diana": -1.15, "annie": -1.15, "syndra": -1.20, "tahmkench": -1.28, "leblanc": -1.34, "janna": -1.40, "velkoz": -1.53, "blitzcrank": -1.62, "maokai": -1.63, "lux": -1.95, "karma": -2.10, "bard": -2.28, "zyra": -2.32, "zilean": -2.34, "yuumi": -2.89, "xerath": -3.15]
        case "braum": return ["sylas": 3.64, "maokai": 3.53, "ashe": 3.30, "blitzcrank": 2.97, "shaco": 2.78, "tahmkench": 2.71, "nautilus": 2.54, "yuumi": 2.28, "camille": 2.28, "shen": 2.16, "karma": 2.01, "pantheon": 1.74, "elise": 1.67, "zoe": 1.55, "lulu": 1.42, "nami": 1.12, "thresh": 1.04, "renata": 0.84, "milio": 0.69, "amumu": 0.65, "galio": 0.42, "lux": 0.31, "leona": 0.31, "soraka": 0.16, "alistar": 0.02, "pyke": -0.04, "leblanc": -0.05, "swain": -0.19, "xerath": -0.30, "poppy": -0.32, "neeko": -0.36, "janna": -0.36, "bard": -0.42, "seraphine": -0.45, "velkoz": -0.68, "taric": -0.68, "brand": -0.73, "hwei": -0.80, "senna": -1.28, "zyra": -1.33, "sona": -1.60, "morgana": -1.66, "rell": -1.68, "rakan": -2.40, "zilean": -2.78]
        case "briar": return ["jayce": 3.09, "qiyana": 2.97, "diana": 2.72, "gwen": 2.56, "locke": 2.37, "vi": 2.19, "zed": 2.14, "rengar": 1.97, "sylas": 1.95, "taliyah": 1.68, "skarner": 1.57, "aatrox": 1.54, "fiddlesticks": 1.53, "gragas": 1.46, "zac": 1.44, "leesin": 1.32, "xinzhao": 1.30, "jarvaniv": 1.29, "lillia": 1.27, "evelynn": 1.20, "ekko": 1.16, "naafiri": 1.09, "sejuani": 1.09, "ambessa": 0.98, "shaco": 0.51, "nunu": 0.46, "kindred": 0.46, "shyvana": 0.42, "warwick": 0.37, "nocturne": 0.36, "elise": 0.33, "kayn": 0.32, "ivern": 0.25, "viego": 0.14, "udyr": 0.07, "fizz": -0.08, "sion": -0.10, "khazix": -0.21, "quinn": -0.44, "maokai": -0.45, "chogath": -0.45, "talon": -0.48, "nidalee": -0.54, "malphite": -0.59, "hecarim": -0.64, "pantheon": -0.67, "belveth": -0.69, "drmundo": -0.71, "jax": -0.78, "amumu": -0.83, "volibear": -1.18, "graves": -1.25, "teemo": -1.28, "reksai": -1.29, "darius": -1.37, "trundle": -1.37, "wukong": -1.53, "rammus": -1.56, "karthus": -1.98, "masteryi": -2.08, "zyra": -2.16, "zaahen": -2.96]
        case "caitlyn": return ["yunara": 1.54, "ezreal": 1.10, "corki": 0.96, "kalista": 0.68, "zeri": 0.65, "lucian": 0.47, "xayah": 0.32, "vayne": 0.21, "draven": 0.17, "aphelios": -0.07, "tristana": -0.16, "varus": -0.29, "samira": -0.38, "kogmaw": -0.41, "ashe": -0.63, "twitch": -0.76, "sivir": -0.77, "kaisa": -0.81, "syndra": -0.81, "jinx": -0.92, "aurelionsol": -0.96, "missfortune": -1.08, "smolder": -1.14, "nilah": -1.16, "karthus": -1.34, "jhin": -1.39, "hwei": -1.67, "veigar": -2.22, "ziggs": -2.66, "katarina": -2.72, "mel": -3.01, "yasuo": -3.11, "viktor": -3.65, "xerath": -3.75, "swain": -4.39, "velkoz": -5.49]
        case "camille": return ["garen": 4.64, "ambessa": 4.04, "yasuo": 2.85, "olaf": 2.65, "yone": 2.62, "vladimir": 2.50, "trundle": 1.75, "gnar": 1.66, "jayce": 1.63, "kennen": 1.60, "irelia": 1.54, "sion": 1.47, "ksante": 1.04, "fiora": 1.00, "xerath": 0.99, "tryndamere": 0.83, "nasus": 0.82, "gragas": 0.79, "sylas": 0.75, "gangplank": 0.63, "aurora": 0.63, "kayle": 0.60, "vayne": 0.57, "zaahen": 0.57, "chogath": 0.54, "ashe": 0.44, "riven": 0.38, "hwei": 0.37, "poppy": 0.30, "ornn": 0.16, "yorick": 0.16, "mordekaiser": 0.15, "velkoz": 0.14, "lux": 0.12, "singed": 0.08, "heimerdinger": 0.07, "brand": -0.10, "yuumi": -0.15, "quinn": -0.20, "illaoi": -0.21, "morgana": -0.33, "ryze": -0.35, "urgot": -0.46, "tahmkench": -0.48, "bard": -0.53, "renekton": -0.59, "rumble": -0.64, "malzahar": -0.64, "teemo": -0.70, "volibear": -0.74, "malphite": -0.75, "aatrox": -0.77, "lissandra": -0.88, "sett": -0.90, "pantheon": -0.98, "drmundo": -1.06, "shaco": -1.06, "karma": -1.10, "amumu": -1.13, "kled": -1.17, "senna": -1.18, "janna": -1.21, "neeko": -1.25, "gwen": -1.30, "akali": -1.32, "rell": -1.33, "pyke": -1.34, "taric": -1.66, "blitzcrank": -1.67, "wukong": -1.83, "elise": -1.91, "leona": -1.95, "swain": -2.00, "jax": -2.03, "anivia": -2.04, "milio": -2.09, "warwick": -2.09, "renata": -2.27, "braum": -2.28, "shen": -2.32, "soraka": -2.34, "darius": -2.40, "thresh": -2.56, "nami": -2.64, "seraphine": -2.77, "sona": -2.88, "maokai": -3.00, "alistar": -3.23, "zyra": -3.30, "zilean": -3.39, "galio": -3.50, "nautilus": -3.67, "rakan": -4.16, "lulu": -6.49]
        case "cassiopeia": return ["ezreal": 2.31, "ryze": 1.72, "mel": 1.69, "ahri": 1.68, "vex": 1.46, "azir": 1.09, "twistedfate": 1.08, "kayle": 0.67, "tristana": 0.62, "riven": 0.56, "locke": 0.52, "yasuo": 0.49, "kassadin": 0.40, "yone": 0.39, "lux": 0.27, "sylas": 0.25, "malphite": 0.19, "zed": 0.18, "katarina": 0.16, "vladimir": 0.08, "sion": 0.04, "irelia": -0.07, "leblanc": -0.18, "aurelionsol": -0.20, "annie": -0.21, "ziggs": -0.40, "naafiri": -0.42, "lissandra": -0.42, "aurora": -0.49, "xerath": -0.50, "diana": -0.55, "qiyana": -0.61, "akshan": -0.65, "pantheon": -0.66, "ekko": -0.88, "galio": -0.90, "orianna": -0.94, "malzahar": -1.07, "velkoz": -1.09, "swain": -1.10, "anivia": -1.12, "talon": -1.18, "veigar": -1.48, "fizz": -1.52, "hwei": -1.54, "zoe": -1.75, "viktor": -2.04, "taliyah": -2.34, "akali": -2.73, "syndra": -3.86]
        case "chogath": return ["qiyana": 4.40, "malphite": 4.31, "jax": 3.60, "riven": 3.33, "zed": 3.21, "hecarim": 3.08, "talon": 3.00, "nunu": 2.99, "fiddlesticks": 2.97, "jayce": 2.84, "amumu": 2.46, "leesin": 2.42, "masteryi": 2.40, "rengar": 2.23, "khazix": 2.22, "diana": 2.21, "vayne": 1.96, "karthus": 1.93, "garen": 1.89, "nocturne": 1.89, "rumble": 1.72, "jarvaniv": 1.72, "wukong": 1.69, "evelynn": 1.64, "renekton": 1.62, "heimerdinger": 1.61, "gnar": 1.55, "kayle": 1.48, "akali": 1.43, "vladimir": 1.40, "graves": 1.20, "teemo": 1.20, "rammus": 1.16, "pantheon": 1.09, "kindred": 1.08, "reksai": 1.04, "aurora": 1.04, "xinzhao": 0.99, "warwick": 0.99, "zac": 0.89, "viego": 0.85, "vi": 0.82, "gragas": 0.70, "taliyah": 0.69, "naafiri": 0.68, "sion": 0.59, "zyra": 0.58, "belveth": 0.56, "darius": 0.45, "briar": 0.45, "lissandra": 0.41, "yasuo": 0.37, "nasus": 0.33, "zaahen": 0.29, "ryze": 0.28, "malzahar": 0.27, "poppy": 0.25, "maokai": 0.24, "elise": 0.17, "gangplank": -0.01, "kennen": -0.14, "singed": -0.16, "skarner": -0.17, "volibear": -0.24, "tryndamere": -0.24, "nidalee": -0.30, "yorick": -0.39, "ivern": -0.49, "udyr": -0.52, "shen": -0.53, "camille": -0.54, "shyvana": -0.60, "sejuani": -0.65, "sylas": -0.67, "shaco": -0.67, "ambessa": -0.80, "olaf": -0.80, "ekko": -0.83, "fiora": -1.03, "ksante": -1.04, "illaoi": -1.08, "kled": -1.10, "urgot": -1.19, "kayn": -1.20, "trundle": -1.22, "sett": -1.38, "yone": -1.42, "gwen": -1.54, "quinn": -1.67, "irelia": -1.80, "tahmkench": -2.00, "lillia": -2.50, "anivia": -2.58, "aatrox": -2.62, "swain": -2.72, "drmundo": -3.41, "mordekaiser": -3.43, "ornn": -5.90]
        case "corki": return ["nilah": 2.38, "twitch": 2.24, "kalista": 1.86, "samira": 1.82, "ezreal": 1.72, "vayne": 1.70, "yasuo": 1.59, "katarina": 1.55, "yunara": 1.22, "kaisa": 1.16, "missfortune": 0.80, "aphelios": 0.77, "jinx": 0.57, "draven": 0.32, "tristana": 0.23, "lucian": 0.18, "viktor": 0.13, "ashe": 0.02, "zeri": -0.03, "mel": -0.07, "veigar": -0.13, "varus": -0.15, "ziggs": -0.16, "smolder": -0.21, "kogmaw": -0.73, "sivir": -0.82, "caitlyn": -0.96, "jhin": -1.07, "xerath": -1.19, "xayah": -1.21, "aurelionsol": -1.33, "syndra": -1.53, "hwei": -2.48, "swain": -3.02, "velkoz": -3.14, "karthus": -3.47]
        case "darius": return ["yasuo": 6.41, "yone": 3.76, "zed": 3.69, "poppy": 3.26, "tryndamere": 3.19, "sion": 3.15, "garen": 3.11, "shyvana": 3.11, "ksante": 2.94, "rengar": 2.75, "camille": 2.40, "belveth": 2.19, "hecarim": 2.13, "mordekaiser": 2.11, "fiddlesticks": 2.08, "singed": 1.73, "fiora": 1.72, "leesin": 1.67, "illaoi": 1.65, "qiyana": 1.58, "olaf": 1.47, "talon": 1.44, "briar": 1.37, "shen": 1.29, "ivern": 1.27, "khazix": 1.24, "nasus": 1.17, "diana": 1.08, "taliyah": 0.99, "graves": 0.96, "rumble": 0.90, "warwick": 0.89, "xinzhao": 0.88, "ekko": 0.85, "nunu": 0.83, "kayn": 0.83, "viego": 0.80, "tahmkench": 0.62, "gangplank": 0.59, "vladimir": 0.52, "sejuani": 0.51, "irelia": 0.48, "zac": 0.47, "aatrox": 0.46, "elise": 0.41, "zaahen": 0.32, "evelynn": 0.26, "renekton": 0.22, "karthus": 0.22, "amumu": 0.18, "sylas": 0.13, "reksai": 0.05, "trundle": -0.01, "yorick": -0.07, "ambessa": -0.12, "ornn": -0.14, "nidalee": -0.25, "gragas": -0.28, "nocturne": -0.33, "gwen": -0.33, "rammus": -0.38, "chogath": -0.45, "swain": -0.46, "skarner": -0.49, "jax": -0.53, "lillia": -0.53, "malphite": -0.58, "quinn": -0.63, "kayle": -0.65, "masteryi": -0.65, "udyr": -0.69, "maokai": -0.75, "jarvaniv": -0.76, "riven": -0.77, "gnar": -1.03, "zyra": -1.04, "naafiri": -1.06, "wukong": -1.09, "volibear": -1.14, "vi": -1.17, "urgot": -1.25, "sett": -1.38, "kled": -1.45, "akali": -1.50, "kindred": -1.57, "pantheon": -1.67, "ryze": -1.73, "shaco": -1.75, "lissandra": -1.85, "malzahar": -1.88, "vayne": -1.93, "aurora": -2.06, "kennen": -2.10, "drmundo": -2.22, "heimerdinger": -2.30, "anivia": -2.52, "jayce": -2.56, "teemo": -2.62]
        case "diana": return ["ezreal": 6.73, "akshan": 4.31, "quinn": 3.52, "annie": 3.30, "shaco": 2.94, "zed": 2.77, "nunu": 2.73, "zyra": 2.72, "katarina": 2.72, "qiyana": 2.67, "rengar": 2.66, "irelia": 2.62, "fizz": 2.26, "ambessa": 2.18, "syndra": 2.10, "locke": 2.06, "mel": 1.95, "teemo": 1.92, "ziggs": 1.91, "zac": 1.75, "rammus": 1.67, "tristana": 1.64, "ryze": 1.55, "hwei": 1.49, "smolder": 1.47, "leblanc": 1.42, "malzahar": 1.40, "twistedfate": 1.27, "lillia": 1.22, "viktor": 1.22, "brand": 1.15, "pantheon": 1.12, "maokai": 1.12, "xerath": 1.09, "orianna": 1.00, "jarvaniv": 0.95, "jayce": 0.91, "ahri": 0.89, "naafiri": 0.78, "kayn": 0.78, "graves": 0.72, "nidalee": 0.67, "kassadin": 0.58, "cassiopeia": 0.55, "leesin": 0.53, "kayle": 0.50, "talon": 0.48, "ivern": 0.48, "vi": 0.47, "elise": 0.40, "hecarim": 0.36, "karthus": 0.35, "kindred": 0.26, "reksai": 0.25, "vladimir": 0.15, "aatrox": 0.07, "malphite": 0.05, "khazix": 0.00, "akali": -0.04, "gragas": -0.07, "jax": -0.14, "sylas": -0.17, "velkoz": -0.21, "veigar": -0.22, "lux": -0.26, "sejuani": -0.27, "riven": -0.27, "ekko": -0.38, "udyr": -0.39, "trundle": -0.54, "anivia": -0.60, "lissandra": -0.61, "nocturne": -0.62, "zoe": -0.68, "azir": -0.74, "vex": -0.74, "drmundo": -0.76, "galio": -0.85, "yone": -0.88, "aurora": -0.95, "belveth": -0.99, "amumu": -1.06, "fiddlesticks": -1.06, "darius": -1.08, "shyvana": -1.19, "zaahen": -1.19, "sion": -1.36, "swain": -1.41, "wukong": -1.57, "aurelionsol": -1.62, "gwen": -1.69, "xinzhao": -2.15, "chogath": -2.21, "masteryi": -2.21, "taliyah": -2.24, "skarner": -2.38, "volibear": -2.46, "warwick": -2.57, "briar": -2.72, "yasuo": -2.86, "evelynn": -2.91, "viego": -3.56]
        case "draven": return ["ezreal": 2.74, "kalista": 2.45, "zeri": 2.18, "kaisa": 2.00, "yunara": 1.44, "lucian": 1.09, "sivir": 1.05, "syndra": 1.04, "tristana": 0.93, "jhin": 0.63, "twitch": 0.60, "missfortune": 0.40, "varus": 0.29, "xayah": 0.21, "nilah": -0.08, "caitlyn": -0.17, "katarina": -0.31, "corki": -0.32, "aphelios": -0.34, "ashe": -0.57, "smolder": -0.66, "vayne": -0.91, "jinx": -0.98, "samira": -1.03, "ziggs": -1.17, "aurelionsol": -1.40, "xerath": -1.90, "viktor": -2.06, "velkoz": -2.43, "hwei": -2.56, "kogmaw": -2.64, "karthus": -2.88, "veigar": -3.64, "mel": -3.86, "yasuo": -4.73, "swain": -5.14]
        case "drmundo": return ["malphite": 4.63, "qiyana": 4.45, "jayce": 3.74, "pantheon": 3.58, "jax": 3.47, "chogath": 3.41, "kennen": 3.27, "gangplank": 2.68, "leesin": 2.27, "xinzhao": 2.26, "darius": 2.22, "akali": 2.16, "malzahar": 2.12, "talon": 2.00, "zed": 1.93, "khazix": 1.82, "taliyah": 1.82, "nidalee": 1.73, "heimerdinger": 1.60, "nocturne": 1.56, "riven": 1.51, "masteryi": 1.46, "renekton": 1.41, "karthus": 1.38, "volibear": 1.34, "jarvaniv": 1.28, "maokai": 1.24, "graves": 1.16, "urgot": 1.10, "camille": 1.06, "elise": 0.95, "poppy": 0.93, "sejuani": 0.93, "ekko": 0.87, "zyra": 0.83, "kindred": 0.83, "diana": 0.76, "briar": 0.71, "viego": 0.67, "gnar": 0.64, "rengar": 0.63, "yasuo": 0.57, "gragas": 0.49, "vi": 0.47, "quinn": 0.44, "sion": 0.42, "vladimir": 0.39, "kayn": 0.28, "sett": 0.27, "trundle": 0.24, "mordekaiser": 0.12, "ivern": 0.09, "swain": 0.07, "evelynn": 0.03, "ryze": -0.07, "skarner": -0.26, "rammus": -0.27, "ornn": -0.29, "kayle": -0.29, "nunu": -0.39, "shyvana": -0.40, "sylas": -0.44, "tahmkench": -0.48, "warwick": -0.52, "naafiri": -0.60, "amumu": -0.60, "belveth": -0.62, "zaahen": -0.64, "hecarim": -0.67, "olaf": -0.88, "vayne": -0.93, "ksante": -0.99, "anivia": -1.03, "reksai": -1.04, "udyr": -1.14, "aurora": -1.15, "lissandra": -1.15, "shaco": -1.16, "shen": -1.18, "rumble": -1.27, "singed": -1.32, "teemo": -1.33, "fiddlesticks": -1.37, "yone": -1.52, "wukong": -1.93, "ambessa": -2.45, "zac": -2.47, "garen": -2.74, "irelia": -2.79, "fiora": -2.95, "lillia": -3.02, "kled": -3.20, "yorick": -3.23, "tryndamere": -3.28, "illaoi": -3.60, "nasus": -3.63, "aatrox": -4.78, "gwen": -6.14]
        case "ekko": return ["ezreal": 6.83, "taliyah": 4.32, "syndra": 3.82, "zed": 3.69, "irelia": 3.61, "hwei": 3.52, "azir": 3.46, "orianna": 3.21, "locke": 3.12, "velkoz": 2.91, "viktor": 2.78, "malzahar": 2.72, "aatrox": 2.51, "xerath": 2.35, "zoe": 2.31, "tristana": 2.26, "aurelionsol": 2.03, "smolder": 2.02, "vladimir": 1.85, "gwen": 1.75, "kayle": 1.75, "swain": 1.74, "galio": 1.65, "akshan": 1.64, "maokai": 1.57, "katarina": 1.49, "volibear": 1.44, "sylas": 1.34, "trundle": 1.29, "viego": 1.26, "annie": 1.22, "sion": 1.17, "ziggs": 1.17, "fizz": 1.08, "naafiri": 1.00, "mel": 0.99, "graves": 0.93, "vex": 0.89, "skarner": 0.88, "cassiopeia": 0.88, "veigar": 0.86, "sejuani": 0.86, "shyvana": 0.86, "chogath": 0.83, "leesin": 0.79, "teemo": 0.79, "jayce": 0.78, "ahri": 0.71, "qiyana": 0.70, "evelynn": 0.65, "nocturne": 0.64, "xinzhao": 0.64, "pantheon": 0.55, "kassadin": 0.55, "zac": 0.47, "kayn": 0.46, "leblanc": 0.44, "diana": 0.38, "udyr": 0.36, "karthus": 0.36, "anivia": 0.35, "belveth": 0.34, "zyra": 0.31, "gragas": 0.27, "masteryi": 0.25, "rengar": 0.24, "elise": 0.17, "brand": 0.16, "rammus": 0.15, "lissandra": 0.14, "nidalee": 0.09, "wukong": 0.01, "malphite": 0.00, "yone": -0.01, "zaahen": -0.06, "ryze": -0.09, "quinn": -0.11, "amumu": -0.12, "aurora": -0.15, "ambessa": -0.23, "nunu": -0.24, "ivern": -0.26, "twistedfate": -0.26, "lillia": -0.27, "yasuo": -0.27, "fiddlesticks": -0.31, "jarvaniv": -0.54, "talon": -0.62, "jax": -0.63, "reksai": -0.81, "khazix": -0.83, "warwick": -0.83, "lux": -0.85, "darius": -0.85, "vi": -0.86, "drmundo": -0.87, "hecarim": -1.10, "briar": -1.16, "shaco": -1.46, "kindred": -1.50, "akali": -1.78, "riven": -1.87]
        case "elise": return ["kindred": 3.17, "zaahen": 2.96, "pantheon": 2.65, "jayce": 2.59, "qiyana": 2.50, "quinn": 2.48, "sylas": 2.47, "gwen": 2.45, "lux": 2.43, "yuumi": 2.33, "vi": 2.14, "evelynn": 2.03, "amumu": 1.94, "camille": 1.91, "galio": 1.67, "karthus": 1.58, "tahmkench": 1.55, "belveth": 1.43, "nidalee": 1.42, "masteryi": 1.39, "viego": 1.38, "locke": 1.36, "bard": 1.33, "udyr": 1.26, "aatrox": 1.26, "leesin": 1.24, "sona": 1.24, "pyke": 1.22, "ivern": 1.21, "fizz": 1.19, "malphite": 1.04, "velkoz": 0.97, "zed": 0.94, "seraphine": 0.90, "graves": 0.89, "fiddlesticks": 0.87, "senna": 0.86, "brand": 0.80, "trundle": 0.71, "zoe": 0.70, "milio": 0.68, "teemo": 0.64, "leblanc": 0.60, "taric": 0.58, "nautilus": 0.56, "rengar": 0.49, "jax": 0.38, "nunu": 0.34, "gragas": 0.32, "xinzhao": 0.22, "zilean": 0.09, "warwick": 0.04, "maokai": 0.02, "renata": -0.17, "reksai": -0.17, "ekko": -0.17, "chogath": -0.17, "taliyah": -0.17, "talon": -0.20, "jarvaniv": -0.25, "hecarim": -0.27, "lillia": -0.29, "shyvana": -0.30, "janna": -0.30, "briar": -0.33, "khazix": -0.36, "diana": -0.40, "darius": -0.41, "lulu": -0.43, "shaco": -0.52, "poppy": -0.57, "ambessa": -0.57, "thresh": -0.60, "zac": -0.61, "blitzcrank": -0.66, "volibear": -0.70, "morgana": -0.76, "nocturne": -0.94, "kayn": -0.95, "drmundo": -0.95, "karma": -1.04, "skarner": -1.12, "soraka": -1.13, "nami": -1.26, "zyra": -1.26, "xerath": -1.26, "swain": -1.30, "alistar": -1.35, "rell": -1.52, "naafiri": -1.59, "braum": -1.67, "rammus": -1.97, "wukong": -2.12, "neeko": -2.14, "rakan": -2.49, "sejuani": -2.77, "sion": -3.19, "leona": -5.32]
        case "evelynn": return ["jayce": 3.53, "qiyana": 3.49, "diana": 2.91, "locke": 2.49, "masteryi": 2.43, "graves": 2.29, "zed": 2.20, "zaahen": 1.88, "xinzhao": 1.86, "belveth": 1.50, "udyr": 1.47, "leesin": 1.42, "kayn": 1.31, "ambessa": 1.18, "viego": 1.17, "teemo": 1.02, "shyvana": 0.89, "karthus": 0.88, "malphite": 0.87, "hecarim": 0.68, "sylas": 0.64, "nidalee": 0.49, "vi": 0.48, "pantheon": 0.46, "jax": 0.40, "lillia": 0.36, "sejuani": 0.35, "fiddlesticks": 0.32, "fizz": 0.25, "wukong": 0.20, "drmundo": -0.03, "aatrox": -0.07, "talon": -0.23, "darius": -0.26, "naafiri": -0.37, "gragas": -0.43, "shaco": -0.60, "kindred": -0.63, "ekko": -0.65, "trundle": -0.68, "volibear": -0.82, "jarvaniv": -0.96, "gwen": -1.01, "amumu": -1.02, "zyra": -1.05, "warwick": -1.09, "khazix": -1.09, "taliyah": -1.16, "zac": -1.19, "briar": -1.20, "rammus": -1.39, "ivern": -1.59, "nocturne": -1.60, "chogath": -1.64, "skarner": -1.75, "maokai": -1.86, "quinn": -2.02, "elise": -2.03, "sion": -2.16, "rengar": -2.41, "nunu": -2.86, "reksai": -3.89]
        case "ezreal": return ["malphite": 0.40, "caitlyn": -1.10, "kayle": -1.12, "jinx": -1.51, "ziggs": -1.60, "corki": -1.72, "ashe": -1.96, "yunara": -2.02, "varus": -2.07, "xayah": -2.18, "missfortune": -2.21, "cassiopeia": -2.31, "twitch": -2.71, "draven": -2.74, "lucian": -2.80, "qiyana": -2.81, "tristana": -2.89, "veigar": -2.90, "talon": -2.96, "kogmaw": -2.97, "nilah": -3.09, "orianna": -3.23, "azir": -3.24, "smolder": -3.32, "aphelios": -3.40, "sylas": -3.41, "mel": -3.49, "ryze": -3.51, "vayne": -3.52, "anivia": -3.54, "jhin": -3.54, "aurelionsol": -3.57, "galio": -3.72, "samira": -3.78, "velkoz": -3.91, "sivir": -3.91, "kaisa": -3.98, "kassadin": -3.99, "kalista": -4.10, "hwei": -4.15, "zeri": -4.19, "lissandra": -4.20, "ahri": -4.28, "aurora": -4.42, "vex": -4.43, "leblanc": -4.49, "zoe": -4.74, "akali": -4.88, "viktor": -4.94, "locke": -5.03, "vladimir": -5.18, "lux": -5.19, "yasuo": -5.21, "karthus": -5.42, "swain": -5.45, "naafiri": -5.47, "annie": -5.57, "yone": -5.58, "taliyah": -5.67, "syndra": -5.72, "twistedfate": -5.95, "irelia": -6.06, "malzahar": -6.14, "katarina": -6.43, "diana": -6.73, "zed": -6.79, "ekko": -6.83, "fizz": -6.84, "akshan": -6.92, "xerath": -9.79]
        case "fiddlesticks": return ["jayce": 3.46, "qiyana": 2.49, "graves": 2.42, "talon": 2.31, "khazix": 2.13, "ivern": 1.97, "skarner": 1.87, "nidalee": 1.70, "amumu": 1.65, "pantheon": 1.38, "kindred": 1.37, "drmundo": 1.37, "lillia": 1.30, "rammus": 1.26, "viego": 1.10, "diana": 1.06, "fizz": 0.97, "zed": 0.93, "rengar": 0.80, "leesin": 0.77, "teemo": 0.64, "ambessa": 0.59, "kayn": 0.57, "jax": 0.47, "gragas": 0.46, "locke": 0.46, "udyr": 0.41, "malphite": 0.37, "maokai": 0.32, "ekko": 0.31, "gwen": 0.27, "jarvaniv": 0.25, "trundle": 0.25, "masteryi": 0.23, "wukong": 0.06, "quinn": 0.05, "hecarim": 0.04, "sejuani": -0.24, "naafiri": -0.25, "sion": -0.26, "evelynn": -0.32, "sylas": -0.37, "warwick": -0.41, "nunu": -0.46, "nocturne": -0.53, "shaco": -0.54, "belveth": -0.75, "xinzhao": -0.78, "volibear": -0.81, "elise": -0.87, "aatrox": -1.02, "zac": -1.07, "taliyah": -1.12, "karthus": -1.38, "briar": -1.53, "shyvana": -1.55, "zaahen": -1.95, "reksai": -2.03, "zyra": -2.03, "darius": -2.08, "vi": -2.16, "chogath": -2.97]
        case "fiora": return ["kled": 4.78, "ksante": 3.49, "yorick": 3.35, "yone": 3.01, "mordekaiser": 3.00, "drmundo": 2.95, "sylas": 2.69, "aatrox": 2.02, "aurora": 1.91, "singed": 1.82, "irelia": 1.59, "pantheon": 1.48, "ornn": 1.46, "yasuo": 1.46, "gwen": 1.32, "jax": 1.27, "gragas": 1.24, "sion": 1.14, "malzahar": 1.13, "olaf": 1.10, "chogath": 1.03, "illaoi": 1.02, "vladimir": 0.90, "garen": 0.66, "volibear": 0.66, "trundle": 0.39, "zaahen": 0.38, "ambessa": 0.27, "maokai": 0.19, "vayne": 0.18, "gangplank": 0.03, "nasus": -0.30, "swain": -0.32, "wukong": -0.33, "kennen": -0.44, "riven": -0.45, "jayce": -0.52, "shen": -0.53, "renekton": -0.70, "rumble": -0.77, "quinn": -0.94, "akali": -0.96, "tryndamere": -0.98, "camille": -1.00, "anivia": -1.08, "teemo": -1.09, "tahmkench": -1.20, "kayle": -1.33, "darius": -1.72, "gnar": -2.03, "lissandra": -2.04, "urgot": -2.05, "warwick": -2.08, "ryze": -2.49, "poppy": -2.49, "heimerdinger": -2.53, "sett": -2.78, "malphite": -2.90]
        case "fizz": return ["ezreal": 6.84, "aurelionsol": 4.80, "syndra": 4.09, "velkoz": 3.19, "smolder": 2.85, "viktor": 2.84, "xerath": 2.71, "katarina": 2.33, "kayle": 2.00, "veigar": 1.75, "orianna": 1.63, "vi": 1.58, "cassiopeia": 1.52, "taliyah": 1.48, "locke": 1.41, "hwei": 1.41, "malzahar": 1.29, "zed": 1.29, "irelia": 1.28, "annie": 1.22, "malphite": 1.21, "ziggs": 1.18, "naafiri": 1.17, "xinzhao": 1.08, "tristana": 1.05, "mel": 1.00, "aurora": 0.96, "brand": 0.95, "rengar": 0.73, "twistedfate": 0.73, "masteryi": 0.71, "gragas": 0.69, "ahri": 0.56, "yone": 0.43, "udyr": 0.38, "hecarim": 0.31, "karthus": 0.23, "shyvana": 0.22, "nunu": 0.16, "leblanc": 0.09, "briar": 0.08, "skarner": 0.08, "graves": 0.07, "lillia": 0.07, "jarvaniv": 0.04, "nocturne": 0.02, "anivia": -0.01, "zac": -0.02, "swain": -0.16, "qiyana": -0.22, "viego": -0.23, "evelynn": -0.25, "sejuani": -0.27, "kindred": -0.28, "kayn": -0.30, "amumu": -0.31, "talon": -0.37, "ivern": -0.42, "warwick": -0.43, "lux": -0.47, "pantheon": -0.49, "rammus": -0.54, "zyra": -0.54, "reksai": -0.60, "shaco": -0.63, "akshan": -0.67, "ryze": -0.70, "azir": -0.88, "zoe": -0.91, "leesin": -0.92, "fiddlesticks": -0.97, "zaahen": -0.99, "ekko": -1.08, "elise": -1.19, "lissandra": -1.32, "yasuo": -1.32, "galio": -1.52, "vladimir": -1.56, "khazix": -1.67, "vex": -1.75, "belveth": -1.83, "nidalee": -2.07, "diana": -2.26, "sylas": -2.27, "kassadin": -2.27, "akali": -2.36, "riven": -2.70, "sion": -4.52]
        case "galio": return ["ezreal": 3.72, "camille": 3.50, "akali": 3.47, "ryze": 3.10, "locke": 2.84, "katarina": 2.67, "irelia": 2.67, "mel": 2.55, "vladimir": 2.50, "nautilus": 2.45, "karma": 2.09, "yuumi": 1.97, "malzahar": 1.96, "shaco": 1.93, "aurelionsol": 1.71, "alistar": 1.69, "poppy": 1.60, "sion": 1.53, "ashe": 1.53, "fizz": 1.52, "morgana": 1.50, "nami": 1.33, "maokai": 1.23, "tristana": 1.21, "leona": 1.18, "bard": 1.17, "neeko": 1.10, "sylas": 1.08, "annie": 1.08, "azir": 1.01, "yasuo": 0.96, "cassiopeia": 0.90, "diana": 0.85, "shen": 0.80, "akshan": 0.75, "zyra": 0.71, "zoe": 0.69, "kassadin": 0.66, "leblanc": 0.63, "malphite": 0.61, "blitzcrank": 0.49, "renata": 0.44, "lissandra": 0.38, "zilean": 0.34, "amumu": 0.33, "syndra": 0.32, "yone": 0.16, "sona": 0.04, "thresh": 0.03, "tahmkench": -0.02, "naafiri": -0.07, "milio": -0.07, "rell": -0.10, "kayle": -0.29, "aurora": -0.30, "qiyana": -0.31, "lulu": -0.36, "braum": -0.42, "pantheon": -0.57, "anivia": -0.62, "janna": -0.62, "talon": -0.67, "vex": -0.76, "seraphine": -0.84, "orianna": -0.97, "smolder": -0.98, "soraka": -0.99, "taric": -1.06, "brand": -1.18, "riven": -1.18, "senna": -1.18, "viktor": -1.39, "twistedfate": -1.51, "pyke": -1.59, "ekko": -1.65, "elise": -1.67, "rakan": -1.71, "taliyah": -1.74, "hwei": -1.79, "lux": -1.85, "xerath": -1.89, "zed": -1.90, "swain": -2.01, "velkoz": -2.44, "ziggs": -2.47, "veigar": -3.29, "ahri": -4.11]
        case "gangplank": return ["vayne": 4.28, "heimerdinger": 3.60, "renekton": 3.31, "yasuo": 2.75, "singed": 2.27, "yone": 2.23, "jax": 2.18, "pantheon": 2.11, "ambessa": 2.06, "gnar": 1.81, "volibear": 1.68, "aurora": 1.34, "nasus": 1.33, "sylas": 1.30, "akali": 1.29, "poppy": 1.18, "garen": 1.06, "olaf": 0.93, "gragas": 0.87, "jayce": 0.81, "illaoi": 0.62, "vladimir": 0.47, "urgot": 0.41, "yorick": 0.40, "kennen": 0.26, "mordekaiser": 0.25, "malzahar": 0.22, "warwick": 0.20, "maokai": 0.18, "rumble": 0.14, "chogath": 0.01, "quinn": 0.01, "fiora": -0.03, "ksante": -0.09, "shen": -0.14, "zaahen": -0.19, "kled": -0.26, "sett": -0.28, "lissandra": -0.58, "darius": -0.59, "teemo": -0.60, "camille": -0.63, "wukong": -0.66, "ryze": -0.78, "riven": -0.80, "ornn": -0.82, "aatrox": -0.83, "anivia": -0.84, "tryndamere": -0.92, "malphite": -0.99, "gwen": -1.18, "irelia": -1.18, "swain": -1.45, "sion": -1.67, "trundle": -2.00, "tahmkench": -2.48, "drmundo": -2.68, "kayle": -3.35]
        case "garen": return ["jax": 4.54, "yasuo": 4.13, "sylas": 3.98, "ksante": 3.23, "illaoi": 2.84, "riven": 2.78, "drmundo": 2.74, "heimerdinger": 2.69, "nasus": 2.40, "gragas": 2.29, "vladimir": 1.43, "poppy": 1.32, "yorick": 1.20, "akali": 1.18, "urgot": 1.03, "sion": 1.01, "zaahen": 1.00, "irelia": 0.85, "renekton": 0.82, "kennen": 0.74, "shen": 0.68, "malzahar": 0.59, "warwick": 0.54, "pantheon": 0.49, "yone": 0.48, "rumble": 0.33, "sett": 0.24, "olaf": 0.21, "kled": -0.01, "ornn": -0.14, "ambessa": -0.18, "trundle": -0.19, "gnar": -0.20, "tahmkench": -0.26, "aurora": -0.27, "gwen": -0.32, "maokai": -0.46, "singed": -0.48, "aatrox": -0.54, "malphite": -0.54, "mordekaiser": -0.56, "ryze": -0.65, "fiora": -0.66, "jayce": -0.69, "tryndamere": -0.69, "anivia": -0.82, "volibear": -0.92, "gangplank": -1.06, "teemo": -1.27, "swain": -1.75, "chogath": -1.89, "wukong": -1.96, "vayne": -1.97, "lissandra": -2.56, "quinn": -2.70, "darius": -3.11, "kayle": -3.58, "camille": -4.64]
        case "gnar": return ["volibear": 2.91, "ksante": 2.79, "renekton": 2.76, "sett": 2.28, "tryndamere": 2.27, "fiora": 2.03, "jax": 1.98, "warwick": 1.53, "yone": 1.31, "maokai": 1.17, "darius": 1.03, "shen": 0.81, "gwen": 0.77, "aatrox": 0.71, "zaahen": 0.66, "mordekaiser": 0.54, "gragas": 0.45, "riven": 0.25, "vladimir": 0.24, "pantheon": 0.22, "garen": 0.20, "wukong": 0.05, "malzahar": -0.08, "aurora": -0.26, "singed": -0.32, "quinn": -0.36, "ambessa": -0.37, "jayce": -0.56, "ryze": -0.62, "drmundo": -0.64, "rumble": -0.64, "kled": -0.67, "vayne": -0.73, "teemo": -0.74, "trundle": -0.97, "illaoi": -0.98, "urgot": -1.03, "tahmkench": -1.13, "akali": -1.19, "yorick": -1.22, "ornn": -1.27, "yasuo": -1.30, "sion": -1.32, "lissandra": -1.39, "olaf": -1.53, "chogath": -1.55, "poppy": -1.61, "camille": -1.66, "gangplank": -1.81, "kayle": -1.97, "anivia": -1.99, "swain": -2.20, "heimerdinger": -2.21, "kennen": -2.25, "sylas": -2.51, "irelia": -2.55, "nasus": -2.86, "malphite": -3.71]
        case "gragas": return ["khazix": 2.88, "tryndamere": 2.72, "heimerdinger": 2.69, "kayle": 2.58, "rumble": 2.51, "viego": 1.84, "jayce": 1.78, "malphite": 1.75, "aatrox": 1.73, "zed": 1.72, "aurora": 1.67, "warwick": 1.54, "graves": 1.42, "zaahen": 1.42, "xinzhao": 1.37, "yasuo": 1.33, "qiyana": 1.31, "nasus": 1.30, "rengar": 1.28, "leesin": 1.20, "kindred": 1.18, "anivia": 1.14, "gwen": 1.06, "hecarim": 1.06, "kled": 1.02, "wukong": 0.84, "shaco": 0.80, "udyr": 0.80, "pantheon": 0.70, "zac": 0.64, "sett": 0.63, "masteryi": 0.63, "vayne": 0.59, "jarvaniv": 0.55, "nidalee": 0.46, "belveth": 0.45, "evelynn": 0.43, "tahmkench": 0.40, "talon": 0.40, "locke": 0.31, "darius": 0.28, "nunu": 0.26, "teemo": 0.25, "vi": 0.22, "zyra": 0.18, "vladimir": 0.17, "irelia": 0.16, "akali": 0.10, "renekton": 0.09, "diana": 0.07, "trundle": -0.03, "nocturne": -0.08, "shyvana": -0.08, "kennen": -0.10, "ivern": -0.11, "rammus": -0.15, "skarner": -0.16, "volibear": -0.26, "ekko": -0.27, "shen": -0.28, "yone": -0.30, "elise": -0.32, "jax": -0.33, "reksai": -0.34, "ryze": -0.43, "gnar": -0.45, "fiddlesticks": -0.46, "drmundo": -0.49, "karthus": -0.52, "sejuani": -0.57, "fizz": -0.69, "chogath": -0.70, "kayn": -0.73, "riven": -0.77, "amumu": -0.78, "camille": -0.79, "illaoi": -0.81, "maokai": -0.83, "urgot": -0.85, "gangplank": -0.87, "olaf": -0.95, "lissandra": -0.95, "lillia": -1.00, "malzahar": -1.02, "taliyah": -1.18, "ksante": -1.22, "fiora": -1.24, "naafiri": -1.34, "ambessa": -1.40, "briar": -1.46, "sion": -1.48, "swain": -1.50, "yorick": -1.51, "singed": -1.52, "sylas": -1.58, "poppy": -1.58, "ornn": -1.62, "quinn": -1.68, "mordekaiser": -2.09, "garen": -2.29]
        case "graves": return ["jayce": 3.61, "pantheon": 2.64, "locke": 2.33, "quinn": 2.32, "malphite": 2.27, "warwick": 2.16, "zed": 1.99, "reksai": 1.86, "qiyana": 1.60, "ambessa": 1.51, "briar": 1.25, "kindred": 1.08, "shaco": 0.94, "jarvaniv": 0.80, "teemo": 0.76, "rengar": 0.67, "volibear": 0.56, "leesin": 0.53, "kayn": 0.50, "aatrox": 0.48, "belveth": 0.44, "zaahen": 0.31, "hecarim": 0.12, "vi": -0.04, "fizz": -0.07, "amumu": -0.08, "nocturne": -0.18, "shyvana": -0.19, "lillia": -0.27, "talon": -0.30, "nidalee": -0.31, "sylas": -0.32, "zac": -0.44, "khazix": -0.57, "viego": -0.67, "maokai": -0.70, "diana": -0.72, "rammus": -0.74, "elise": -0.89, "ekko": -0.93, "darius": -0.96, "trundle": -1.05, "gwen": -1.12, "sion": -1.12, "xinzhao": -1.14, "drmundo": -1.16, "chogath": -1.20, "karthus": -1.30, "jax": -1.38, "gragas": -1.42, "udyr": -1.67, "sejuani": -1.68, "skarner": -1.95, "nunu": -2.00, "taliyah": -2.04, "wukong": -2.07, "masteryi": -2.22, "evelynn": -2.29, "zyra": -2.41, "fiddlesticks": -2.42, "naafiri": -2.53, "ivern": -2.64]
        case "gwen": return ["drmundo": 6.14, "yorick": 3.47, "illaoi": 3.21, "xinzhao": 2.85, "malphite": 2.55, "jarvaniv": 2.36, "sylas": 2.33, "rengar": 2.14, "sion": 2.09, "zyra": 1.97, "amumu": 1.93, "maokai": 1.92, "diana": 1.69, "chogath": 1.54, "vi": 1.52, "sejuani": 1.42, "wukong": 1.37, "volibear": 1.31, "camille": 1.30, "skarner": 1.30, "gangplank": 1.18, "graves": 1.12, "evelynn": 1.01, "ksante": 0.94, "renekton": 0.92, "nasus": 0.73, "mordekaiser": 0.73, "olaf": 0.71, "nocturne": 0.70, "swain": 0.70, "aatrox": 0.59, "pantheon": 0.58, "kayn": 0.53, "qiyana": 0.51, "taliyah": 0.49, "locke": 0.49, "shyvana": 0.46, "hecarim": 0.46, "urgot": 0.43, "aurora": 0.43, "malzahar": 0.38, "leesin": 0.38, "shaco": 0.37, "kayle": 0.34, "darius": 0.33, "garen": 0.32, "viego": 0.29, "lillia": 0.20, "talon": 0.17, "ornn": 0.12, "kled": 0.08, "shen": 0.04, "zed": 0.01, "reksai": -0.06, "nidalee": -0.08, "trundle": -0.21, "fiddlesticks": -0.27, "vayne": -0.30, "rammus": -0.31, "ryze": -0.43, "quinn": -0.52, "zac": -0.57, "sett": -0.76, "gnar": -0.77, "ivern": -0.78, "anivia": -0.84, "ambessa": -0.86, "khazix": -0.89, "lissandra": -0.91, "tahmkench": -0.97, "rumble": -1.04, "gragas": -1.06, "jayce": -1.12, "heimerdinger": -1.14, "vladimir": -1.14, "poppy": -1.21, "naafiri": -1.25, "kindred": -1.25, "fiora": -1.32, "karthus": -1.34, "masteryi": -1.35, "zaahen": -1.45, "udyr": -1.46, "belveth": -1.49, "teemo": -1.51, "kennen": -1.65, "jax": -1.70, "nunu": -1.71, "ekko": -1.75, "singed": -1.84, "irelia": -2.20, "yone": -2.29, "elise": -2.45, "briar": -2.56, "yasuo": -2.67, "riven": -2.83, "warwick": -3.15, "tryndamere": -3.35, "akali": -3.54]
        case "hecarim": return ["naafiri": 4.01, "qiyana": 2.91, "rengar": 2.57, "aatrox": 2.49, "nocturne": 2.29, "rammus": 2.20, "jayce": 2.04, "zed": 1.87, "khazix": 1.64, "teemo": 1.64, "vi": 1.59, "zac": 1.39, "shaco": 1.33, "locke": 1.14, "ekko": 1.10, "karthus": 0.83, "pantheon": 0.69, "drmundo": 0.67, "briar": 0.64, "masteryi": 0.53, "viego": 0.52, "belveth": 0.47, "quinn": 0.47, "talon": 0.43, "lillia": 0.35, "ambessa": 0.35, "malphite": 0.35, "nidalee": 0.27, "elise": 0.27, "taliyah": 0.25, "zyra": 0.09, "udyr": -0.03, "fiddlesticks": -0.04, "kayn": -0.05, "leesin": -0.09, "graves": -0.12, "jax": -0.15, "fizz": -0.31, "diana": -0.36, "shyvana": -0.42, "warwick": -0.43, "gwen": -0.46, "evelynn": -0.68, "xinzhao": -0.81, "jarvaniv": -0.84, "wukong": -0.85, "gragas": -1.06, "maokai": -1.22, "zaahen": -1.23, "kindred": -1.27, "sejuani": -1.32, "volibear": -1.56, "nunu": -1.57, "amumu": -1.72, "reksai": -1.80, "darius": -2.13, "skarner": -2.15, "ivern": -2.17, "trundle": -2.29, "sion": -3.01, "chogath": -3.08, "sylas": -3.94]
        case "heimerdinger": return ["tahmkench": 2.85, "ksante": 2.78, "fiora": 2.53, "yorick": 2.35, "volibear": 2.32, "jax": 2.32, "darius": 2.30, "mordekaiser": 2.22, "gnar": 2.21, "aatrox": 1.94, "renekton": 1.90, "zaahen": 1.65, "warwick": 1.40, "illaoi": 1.24, "gwen": 1.14, "sylas": 1.12, "shen": 1.04, "irelia": 1.03, "rumble": 0.72, "tryndamere": 0.62, "ambessa": 0.54, "pantheon": 0.39, "riven": 0.38, "vayne": 0.29, "wukong": 0.23, "poppy": 0.21, "urgot": -0.07, "camille": -0.07, "sett": -0.10, "ryze": -0.13, "vladimir": -0.22, "olaf": -0.23, "swain": -0.28, "maokai": -0.36, "kennen": -0.38, "lissandra": -0.38, "akali": -0.41, "anivia": -0.41, "kled": -0.43, "malphite": -0.47, "quinn": -0.75, "teemo": -0.85, "yone": -0.95, "nasus": -1.04, "jayce": -1.34, "singed": -1.45, "drmundo": -1.60, "chogath": -1.61, "ornn": -1.65, "kayle": -1.65, "sion": -1.70, "malzahar": -1.70, "trundle": -1.92, "garen": -2.69, "gragas": -2.69, "gangplank": -3.60, "yasuo": -3.61, "aurora": -3.76]
        case "hwei": return ["ezreal": 4.15, "jinx": 3.82, "alistar": 3.33, "taliyah": 3.32, "pantheon": 3.23, "kayle": 2.82, "sivir": 2.74, "yunara": 2.74, "tristana": 2.73, "vex": 2.72, "sylas": 2.68, "draven": 2.56, "kalista": 2.51, "lucian": 2.50, "corki": 2.48, "veigar": 2.45, "missfortune": 2.24, "senna": 2.10, "twitch": 2.04, "kogmaw": 2.01, "ashe": 2.00, "malphite": 1.95, "kaisa": 1.91, "vladimir": 1.88, "ryze": 1.86, "lissandra": 1.81, "galio": 1.79, "malzahar": 1.77, "azir": 1.68, "caitlyn": 1.67, "vayne": 1.61, "rakan": 1.59, "jhin": 1.54, "cassiopeia": 1.54, "viktor": 1.44, "nautilus": 1.42, "aurelionsol": 1.33, "talon": 1.28, "orianna": 1.22, "aphelios": 1.11, "xayah": 1.02, "samira": 1.01, "akali": 0.96, "irelia": 0.93, "kassadin": 0.87, "braum": 0.80, "anivia": 0.80, "mel": 0.69, "twistedfate": 0.60, "zeri": 0.36, "bard": 0.28, "sion": 0.21, "yone": 0.18, "zilean": 0.17, "naafiri": 0.13, "renata": 0.05, "annie": 0.03, "nilah": -0.06, "swain": -0.08, "brand": -0.09, "poppy": -0.17, "thresh": -0.26, "seraphine": -0.28, "blitzcrank": -0.29, "ziggs": -0.31, "maokai": -0.37, "camille": -0.37, "syndra": -0.39, "ahri": -0.51, "smolder": -0.51, "qiyana": -0.54, "zoe": -0.70, "tahmkench": -0.70, "nami": -0.71, "varus": -0.73, "lulu": -0.75, "zyra": -0.75, "leona": -0.76, "riven": -0.79, "rell": -0.86, "locke": -0.91, "zed": -0.97, "neeko": -1.02, "velkoz": -1.08, "aurora": -1.14, "sona": -1.19, "milio": -1.34, "fizz": -1.41, "yuumi": -1.47, "diana": -1.49, "leblanc": -1.53, "yasuo": -1.55, "janna": -1.59, "lux": -1.90, "soraka": -2.19, "katarina": -2.32, "akshan": -2.93, "pyke": -3.05, "karma": -3.26, "xerath": -3.48, "ekko": -3.52, "morgana": -3.58]
        case "illaoi": return ["jax": 4.77, "drmundo": 3.60, "tahmkench": 2.89, "volibear": 2.69, "shen": 2.51, "renekton": 2.46, "maokai": 2.39, "malphite": 2.22, "warwick": 2.13, "akali": 2.01, "poppy": 2.00, "ksante": 1.89, "rumble": 1.80, "irelia": 1.73, "urgot": 1.65, "aatrox": 1.41, "riven": 1.23, "chogath": 1.08, "zaahen": 1.04, "gnar": 0.98, "nasus": 0.97, "sett": 0.94, "yone": 0.92, "olaf": 0.89, "gragas": 0.81, "wukong": 0.57, "vladimir": 0.55, "sylas": 0.27, "camille": 0.21, "ambessa": 0.03, "trundle": -0.24, "lissandra": -0.27, "pantheon": -0.43, "aurora": -0.46, "ornn": -0.51, "swain": -0.54, "kled": -0.59, "gangplank": -0.62, "sion": -0.73, "malzahar": -0.76, "ryze": -0.87, "fiora": -1.02, "singed": -1.06, "yorick": -1.06, "heimerdinger": -1.24, "jayce": -1.26, "vayne": -1.54, "darius": -1.65, "yasuo": -1.91, "quinn": -1.94, "tryndamere": -2.17, "kennen": -2.65, "garen": -2.84, "anivia": -3.07, "gwen": -3.21, "kayle": -3.30, "mordekaiser": -4.62, "teemo": -5.47]
        case "irelia": return ["ezreal": 6.06, "kennen": 4.28, "ambessa": 3.69, "jayce": 3.00, "drmundo": 2.79, "gnar": 2.55, "teemo": 2.52, "kayle": 2.49, "maokai": 2.37, "aatrox": 2.35, "yone": 2.30, "gwen": 2.20, "ryze": 2.14, "vayne": 1.96, "quinn": 1.89, "chogath": 1.80, "syndra": 1.71, "veigar": 1.59, "gangplank": 1.18, "zed": 1.16, "ornn": 0.98, "swain": 0.94, "yorick": 0.94, "smolder": 0.86, "kled": 0.84, "qiyana": 0.83, "rumble": 0.82, "tristana": 0.80, "olaf": 0.72, "pantheon": 0.38, "orianna": 0.36, "leblanc": 0.25, "talon": 0.13, "naafiri": 0.09, "cassiopeia": 0.07, "urgot": -0.02, "katarina": -0.13, "gragas": -0.16, "akshan": -0.32, "locke": -0.47, "darius": -0.48, "viktor": -0.48, "ksante": -0.54, "taliyah": -0.81, "garen": -0.85, "anivia": -0.90, "hwei": -0.93, "heimerdinger": -1.03, "kassadin": -1.06, "sion": -1.16, "brand": -1.20, "vladimir": -1.26, "aurelionsol": -1.27, "fizz": -1.28, "malzahar": -1.30, "twistedfate": -1.36, "camille": -1.54, "yasuo": -1.57, "fiora": -1.59, "riven": -1.62, "mordekaiser": -1.64, "illaoi": -1.73, "zoe": -1.78, "volibear": -1.79, "tahmkench": -1.79, "lux": -1.83, "shen": -1.85, "aurora": -1.85, "renekton": -1.90, "vex": -1.95, "warwick": -2.05, "lissandra": -2.14, "trundle": -2.24, "azir": -2.27, "ziggs": -2.33, "zaahen": -2.35, "akali": -2.38, "wukong": -2.41, "xerath": -2.60, "diana": -2.62, "sett": -2.63, "mel": -2.65, "galio": -2.67, "singed": -2.75, "ahri": -2.83, "nasus": -2.88, "tryndamere": -2.99, "annie": -3.56, "ekko": -3.61, "velkoz": -3.73, "malphite": -3.85, "poppy": -4.01, "sylas": -5.11, "jax": -5.15]
        case "ivern": return ["jayce": 3.47, "sylas": 3.08, "graves": 2.64, "warwick": 2.19, "hecarim": 2.17, "viego": 1.78, "shyvana": 1.76, "evelynn": 1.59, "sejuani": 1.50, "masteryi": 1.46, "zed": 1.38, "belveth": 1.31, "leesin": 1.24, "skarner": 1.17, "vi": 1.14, "wukong": 1.13, "nidalee": 1.11, "rammus": 1.03, "kayn": 0.99, "kindred": 0.95, "khazix": 0.91, "quinn": 0.79, "gwen": 0.78, "amumu": 0.74, "udyr": 0.51, "pantheon": 0.50, "chogath": 0.49, "fizz": 0.42, "shaco": 0.32, "ekko": 0.26, "zaahen": 0.25, "aatrox": 0.24, "locke": 0.23, "reksai": 0.21, "ambessa": 0.17, "gragas": 0.11, "trundle": 0.09, "maokai": 0.02, "zac": 0.02, "volibear": -0.03, "qiyana": -0.04, "taliyah": -0.05, "drmundo": -0.09, "xinzhao": -0.13, "talon": -0.24, "briar": -0.25, "karthus": -0.30, "nunu": -0.45, "diana": -0.48, "zyra": -0.61, "nocturne": -0.64, "rengar": -0.98, "lillia": -1.06, "elise": -1.21, "darius": -1.27, "sion": -1.90, "fiddlesticks": -1.97, "jarvaniv": -2.19, "naafiri": -3.32]
        case "janna": return ["neeko": 3.79, "pantheon": 3.69, "leblanc": 2.49, "swain": 2.42, "alistar": 2.31, "shaco": 2.30, "xerath": 2.00, "morgana": 1.99, "renata": 1.68, "hwei": 1.59, "ashe": 1.58, "maokai": 1.49, "karma": 1.42, "brand": 1.40, "rell": 1.38, "poppy": 1.21, "camille": 1.21, "tahmkench": 1.20, "sylas": 1.07, "lux": 0.96, "velkoz": 0.91, "rakan": 0.86, "leona": 0.85, "yuumi": 0.82, "galio": 0.62, "taric": 0.52, "seraphine": 0.51, "amumu": 0.51, "senna": 0.48, "zilean": 0.46, "braum": 0.36, "nautilus": 0.32, "sona": 0.31, "elise": 0.30, "zyra": 0.26, "shen": 0.20, "bard": 0.17, "zoe": -0.10, "soraka": -0.45, "pyke": -0.53, "nami": -0.67, "blitzcrank": -0.95, "thresh": -1.10, "lulu": -1.43, "milio": -1.50]
        case "jarvaniv": return ["locke": 3.37, "jayce": 2.84, "qiyana": 2.72, "ivern": 2.19, "jax": 2.01, "ambessa": 1.99, "quinn": 1.96, "aatrox": 1.46, "amumu": 1.34, "maokai": 1.31, "pantheon": 1.30, "zed": 1.21, "belveth": 1.17, "kayn": 1.12, "naafiri": 1.09, "nocturne": 1.01, "udyr": 0.99, "zac": 0.99, "evelynn": 0.96, "rengar": 0.92, "nunu": 0.91, "hecarim": 0.84, "malphite": 0.81, "darius": 0.76, "lillia": 0.62, "ekko": 0.54, "trundle": 0.49, "reksai": 0.39, "elise": 0.25, "warwick": 0.15, "talon": 0.13, "shaco": 0.04, "skarner": -0.00, "fizz": -0.04, "rammus": -0.08, "xinzhao": -0.11, "leesin": -0.25, "fiddlesticks": -0.25, "shyvana": -0.29, "sejuani": -0.37, "teemo": -0.40, "volibear": -0.42, "vi": -0.45, "karthus": -0.47, "taliyah": -0.53, "gragas": -0.55, "khazix": -0.60, "graves": -0.80, "sylas": -0.81, "diana": -0.95, "masteryi": -1.02, "drmundo": -1.28, "briar": -1.29, "nidalee": -1.37, "sion": -1.39, "wukong": -1.57, "chogath": -1.72, "kindred": -1.76, "zyra": -1.82, "zaahen": -2.04, "gwen": -2.36, "viego": -2.50]
        case "jax": return ["volibear": 5.35, "irelia": 5.15, "yone": 4.01, "trundle": 3.94, "warwick": 2.64, "yasuo": 2.30, "belveth": 2.08, "rengar": 2.03, "camille": 2.03, "gwen": 1.70, "vayne": 1.58, "mordekaiser": 1.39, "graves": 1.38, "shyvana": 1.38, "masteryi": 1.33, "yorick": 1.33, "zaahen": 1.33, "kayle": 1.32, "xinzhao": 1.29, "sejuani": 1.14, "vi": 1.13, "olaf": 1.13, "teemo": 1.09, "nocturne": 1.01, "nidalee": 0.88, "briar": 0.78, "wukong": 0.65, "renekton": 0.63, "ekko": 0.63, "darius": 0.53, "anivia": 0.52, "ambessa": 0.48, "nasus": 0.46, "tryndamere": 0.46, "riven": 0.45, "naafiri": 0.35, "gragas": 0.33, "maokai": 0.30, "hecarim": 0.15, "diana": 0.14, "skarner": 0.03, "karthus": 0.02, "sett": -0.02, "sylas": -0.06, "shaco": -0.08, "taliyah": -0.16, "khazix": -0.18, "malzahar": -0.26, "ksante": -0.28, "qiyana": -0.29, "zed": -0.29, "zyra": -0.35, "elise": -0.38, "evelynn": -0.40, "fiddlesticks": -0.47, "amumu": -0.53, "viego": -0.57, "rammus": -0.58, "reksai": -0.58, "quinn": -0.63, "nunu": -0.75, "vladimir": -0.78, "poppy": -0.84, "udyr": -0.90, "aatrox": -0.94, "ornn": -1.21, "tahmkench": -1.22, "aurora": -1.26, "fiora": -1.27, "jayce": -1.46, "kayn": -1.46, "zac": -1.46, "sion": -1.52, "kennen": -1.60, "swain": -1.63, "malphite": -1.65, "kindred": -1.73, "pantheon": -1.79, "gnar": -1.98, "jarvaniv": -2.01, "kled": -2.10, "talon": -2.12, "gangplank": -2.18, "leesin": -2.32, "heimerdinger": -2.32, "rumble": -2.38, "lissandra": -2.53, "shen": -2.71, "urgot": -3.00, "lillia": -3.07, "ryze": -3.09, "akali": -3.13, "drmundo": -3.47, "chogath": -3.60, "singed": -3.76, "garen": -4.54, "illaoi": -4.77]
        case "jayce": return ["vayne": 3.04, "darius": 2.56, "singed": 2.49, "akali": 2.16, "riven": 2.12, "aatrox": 1.76, "yone": 1.69, "aurora": 1.60, "jax": 1.46, "volibear": 1.41, "heimerdinger": 1.34, "illaoi": 1.26, "shen": 1.24, "kayle": 1.24, "amumu": 1.17, "gwen": 1.12, "kennen": 1.04, "teemo": 0.80, "garen": 0.69, "gnar": 0.56, "fiora": 0.52, "yasuo": 0.18, "maokai": 0.07, "ryze": 0.03, "malzahar": -0.10, "sett": -0.12, "tryndamere": -0.25, "rumble": -0.34, "trundle": -0.39, "ksante": -0.51, "pantheon": -0.54, "lillia": -0.59, "ambessa": -0.77, "ekko": -0.78, "gangplank": -0.81, "lissandra": -0.83, "swain": -0.88, "diana": -0.91, "renekton": -0.93, "nasus": -0.94, "zaahen": -0.95, "tahmkench": -0.97, "kled": -1.00, "qiyana": -1.09, "karthus": -1.15, "mordekaiser": -1.25, "anivia": -1.25, "vladimir": -1.33, "poppy": -1.38, "warwick": -1.50, "zed": -1.63, "camille": -1.63, "taliyah": -1.73, "gragas": -1.78, "olaf": -1.90, "vi": -1.93, "sylas": -2.04, "hecarim": -2.04, "nunu": -2.11, "sejuani": -2.20, "quinn": -2.20, "sion": -2.24, "xinzhao": -2.29, "nocturne": -2.44, "urgot": -2.44, "kayn": -2.44, "ornn": -2.46, "shaco": -2.54, "elise": -2.59, "masteryi": -2.77, "yorick": -2.84, "jarvaniv": -2.84, "chogath": -2.84, "leesin": -2.94, "nidalee": -2.96, "viego": -2.97, "khazix": -2.98, "irelia": -3.00, "briar": -3.09, "naafiri": -3.18, "rengar": -3.23, "skarner": -3.23, "rammus": -3.38, "fiddlesticks": -3.46, "ivern": -3.47, "evelynn": -3.53, "zac": -3.55, "reksai": -3.56, "graves": -3.61, "drmundo": -3.74, "malphite": -3.78, "wukong": -4.09, "talon": -4.15, "udyr": -4.19, "shyvana": -4.29, "kindred": -5.11, "belveth": -5.67, "zyra": -6.04]
        case "jhin": return ["ezreal": 3.54, "caitlyn": 1.39, "corki": 1.07, "lucian": 0.79, "missfortune": 0.68, "syndra": 0.57, "ashe": 0.51, "varus": 0.50, "xayah": 0.36, "aphelios": 0.03, "viktor": -0.00, "yunara": -0.03, "ziggs": -0.03, "jinx": -0.11, "tristana": -0.20, "smolder": -0.31, "kogmaw": -0.43, "nilah": -0.54, "draven": -0.63, "kalista": -0.67, "mel": -0.76, "twitch": -0.80, "xerath": -0.82, "samira": -0.92, "sivir": -0.99, "zeri": -1.05, "veigar": -1.13, "vayne": -1.13, "hwei": -1.54, "yasuo": -1.67, "velkoz": -1.84, "kaisa": -2.17, "katarina": -2.78, "karthus": -2.92, "aurelionsol": -3.35, "swain": -3.88]
        case "jinx": return ["samira": 3.54, "nilah": 1.82, "ezreal": 1.51, "kalista": 1.16, "sivir": 1.11, "kaisa": 1.07, "draven": 0.98, "caitlyn": 0.92, "yunara": 0.82, "zeri": 0.77, "lucian": 0.68, "xayah": 0.67, "aphelios": 0.65, "vayne": 0.63, "varus": 0.44, "smolder": 0.36, "jhin": 0.11, "missfortune": 0.04, "ashe": -0.14, "ziggs": -0.23, "tristana": -0.29, "aurelionsol": -0.47, "corki": -0.57, "yasuo": -0.62, "kogmaw": -0.73, "mel": -1.01, "veigar": -1.49, "xerath": -1.72, "twitch": -1.86, "katarina": -1.87, "syndra": -1.93, "karthus": -2.18, "viktor": -2.48, "swain": -3.18, "hwei": -3.82, "velkoz": -4.34]
        case "kaisa": return ["ezreal": 3.98, "jhin": 2.17, "ziggs": 1.49, "syndra": 1.25, "xerath": 0.83, "caitlyn": 0.81, "tristana": 0.57, "vayne": 0.50, "twitch": 0.48, "katarina": 0.29, "aurelionsol": -0.29, "yasuo": -0.30, "ashe": -0.32, "kalista": -0.33, "veigar": -0.39, "mel": -0.44, "smolder": -0.45, "lucian": -0.47, "varus": -0.49, "missfortune": -0.53, "sivir": -1.01, "jinx": -1.07, "zeri": -1.11, "corki": -1.16, "velkoz": -1.39, "aphelios": -1.88, "samira": -1.91, "hwei": -1.91, "draven": -2.00, "viktor": -2.23, "yunara": -2.30, "xayah": -2.44, "nilah": -2.68, "kogmaw": -3.10, "swain": -6.02, "karthus": -6.90]
        case "kalista": return ["ezreal": 4.10, "vayne": 2.17, "viktor": 1.87, "lucian": 1.74, "ziggs": 1.62, "katarina": 1.31, "ashe": 1.14, "xerath": 0.96, "zeri": 0.89, "yasuo": 0.87, "mel": 0.76, "jhin": 0.67, "samira": 0.36, "kaisa": 0.33, "karthus": -0.10, "caitlyn": -0.68, "veigar": -1.03, "syndra": -1.14, "jinx": -1.16, "aphelios": -1.19, "kogmaw": -1.24, "nilah": -1.28, "twitch": -1.51, "sivir": -1.68, "tristana": -1.78, "velkoz": -1.78, "varus": -1.85, "corki": -1.86, "aurelionsol": -2.25, "xayah": -2.30, "smolder": -2.33, "draven": -2.45, "missfortune": -2.48, "hwei": -2.51, "yunara": -2.78, "swain": -3.22]
        case "karma": return ["ashe": 3.76, "hwei": 3.26, "xerath": 3.03, "swain": 2.81, "shen": 2.35, "brand": 2.10, "shaco": 2.10, "zoe": 2.02, "sylas": 1.94, "poppy": 1.84, "morgana": 1.62, "pantheon": 1.42, "velkoz": 1.18, "seraphine": 1.16, "camille": 1.10, "neeko": 1.08, "elise": 1.04, "lux": 1.01, "renata": 0.43, "milio": 0.40, "zilean": 0.03, "leblanc": -0.20, "senna": -0.46, "alistar": -0.70, "bard": -0.74, "lulu": -0.77, "sona": -0.80, "thresh": -0.89, "yuumi": -0.94, "leona": -1.13, "soraka": -1.17, "nami": -1.19, "amumu": -1.30, "tahmkench": -1.32, "rell": -1.37, "zyra": -1.38, "pyke": -1.40, "janna": -1.42, "taric": -1.62, "braum": -2.01, "galio": -2.09, "rakan": -2.26, "nautilus": -2.65, "maokai": -2.69, "blitzcrank": -2.73]
        case "karthus": return ["kaisa": 6.90, "ezreal": 5.42, "aphelios": 5.36, "yunara": 4.93, "ashe": 4.63, "missfortune": 4.03, "shaco": 3.68, "corki": 3.47, "zeri": 3.19, "tristana": 3.05, "samira": 2.95, "jhin": 2.92, "qiyana": 2.92, "draven": 2.88, "xayah": 2.56, "lucian": 2.55, "twitch": 2.47, "jinx": 2.18, "taliyah": 2.12, "viego": 2.09, "briar": 1.98, "ambessa": 1.89, "amumu": 1.84, "ziggs": 1.82, "fiddlesticks": 1.38, "gwen": 1.34, "caitlyn": 1.34, "graves": 1.30, "zed": 1.23, "jayce": 1.15, "vi": 0.98, "sivir": 0.84, "kindred": 0.78, "smolder": 0.65, "gragas": 0.52, "wukong": 0.50, "jarvaniv": 0.47, "varus": 0.44, "nilah": 0.41, "teemo": 0.36, "ivern": 0.30, "locke": 0.28, "lillia": 0.26, "malphite": 0.22, "kogmaw": 0.22, "kalista": 0.10, "maokai": 0.08, "zyra": 0.05, "zaahen": -0.00, "jax": -0.02, "khazix": -0.05, "nocturne": -0.06, "vayne": -0.10, "veigar": -0.20, "volibear": -0.22, "darius": -0.22, "fizz": -0.23, "xinzhao": -0.26, "leesin": -0.31, "diana": -0.35, "ekko": -0.36, "pantheon": -0.36, "rengar": -0.48, "warwick": -0.51, "quinn": -0.62, "trundle": -0.68, "hecarim": -0.83, "zac": -0.87, "evelynn": -0.88, "reksai": -0.92, "talon": -0.96, "sion": -1.26, "nunu": -1.29, "rammus": -1.33, "shyvana": -1.33, "naafiri": -1.38, "drmundo": -1.38, "sylas": -1.43, "elise": -1.58, "masteryi": -1.64, "belveth": -1.89, "skarner": -1.91, "chogath": -1.93, "nidalee": -2.35, "kayn": -2.35, "sejuani": -2.37, "aatrox": -2.37, "udyr": -2.51]
        case "kassadin": return ["ezreal": 3.99, "akali": 3.11, "zoe": 3.07, "locke": 2.53, "fizz": 2.27, "azir": 2.20, "leblanc": 2.05, "ryze": 2.03, "syndra": 1.53, "viktor": 1.44, "tristana": 1.42, "katarina": 1.34, "irelia": 1.06, "aurelionsol": 1.05, "annie": 0.83, "ziggs": 0.82, "vladimir": 0.81, "sylas": 0.74, "aurora": 0.71, "yasuo": 0.59, "smolder": 0.58, "anivia": 0.55, "brand": 0.54, "malphite": 0.47, "taliyah": 0.46, "sion": 0.34, "veigar": 0.19, "ahri": -0.00, "velkoz": -0.01, "naafiri": -0.02, "vex": -0.07, "kayle": -0.19, "lissandra": -0.22, "mel": -0.25, "malzahar": -0.34, "orianna": -0.35, "cassiopeia": -0.40, "twistedfate": -0.45, "ekko": -0.55, "diana": -0.58, "galio": -0.66, "swain": -0.77, "hwei": -0.87, "xerath": -1.08, "akshan": -1.65, "lux": -1.70, "qiyana": -1.83, "yone": -2.44, "pantheon": -2.64, "talon": -2.65, "riven": -3.20, "zed": -3.47]
        case "katarina": return ["ezreal": 6.43, "taliyah": 4.61, "syndra": 4.56, "aurora": 3.85, "locke": 3.23, "swain": 3.12, "sivir": 2.89, "missfortune": 2.83, "velkoz": 2.80, "jhin": 2.78, "caitlyn": 2.72, "sion": 2.66, "veigar": 2.48, "zed": 2.44, "hwei": 2.32, "yone": 2.31, "zoe": 2.28, "zeri": 2.20, "yunara": 1.91, "jinx": 1.87, "xerath": 1.68, "aphelios": 1.67, "talon": 1.65, "smolder": 1.56, "ahri": 1.51, "ziggs": 1.35, "ashe": 1.33, "twitch": 1.23, "kogmaw": 1.19, "viktor": 1.14, "malphite": 1.12, "orianna": 1.06, "twistedfate": 0.93, "pantheon": 0.92, "qiyana": 0.85, "varus": 0.77, "sylas": 0.59, "malzahar": 0.49, "naafiri": 0.43, "ryze": 0.32, "draven": 0.31, "anivia": 0.24, "brand": 0.19, "irelia": 0.13, "leblanc": 0.08, "azir": 0.03, "aurelionsol": 0.01, "tristana": -0.11, "lucian": -0.15, "cassiopeia": -0.16, "vex": -0.18, "annie": -0.27, "kaisa": -0.29, "samira": -0.42, "lux": -0.43, "mel": -0.43, "akshan": -0.65, "nilah": -0.90, "akali": -1.03, "lissandra": -1.19, "vayne": -1.27, "kalista": -1.31, "kassadin": -1.34, "ekko": -1.49, "corki": -1.55, "kayle": -1.66, "xayah": -1.69, "fizz": -2.33, "riven": -2.65, "galio": -2.67, "diana": -2.72, "yasuo": -2.94, "vladimir": -4.03]
        case "kayle": return ["ksante": 5.14, "garen": 3.58, "gangplank": 3.35, "illaoi": 3.30, "yorick": 3.24, "renekton": 3.19, "malzahar": 2.98, "volibear": 2.88, "singed": 2.84, "poppy": 2.55, "zaahen": 2.53, "olaf": 2.39, "urgot": 2.20, "akshan": 2.14, "gnar": 1.97, "ornn": 1.94, "sett": 1.91, "quinn": 1.91, "wukong": 1.87, "riven": 1.86, "yasuo": 1.85, "katarina": 1.66, "heimerdinger": 1.65, "locke": 1.44, "fiora": 1.33, "rumble": 1.32, "orianna": 1.17, "ezreal": 1.12, "mordekaiser": 0.97, "naafiri": 0.86, "zed": 0.86, "vayne": 0.77, "ambessa": 0.68, "darius": 0.65, "vex": 0.53, "aatrox": 0.43, "trundle": 0.43, "shen": 0.39, "mel": 0.34, "galio": 0.29, "drmundo": 0.29, "taliyah": 0.21, "kassadin": 0.19, "lissandra": 0.13, "kennen": 0.00, "maokai": -0.00, "anivia": -0.02, "tahmkench": -0.08, "syndra": -0.16, "lux": -0.18, "veigar": -0.23, "kled": -0.27, "pantheon": -0.32, "gwen": -0.34, "ahri": -0.40, "qiyana": -0.45, "viktor": -0.46, "diana": -0.50, "warwick": -0.55, "azir": -0.59, "camille": -0.60, "cassiopeia": -0.67, "vladimir": -0.69, "talon": -0.88, "velkoz": -0.89, "tryndamere": -0.99, "yone": -1.03, "zoe": -1.11, "twistedfate": -1.20, "jayce": -1.24, "jax": -1.32, "xerath": -1.33, "chogath": -1.48, "annie": -1.57, "leblanc": -1.70, "ekko": -1.75, "ryze": -1.92, "nasus": -1.94, "sion": -1.95, "fizz": -2.00, "aurelionsol": -2.33, "swain": -2.34, "akali": -2.37, "aurora": -2.39, "irelia": -2.49, "gragas": -2.58, "teemo": -2.61, "sylas": -2.81, "hwei": -2.82, "malphite": -3.10]
        case "kayn": return ["locke": 4.13, "naafiri": 3.31, "teemo": 2.62, "qiyana": 2.46, "jayce": 2.44, "karthus": 2.35, "amumu": 2.27, "malphite": 1.88, "nidalee": 1.80, "xinzhao": 1.62, "jax": 1.46, "quinn": 1.39, "chogath": 1.20, "warwick": 1.18, "zac": 1.13, "lillia": 1.10, "skarner": 1.09, "elise": 0.95, "sejuani": 0.84, "taliyah": 0.77, "gragas": 0.73, "nunu": 0.59, "aatrox": 0.56, "maokai": 0.54, "sylas": 0.37, "shaco": 0.37, "pantheon": 0.34, "rengar": 0.32, "fizz": 0.30, "leesin": 0.22, "zed": 0.22, "vi": 0.08, "hecarim": 0.05, "shyvana": 0.02, "kindred": -0.06, "viego": -0.09, "nocturne": -0.12, "udyr": -0.18, "drmundo": -0.28, "briar": -0.32, "ekko": -0.46, "graves": -0.50, "gwen": -0.53, "ambessa": -0.53, "fiddlesticks": -0.57, "diana": -0.78, "zyra": -0.80, "darius": -0.83, "ivern": -0.99, "jarvaniv": -1.12, "talon": -1.14, "khazix": -1.17, "masteryi": -1.22, "zaahen": -1.25, "evelynn": -1.31, "sion": -1.51, "trundle": -1.55, "reksai": -1.67, "belveth": -1.88, "volibear": -2.06, "rammus": -2.13, "wukong": -3.25]
        case "kennen": return ["volibear": 4.06, "vayne": 3.22, "illaoi": 2.65, "poppy": 2.61, "gnar": 2.25, "quinn": 2.15, "ambessa": 2.11, "darius": 2.10, "riven": 2.02, "gwen": 1.65, "yone": 1.64, "jax": 1.60, "rumble": 1.35, "trundle": 1.20, "vladimir": 1.17, "ksante": 1.15, "sett": 1.12, "aatrox": 1.11, "kled": 1.07, "tahmkench": 0.96, "urgot": 0.91, "singed": 0.80, "warwick": 0.73, "akali": 0.45, "fiora": 0.44, "heimerdinger": 0.38, "pantheon": 0.36, "yasuo": 0.32, "maokai": 0.22, "lissandra": 0.20, "chogath": 0.14, "gragas": 0.10, "kayle": -0.00, "sylas": -0.02, "wukong": -0.20, "malzahar": -0.21, "gangplank": -0.26, "tryndamere": -0.28, "shen": -0.44, "aurora": -0.52, "renekton": -0.55, "anivia": -0.56, "teemo": -0.60, "zaahen": -0.61, "garen": -0.74, "mordekaiser": -0.78, "jayce": -1.04, "ornn": -1.12, "sion": -1.18, "malphite": -1.57, "camille": -1.60, "nasus": -1.65, "swain": -2.20, "ryze": -2.25, "olaf": -2.61, "yorick": -3.07, "drmundo": -3.27, "irelia": -4.28]
        case "khazix": return ["locke": 4.32, "zed": 3.23, "jayce": 2.98, "taliyah": 2.70, "sylas": 2.28, "pantheon": 2.24, "zaahen": 2.23, "ambessa": 2.08, "quinn": 1.80, "fizz": 1.67, "lillia": 1.19, "kayn": 1.17, "evelynn": 1.09, "reksai": 0.98, "volibear": 0.98, "gwen": 0.89, "ekko": 0.83, "vi": 0.80, "nidalee": 0.78, "jarvaniv": 0.60, "graves": 0.57, "qiyana": 0.56, "nocturne": 0.49, "warwick": 0.38, "elise": 0.36, "udyr": 0.27, "amumu": 0.25, "briar": 0.21, "jax": 0.18, "masteryi": 0.12, "trundle": 0.09, "viego": 0.05, "karthus": 0.05, "maokai": 0.02, "diana": -0.00, "shyvana": -0.02, "xinzhao": -0.03, "leesin": -0.09, "malphite": -0.16, "nunu": -0.17, "teemo": -0.37, "zac": -0.44, "kindred": -0.45, "skarner": -0.73, "talon": -0.82, "ivern": -0.91, "rammus": -0.92, "aatrox": -0.95, "darius": -1.24, "wukong": -1.47, "hecarim": -1.64, "drmundo": -1.82, "zyra": -1.85, "shaco": -2.07, "belveth": -2.08, "fiddlesticks": -2.13, "sejuani": -2.18, "chogath": -2.22, "gragas": -2.88, "naafiri": -3.49, "sion": -3.63, "rengar": -3.76]
        case "kindred": return ["jayce": 5.11, "pantheon": 3.73, "belveth": 2.80, "warwick": 2.75, "quinn": 2.48, "zed": 2.10, "ambessa": 2.04, "lillia": 1.90, "teemo": 1.89, "rengar": 1.87, "jarvaniv": 1.76, "jax": 1.73, "darius": 1.57, "ekko": 1.50, "reksai": 1.42, "zaahen": 1.31, "hecarim": 1.27, "gwen": 1.25, "aatrox": 1.23, "sylas": 1.05, "maokai": 0.88, "qiyana": 0.79, "viego": 0.74, "udyr": 0.73, "locke": 0.73, "nunu": 0.68, "evelynn": 0.63, "shyvana": 0.52, "khazix": 0.45, "leesin": 0.44, "vi": 0.41, "fizz": 0.28, "skarner": 0.15, "xinzhao": 0.14, "nocturne": 0.13, "kayn": 0.06, "taliyah": -0.03, "zyra": -0.09, "diana": -0.26, "malphite": -0.30, "amumu": -0.31, "volibear": -0.41, "briar": -0.46, "zac": -0.63, "trundle": -0.67, "rammus": -0.70, "shaco": -0.78, "karthus": -0.78, "drmundo": -0.83, "ivern": -0.95, "naafiri": -1.02, "masteryi": -1.02, "graves": -1.08, "chogath": -1.08, "sion": -1.14, "gragas": -1.18, "fiddlesticks": -1.37, "talon": -1.93, "wukong": -2.16, "elise": -3.17, "sejuani": -3.37, "nidalee": -3.40]
        case "kled": return ["drmundo": 3.20, "volibear": 3.14, "yone": 2.74, "jax": 2.10, "olaf": 1.75, "darius": 1.45, "urgot": 1.41, "camille": 1.17, "yorick": 1.13, "chogath": 1.10, "ambessa": 1.09, "shen": 1.03, "jayce": 1.00, "quinn": 0.95, "renekton": 0.90, "akali": 0.81, "nasus": 0.73, "riven": 0.70, "gnar": 0.67, "vladimir": 0.66, "illaoi": 0.59, "sett": 0.58, "vayne": 0.56, "sion": 0.51, "warwick": 0.48, "heimerdinger": 0.43, "lissandra": 0.40, "wukong": 0.39, "trundle": 0.35, "yasuo": 0.28, "kayle": 0.27, "gangplank": 0.26, "poppy": 0.25, "malzahar": 0.20, "ksante": 0.19, "teemo": 0.13, "ornn": 0.12, "aurora": 0.08, "mordekaiser": 0.05, "garen": 0.01, "tahmkench": 0.01, "sylas": 0.01, "gwen": -0.08, "maokai": -0.17, "anivia": -0.23, "malphite": -0.26, "swain": -0.32, "ryze": -0.36, "pantheon": -0.49, "aatrox": -0.54, "rumble": -0.65, "tryndamere": -0.68, "irelia": -0.84, "zaahen": -0.84, "gragas": -1.02, "kennen": -1.07, "singed": -2.51, "fiora": -4.78]
        case "kogmaw": return ["kaisa": 3.10, "ezreal": 2.97, "lucian": 2.73, "draven": 2.64, "sivir": 1.95, "tristana": 1.95, "zeri": 1.57, "yunara": 1.52, "kalista": 1.24, "xerath": 1.21, "ziggs": 1.19, "ashe": 0.93, "samira": 0.92, "jinx": 0.73, "corki": 0.73, "vayne": 0.61, "twitch": 0.58, "viktor": 0.45, "jhin": 0.43, "caitlyn": 0.41, "smolder": 0.13, "nilah": 0.04, "karthus": -0.22, "mel": -0.40, "syndra": -0.47, "aurelionsol": -0.64, "xayah": -0.82, "yasuo": -0.88, "aphelios": -0.89, "missfortune": -1.08, "katarina": -1.19, "swain": -1.29, "velkoz": -1.74, "varus": -1.77, "veigar": -1.86, "hwei": -2.01]
        case "ksante": return ["mordekaiser": 2.52, "nasus": 2.12, "sylas": 1.62, "malphite": 1.38, "gragas": 1.22, "maokai": 1.13, "tahmkench": 1.05, "chogath": 1.04, "drmundo": 0.99, "volibear": 0.99, "sion": 0.85, "anivia": 0.80, "warwick": 0.75, "olaf": 0.65, "lissandra": 0.64, "irelia": 0.54, "jayce": 0.51, "trundle": 0.51, "wukong": 0.51, "quinn": 0.38, "jax": 0.28, "teemo": 0.23, "gangplank": 0.09, "ornn": 0.09, "kled": -0.19, "sett": -0.30, "aatrox": -0.35, "rumble": -0.64, "aurora": -0.79, "ryze": -0.86, "gwen": -0.94, "zaahen": -0.95, "pantheon": -0.97, "shen": -0.99, "vayne": -1.00, "camille": -1.04, "yasuo": -1.09, "renekton": -1.10, "kennen": -1.15, "ambessa": -1.23, "swain": -1.39, "yone": -1.40, "vladimir": -1.44, "yorick": -1.55, "akali": -1.62, "tryndamere": -1.74, "poppy": -1.76, "illaoi": -1.89, "malzahar": -2.55, "heimerdinger": -2.78, "gnar": -2.79, "riven": -2.87, "darius": -2.94, "urgot": -3.18, "garen": -3.23, "fiora": -3.49, "singed": -4.05, "kayle": -5.14]
        case "leblanc": return ["ezreal": 4.49, "syndra": 3.09, "orianna": 2.82, "azir": 2.82, "locke": 2.71, "yone": 2.65, "zoe": 1.71, "kayle": 1.70, "smolder": 1.69, "neeko": 1.61, "taliyah": 1.60, "riven": 1.54, "hwei": 1.53, "brand": 1.34, "talon": 1.33, "soraka": 1.18, "swain": 1.17, "velkoz": 1.02, "tahmkench": 0.85, "zyra": 0.83, "tristana": 0.82, "pantheon": 0.79, "aurelionsol": 0.75, "annie": 0.73, "veigar": 0.71, "rakan": 0.69, "anivia": 0.68, "viktor": 0.59, "malphite": 0.58, "ashe": 0.49, "ahri": 0.45, "shaco": 0.35, "nami": 0.29, "xerath": 0.24, "akali": 0.23, "karma": 0.20, "cassiopeia": 0.18, "taric": 0.09, "braum": 0.05, "pyke": -0.05, "katarina": -0.08, "fizz": -0.09, "morgana": -0.12, "blitzcrank": -0.16, "renata": -0.22, "irelia": -0.25, "yasuo": -0.27, "senna": -0.27, "seraphine": -0.35, "zed": -0.40, "ekko": -0.44, "alistar": -0.52, "ziggs": -0.60, "elise": -0.60, "galio": -0.63, "leona": -0.65, "sylas": -0.65, "zilean": -0.79, "mel": -1.00, "maokai": -1.04, "aurora": -1.13, "vladimir": -1.24, "ryze": -1.33, "yuumi": -1.33, "thresh": -1.41, "diana": -1.42, "qiyana": -1.61, "sona": -1.65, "lux": -1.66, "sion": -1.73, "lissandra": -1.79, "rell": -1.98, "naafiri": -2.04, "kassadin": -2.05, "twistedfate": -2.32, "janna": -2.49, "akshan": -2.65, "poppy": -3.10, "lulu": -3.18, "bard": -3.29, "nautilus": -3.53, "milio": -4.38, "malzahar": -4.76, "vex": -4.87]
        case "leesin": return ["zed": 3.10, "locke": 3.09, "jayce": 2.94, "qiyana": 2.74, "jax": 2.32, "teemo": 1.64, "ambessa": 1.17, "aatrox": 0.94, "fizz": 0.92, "maokai": 0.87, "talon": 0.81, "rengar": 0.64, "amumu": 0.50, "karthus": 0.31, "quinn": 0.27, "jarvaniv": 0.25, "trundle": 0.22, "khazix": 0.09, "hecarim": 0.09, "nocturne": 0.08, "sejuani": 0.04, "nidalee": -0.03, "sylas": -0.12, "viego": -0.19, "kayn": -0.22, "skarner": -0.34, "gwen": -0.38, "kindred": -0.44, "graves": -0.53, "diana": -0.53, "pantheon": -0.54, "reksai": -0.56, "masteryi": -0.59, "taliyah": -0.59, "fiddlesticks": -0.77, "ekko": -0.79, "nunu": -0.86, "vi": -0.87, "xinzhao": -1.03, "gragas": -1.20, "elise": -1.24, "warwick": -1.24, "ivern": -1.24, "lillia": -1.27, "rammus": -1.29, "briar": -1.32, "malphite": -1.38, "evelynn": -1.42, "zac": -1.44, "sion": -1.59, "udyr": -1.61, "darius": -1.67, "belveth": -1.79, "wukong": -1.86, "shaco": -2.08, "drmundo": -2.27, "naafiri": -2.31, "volibear": -2.33, "shyvana": -2.40, "chogath": -2.42, "zyra": -2.63, "zaahen": -2.78]
        case "leona": return ["elise": 5.32, "yuumi": 4.57, "ashe": 3.07, "sylas": 2.90, "blitzcrank": 2.73, "zoe": 2.31, "nautilus": 2.27, "camille": 1.95, "zyra": 1.76, "xerath": 1.49, "lulu": 1.26, "poppy": 1.16, "karma": 1.13, "pantheon": 1.05, "pyke": 0.88, "nami": 0.83, "hwei": 0.76, "leblanc": 0.65, "brand": 0.39, "senna": 0.38, "lux": 0.34, "seraphine": 0.33, "alistar": 0.29, "thresh": 0.28, "bard": 0.22, "maokai": 0.21, "amumu": 0.21, "tahmkench": -0.08, "milio": -0.12, "braum": -0.31, "sona": -0.33, "renata": -0.40, "velkoz": -0.56, "neeko": -0.61, "rell": -0.62, "soraka": -0.68, "shen": -0.82, "janna": -0.85, "shaco": -0.87, "rakan": -0.91, "galio": -1.18, "swain": -1.69, "zilean": -1.78, "taric": -2.37, "morgana": -2.72]
        case "lillia": return ["sejuani": 5.39, "zac": 3.44, "malphite": 3.19, "jax": 3.07, "drmundo": 3.02, "skarner": 2.85, "shyvana": 2.62, "rammus": 2.50, "chogath": 2.50, "teemo": 2.11, "pantheon": 2.00, "naafiri": 1.70, "sion": 1.56, "leesin": 1.27, "warwick": 1.20, "wukong": 1.15, "zaahen": 1.14, "trundle": 1.07, "ivern": 1.06, "gragas": 1.00, "xinzhao": 1.00, "qiyana": 0.91, "volibear": 0.85, "vi": 0.83, "sylas": 0.64, "shaco": 0.64, "udyr": 0.62, "jayce": 0.59, "talon": 0.53, "darius": 0.53, "amumu": 0.49, "elise": 0.29, "graves": 0.27, "ekko": 0.27, "zyra": 0.19, "quinn": 0.17, "viego": 0.06, "nocturne": 0.05, "masteryi": 0.03, "zed": 0.03, "locke": 0.01, "fizz": -0.07, "reksai": -0.15, "gwen": -0.20, "karthus": -0.26, "hecarim": -0.35, "evelynn": -0.36, "taliyah": -0.37, "nunu": -0.56, "jarvaniv": -0.62, "nidalee": -0.87, "belveth": -0.92, "maokai": -0.93, "kayn": -1.10, "khazix": -1.19, "aatrox": -1.20, "diana": -1.22, "briar": -1.27, "fiddlesticks": -1.30, "kindred": -1.90, "ambessa": -2.13, "rengar": -3.41]
        case "lissandra": return ["akali": 4.25, "ezreal": 4.20, "yone": 3.26, "yasuo": 3.13, "volibear": 2.83, "sion": 2.58, "garen": 2.56, "jax": 2.53, "naafiri": 2.34, "talon": 2.28, "riven": 2.19, "irelia": 2.14, "fiora": 2.04, "zaahen": 1.94, "pantheon": 1.92, "darius": 1.85, "tristana": 1.85, "leblanc": 1.79, "gnar": 1.39, "yorick": 1.36, "fizz": 1.32, "ambessa": 1.27, "katarina": 1.19, "drmundo": 1.15, "ryze": 1.14, "smolder": 1.12, "taliyah": 1.03, "vex": 1.02, "gragas": 0.95, "gwen": 0.91, "camille": 0.88, "teemo": 0.87, "jayce": 0.83, "qiyana": 0.70, "olaf": 0.64, "diana": 0.61, "gangplank": 0.58, "singed": 0.43, "cassiopeia": 0.42, "aatrox": 0.38, "heimerdinger": 0.38, "nasus": 0.27, "illaoi": 0.27, "vladimir": 0.26, "rumble": 0.25, "kassadin": 0.22, "vayne": 0.17, "mordekaiser": 0.12, "shen": 0.11, "trundle": 0.11, "malphite": 0.02, "warwick": -0.03, "aurelionsol": -0.04, "ornn": -0.07, "kayle": -0.13, "ekko": -0.14, "renekton": -0.17, "kennen": -0.20, "locke": -0.22, "velkoz": -0.27, "galio": -0.38, "urgot": -0.38, "kled": -0.40, "ahri": -0.41, "chogath": -0.41, "mel": -0.42, "zed": -0.46, "ksante": -0.64, "aurora": -0.76, "tahmkench": -0.77, "malzahar": -0.82, "zoe": -0.82, "sett": -0.93, "ziggs": -0.97, "orianna": -1.06, "akshan": -1.13, "annie": -1.14, "sylas": -1.16, "brand": -1.17, "veigar": -1.19, "xerath": -1.40, "tryndamere": -1.47, "twistedfate": -1.58, "hwei": -1.81, "viktor": -1.92, "syndra": -1.98, "azir": -2.20, "anivia": -2.40, "lux": -2.60, "swain": -3.62]
        case "locke": return ["ezreal": 5.03, "smolder": 4.01, "syndra": 3.54, "malphite": 3.06, "pantheon": 2.63, "orianna": 2.19, "veigar": 2.18, "ziggs": 2.02, "twistedfate": 1.94, "xerath": 1.68, "malzahar": 1.61, "lux": 1.42, "sion": 1.39, "viktor": 1.33, "vex": 1.10, "azir": 0.95, "hwei": 0.91, "irelia": 0.47, "shyvana": 0.39, "zoe": 0.38, "ryze": 0.27, "tristana": 0.25, "udyr": 0.25, "lissandra": 0.22, "nocturne": 0.21, "sylas": 0.17, "lillia": -0.01, "mel": -0.11, "volibear": -0.17, "skarner": -0.17, "ivern": -0.23, "naafiri": -0.26, "karthus": -0.28, "gragas": -0.31, "velkoz": -0.33, "nunu": -0.36, "aurora": -0.36, "taliyah": -0.39, "fiddlesticks": -0.46, "gwen": -0.49, "vladimir": -0.49, "akshan": -0.52, "cassiopeia": -0.52, "amumu": -0.63, "anivia": -0.65, "nidalee": -0.72, "kindred": -0.73, "zyra": -0.85, "swain": -0.89, "ambessa": -0.89, "annie": -0.97, "rammus": -0.99, "belveth": -0.99, "brand": -1.02, "zaahen": -1.10, "xinzhao": -1.14, "hecarim": -1.14, "warwick": -1.20, "sejuani": -1.21, "ahri": -1.36, "elise": -1.36, "fizz": -1.41, "zed": -1.43, "kayle": -1.44, "yone": -1.57, "viego": -1.61, "reksai": -1.64, "rengar": -1.72, "talon": -1.85, "zac": -1.97, "masteryi": -2.05, "diana": -2.06, "aurelionsol": -2.13, "riven": -2.13, "graves": -2.33, "briar": -2.37, "evelynn": -2.49, "kassadin": -2.53, "yasuo": -2.69, "leblanc": -2.71, "galio": -2.84, "shaco": -2.87, "qiyana": -2.89, "akali": -2.97, "leesin": -3.09, "ekko": -3.12, "katarina": -3.23, "jarvaniv": -3.37, "vi": -4.03, "kayn": -4.13, "khazix": -4.32]
        case "lucian": return ["ezreal": 2.80, "nilah": 1.90, "twitch": 1.71, "tristana": 1.55, "xerath": 1.41, "sivir": 1.28, "vayne": 0.99, "zeri": 0.75, "syndra": 0.63, "kaisa": 0.47, "katarina": 0.15, "yunara": -0.10, "corki": -0.18, "ashe": -0.18, "aphelios": -0.45, "caitlyn": -0.47, "aurelionsol": -0.47, "jinx": -0.68, "jhin": -0.79, "xayah": -0.82, "smolder": -0.84, "ziggs": -0.89, "draven": -1.09, "missfortune": -1.34, "swain": -1.42, "samira": -1.67, "kalista": -1.74, "varus": -2.06, "veigar": -2.12, "yasuo": -2.25, "viktor": -2.48, "hwei": -2.50, "karthus": -2.55, "kogmaw": -2.73, "mel": -3.51, "velkoz": -3.86]
        case "lulu": return ["camille": 6.49, "shaco": 5.06, "ashe": 4.30, "leblanc": 3.18, "renata": 1.95, "pantheon": 1.71, "sylas": 1.63, "shen": 1.62, "milio": 1.61, "swain": 1.57, "janna": 1.43, "poppy": 1.31, "zoe": 1.22, "brand": 1.09, "morgana": 1.01, "karma": 0.77, "neeko": 0.75, "hwei": 0.75, "bard": 0.71, "yuumi": 0.47, "alistar": 0.47, "elise": 0.43, "taric": 0.42, "galio": 0.36, "nautilus": 0.21, "rakan": 0.17, "soraka": 0.07, "zilean": -0.09, "xerath": -0.18, "lux": -0.36, "rell": -0.41, "tahmkench": -0.42, "zyra": -0.44, "sona": -0.50, "nami": -0.77, "pyke": -0.91, "seraphine": -1.02, "thresh": -1.25, "leona": -1.26, "braum": -1.42, "blitzcrank": -1.55, "velkoz": -1.63, "senna": -1.69, "maokai": -2.00, "amumu": -3.37]
        case "lux": return ["ezreal": 5.19, "yone": 3.54, "sylas": 2.74, "akshan": 2.69, "lissandra": 2.60, "ashe": 2.58, "azir": 2.55, "vex": 2.49, "viktor": 2.36, "qiyana": 2.29, "smolder": 2.14, "zed": 2.12, "senna": 2.06, "brand": 1.95, "hwei": 1.90, "annie": 1.89, "galio": 1.85, "irelia": 1.83, "taric": 1.81, "akali": 1.76, "veigar": 1.72, "kassadin": 1.70, "leblanc": 1.66, "shen": 1.63, "orianna": 1.60, "alistar": 1.45, "rakan": 1.42, "swain": 1.40, "tristana": 1.29, "pantheon": 0.99, "morgana": 0.93, "neeko": 0.85, "ekko": 0.85, "tahmkench": 0.80, "ahri": 0.64, "malzahar": 0.61, "shaco": 0.58, "syndra": 0.47, "fizz": 0.47, "zoe": 0.44, "katarina": 0.43, "lulu": 0.36, "rell": 0.31, "diana": 0.26, "ziggs": 0.20, "anivia": 0.18, "kayle": 0.18, "vladimir": 0.16, "seraphine": 0.15, "mel": 0.15, "poppy": 0.12, "twistedfate": 0.04, "aurelionsol": -0.07, "camille": -0.12, "naafiri": -0.21, "cassiopeia": -0.27, "milio": -0.28, "aurora": -0.28, "ryze": -0.30, "renata": -0.31, "braum": -0.31, "leona": -0.34, "yuumi": -0.41, "amumu": -0.47, "malphite": -0.48, "thresh": -0.53, "velkoz": -0.55, "sona": -0.56, "taliyah": -0.70, "nautilus": -0.75, "zyra": -0.81, "sion": -0.90, "janna": -0.96, "zilean": -0.98, "karma": -1.01, "maokai": -1.03, "talon": -1.10, "yasuo": -1.23, "locke": -1.42, "bard": -1.68, "pyke": -1.91, "soraka": -1.93, "blitzcrank": -1.98, "xerath": -2.11, "nami": -2.18, "riven": -2.31, "elise": -2.43]
        case "malphite": return ["vayne": 6.74, "tryndamere": 4.95, "irelia": 3.85, "jayce": 3.78, "yasuo": 3.76, "gnar": 3.71, "qiyana": 3.35, "kayle": 3.10, "fiora": 2.90, "zed": 2.84, "teemo": 2.82, "pantheon": 2.81, "wukong": 2.60, "riven": 2.16, "syndra": 2.04, "sett": 2.01, "akshan": 1.97, "jax": 1.65, "kennen": 1.57, "quinn": 1.54, "leesin": 1.38, "aatrox": 1.16, "aurora": 1.15, "gangplank": 0.99, "yorick": 0.97, "rengar": 0.92, "viego": 0.86, "talon": 0.84, "camille": 0.75, "yone": 0.69, "volibear": 0.66, "xinzhao": 0.62, "briar": 0.59, "darius": 0.58, "vladimir": 0.56, "garen": 0.54, "lux": 0.48, "heimerdinger": 0.47, "trundle": 0.39, "ambessa": 0.33, "kindred": 0.30, "nocturne": 0.27, "kled": 0.26, "khazix": 0.16, "ekko": -0.00, "lissandra": -0.02, "diana": -0.05, "zaahen": -0.13, "udyr": -0.14, "cassiopeia": -0.19, "azir": -0.21, "karthus": -0.22, "annie": -0.23, "xerath": -0.26, "belveth": -0.28, "hecarim": -0.35, "fiddlesticks": -0.37, "ezreal": -0.40, "rammus": -0.45, "kassadin": -0.47, "renekton": -0.49, "aurelionsol": -0.49, "vex": -0.50, "skarner": -0.51, "leblanc": -0.58, "galio": -0.61, "zyra": -0.64, "amumu": -0.65, "mel": -0.66, "nunu": -0.67, "velkoz": -0.67, "veigar": -0.74, "zoe": -0.77, "jarvaniv": -0.81, "reksai": -0.84, "evelynn": -0.87, "malzahar": -0.90, "masteryi": -0.97, "akali": -1.03, "nidalee": -1.04, "elise": -1.04, "katarina": -1.12, "orianna": -1.13, "poppy": -1.15, "fizz": -1.21, "urgot": -1.24, "zac": -1.30, "ksante": -1.38, "olaf": -1.44, "singed": -1.72, "gragas": -1.75, "vi": -1.82, "maokai": -1.83, "naafiri": -1.84, "kayn": -1.88, "warwick": -1.89, "hwei": -1.95, "rumble": -2.14, "illaoi": -2.22, "graves": -2.27, "anivia": -2.30, "shaco": -2.41, "gwen": -2.55, "taliyah": -2.58, "swain": -2.60, "nasus": -2.61, "mordekaiser": -2.65, "sejuani": -2.70, "ryze": -2.91, "locke": -3.06, "tahmkench": -3.18, "lillia": -3.19, "ornn": -3.20, "viktor": -3.24, "twistedfate": -3.34, "shyvana": -3.46, "sion": -3.90, "shen": -4.02, "chogath": -4.31, "drmundo": -4.63, "ahri": -4.92, "sylas": -5.23]
        case "malzahar": return ["ezreal": 6.14, "vladimir": 5.75, "leblanc": 4.76, "zoe": 4.06, "ryze": 3.17, "akali": 2.58, "ksante": 2.55, "darius": 1.88, "yasuo": 1.87, "pantheon": 1.81, "heimerdinger": 1.70, "aatrox": 1.39, "irelia": 1.30, "vayne": 1.25, "cassiopeia": 1.07, "vex": 1.05, "gragas": 1.02, "tahmkench": 0.93, "tristana": 0.92, "malphite": 0.90, "lissandra": 0.82, "sylas": 0.80, "illaoi": 0.76, "yorick": 0.70, "aurora": 0.65, "camille": 0.64, "naafiri": 0.62, "anivia": 0.50, "sett": 0.40, "kassadin": 0.34, "teemo": 0.30, "qiyana": 0.27, "jax": 0.26, "mel": 0.23, "kennen": 0.21, "singed": 0.19, "zed": 0.10, "azir": 0.10, "jayce": 0.10, "quinn": 0.10, "gnar": 0.08, "syndra": 0.07, "tryndamere": 0.03, "trundle": 0.00, "brand": -0.02, "rumble": -0.04, "orianna": -0.06, "velkoz": -0.09, "renekton": -0.18, "kled": -0.20, "gangplank": -0.22, "warwick": -0.22, "chogath": -0.27, "ambessa": -0.30, "gwen": -0.38, "nasus": -0.47, "katarina": -0.49, "shen": -0.52, "garen": -0.59, "mordekaiser": -0.59, "lux": -0.61, "ziggs": -0.62, "urgot": -0.72, "yone": -0.81, "smolder": -0.96, "riven": -1.01, "fiora": -1.13, "taliyah": -1.14, "ornn": -1.15, "viktor": -1.29, "fizz": -1.29, "zaahen": -1.39, "diana": -1.40, "veigar": -1.49, "volibear": -1.53, "locke": -1.61, "twistedfate": -1.68, "hwei": -1.77, "akshan": -1.83, "ahri": -1.84, "galio": -1.96, "drmundo": -2.12, "annie": -2.28, "talon": -2.53, "aurelionsol": -2.56, "ekko": -2.72, "swain": -2.72, "olaf": -2.74, "kayle": -2.98, "xerath": -4.36, "sion": -4.79]
        case "maokai": return ["pantheon": 4.19, "camille": 3.00, "qiyana": 2.96, "karma": 2.69, "pyke": 2.50, "nocturne": 2.45, "lulu": 2.00, "zed": 2.00, "sejuani": 2.00, "warwick": 1.99, "rakan": 1.96, "evelynn": 1.86, "malphite": 1.83, "brand": 1.63, "teemo": 1.60, "zoe": 1.57, "volibear": 1.46, "yorick": 1.46, "vi": 1.32, "hecarim": 1.22, "zac": 1.21, "blitzcrank": 1.08, "ashe": 1.06, "leblanc": 1.04, "lux": 1.03, "nunu": 0.98, "talon": 0.94, "lillia": 0.93, "shyvana": 0.92, "gragas": 0.83, "darius": 0.75, "sion": 0.74, "nami": 0.73, "wukong": 0.73, "graves": 0.70, "viego": 0.69, "soraka": 0.67, "bard": 0.49, "ambessa": 0.48, "rengar": 0.47, "garen": 0.46, "rammus": 0.45, "briar": 0.45, "akali": 0.45, "yuumi": 0.37, "hwei": 0.37, "heimerdinger": 0.36, "zyra": 0.29, "thresh": 0.28, "rumble": 0.22, "yasuo": 0.21, "skarner": 0.19, "vayne": 0.19, "riven": 0.18, "senna": 0.17, "kled": 0.17, "milio": 0.16, "nasus": 0.15, "reksai": 0.13, "trundle": 0.10, "urgot": 0.02, "kayle": 0.00, "elise": -0.02, "khazix": -0.02, "ivern": -0.02, "udyr": -0.04, "yone": -0.04, "amumu": -0.05, "naafiri": -0.06, "jayce": -0.07, "karthus": -0.08, "aatrox": -0.08, "tryndamere": -0.11, "renekton": -0.16, "gangplank": -0.18, "fiora": -0.19, "leona": -0.21, "kennen": -0.22, "chogath": -0.24, "swain": -0.25, "singed": -0.30, "jax": -0.30, "fiddlesticks": -0.32, "xinzhao": -0.40, "taliyah": -0.46, "kayn": -0.54, "tahmkench": -0.59, "vladimir": -0.63, "ornn": -0.64, "nautilus": -0.67, "olaf": -0.74, "morgana": -0.75, "nidalee": -0.79, "seraphine": -0.82, "rell": -0.87, "leesin": -0.87, "taric": -0.88, "kindred": -0.88, "xerath": -0.96, "velkoz": -0.98, "diana": -1.12, "ksante": -1.13, "masteryi": -1.14, "gnar": -1.17, "galio": -1.23, "drmundo": -1.24, "shaco": -1.27, "jarvaniv": -1.31, "sett": -1.43, "zaahen": -1.47, "janna": -1.49, "renata": -1.55, "ekko": -1.57, "sylas": -1.58, "sona": -1.60, "alistar": -1.71, "neeko": -1.73, "belveth": -1.82, "shen": -1.84, "gwen": -1.92, "poppy": -1.98, "mordekaiser": -2.18, "irelia": -2.37, "illaoi": -2.39, "zilean": -3.23, "braum": -3.53]
        case "masteryi": return ["zed": 4.56, "quinn": 2.95, "ambessa": 2.86, "jayce": 2.77, "rengar": 2.73, "nocturne": 2.50, "graves": 2.22, "diana": 2.21, "briar": 2.08, "locke": 2.05, "teemo": 2.03, "karthus": 1.64, "gwen": 1.35, "nunu": 1.35, "kayn": 1.22, "maokai": 1.14, "qiyana": 1.11, "taliyah": 1.09, "jarvaniv": 1.02, "kindred": 1.02, "malphite": 0.97, "talon": 0.91, "shyvana": 0.84, "pantheon": 0.84, "skarner": 0.77, "nidalee": 0.71, "aatrox": 0.69, "darius": 0.65, "leesin": 0.59, "zaahen": 0.34, "belveth": 0.32, "lillia": -0.03, "xinzhao": -0.06, "volibear": -0.07, "khazix": -0.12, "naafiri": -0.18, "vi": -0.21, "fiddlesticks": -0.23, "ekko": -0.25, "hecarim": -0.53, "gragas": -0.63, "warwick": -0.69, "fizz": -0.71, "zyra": -0.73, "trundle": -0.79, "viego": -0.81, "amumu": -0.82, "sylas": -1.14, "udyr": -1.31, "jax": -1.33, "elise": -1.39, "drmundo": -1.46, "ivern": -1.46, "rammus": -1.53, "zac": -1.78, "chogath": -2.40, "evelynn": -2.43, "sejuani": -2.45, "sion": -2.49, "reksai": -2.52, "shaco": -4.39, "wukong": -4.96]
        case "mel": return ["draven": 3.86, "xayah": 3.62, "lucian": 3.51, "ezreal": 3.49, "aphelios": 3.04, "caitlyn": 3.01, "irelia": 2.65, "ahri": 2.54, "yunara": 2.21, "smolder": 2.15, "akshan": 2.04, "zoe": 1.43, "vayne": 1.13, "vex": 1.05, "jinx": 1.01, "twitch": 1.01, "leblanc": 1.00, "zeri": 0.94, "twistedfate": 0.91, "varus": 0.76, "jhin": 0.76, "ziggs": 0.71, "tristana": 0.66, "malphite": 0.66, "vladimir": 0.64, "missfortune": 0.60, "aurora": 0.56, "sivir": 0.51, "sylas": 0.50, "kaisa": 0.44, "katarina": 0.43, "lissandra": 0.42, "kogmaw": 0.40, "kassadin": 0.25, "ashe": 0.15, "locke": 0.11, "corki": 0.07, "talon": 0.01, "qiyana": -0.01, "lux": -0.15, "sion": -0.19, "malzahar": -0.23, "anivia": -0.26, "samira": -0.29, "kayle": -0.34, "yone": -0.40, "brand": -0.42, "riven": -0.45, "hwei": -0.69, "kalista": -0.76, "viktor": -0.78, "swain": -0.80, "annie": -0.82, "veigar": -0.88, "nilah": -0.91, "ekko": -0.99, "fizz": -1.00, "orianna": -1.04, "ryze": -1.22, "taliyah": -1.26, "zed": -1.47, "akali": -1.48, "syndra": -1.50, "azir": -1.57, "cassiopeia": -1.69, "naafiri": -1.72, "velkoz": -1.90, "diana": -1.95, "pantheon": -2.30, "galio": -2.55, "yasuo": -3.13, "aurelionsol": -3.32, "xerath": -4.48]
        case "milio": return ["leblanc": 4.38, "pantheon": 3.20, "swain": 3.03, "morgana": 2.97, "seraphine": 2.10, "sylas": 2.10, "camille": 2.09, "shaco": 2.05, "neeko": 1.87, "ashe": 1.76, "janna": 1.50, "shen": 1.50, "zoe": 1.34, "hwei": 1.34, "pyke": 0.79, "nami": 0.45, "xerath": 0.32, "zyra": 0.31, "lux": 0.28, "yuumi": 0.25, "leona": 0.12, "galio": 0.07, "bard": 0.07, "taric": -0.07, "soraka": -0.09, "maokai": -0.16, "velkoz": -0.18, "poppy": -0.25, "renata": -0.29, "karma": -0.40, "sona": -0.48, "amumu": -0.65, "elise": -0.68, "braum": -0.69, "zilean": -0.72, "alistar": -0.84, "rell": -0.95, "nautilus": -1.05, "senna": -1.12, "brand": -1.12, "rakan": -1.13, "lulu": -1.61, "thresh": -1.97, "tahmkench": -2.13, "blitzcrank": -2.78]
        case "missfortune": return ["aphelios": 2.56, "kalista": 2.48, "vayne": 2.34, "ezreal": 2.21, "varus": 1.35, "lucian": 1.34, "caitlyn": 1.08, "samira": 1.08, "kogmaw": 1.08, "yunara": 0.88, "xayah": 0.62, "tristana": 0.54, "kaisa": 0.53, "veigar": 0.21, "jinx": -0.04, "ashe": -0.12, "syndra": -0.33, "draven": -0.40, "sivir": -0.46, "smolder": -0.59, "mel": -0.60, "jhin": -0.68, "corki": -0.80, "twitch": -0.95, "aurelionsol": -1.48, "nilah": -1.72, "velkoz": -2.07, "ziggs": -2.24, "hwei": -2.24, "xerath": -2.55, "zeri": -2.58, "yasuo": -2.65, "katarina": -2.83, "viktor": -3.31, "swain": -3.32, "karthus": -4.03]
        case "mordekaiser": return ["illaoi": 4.62, "chogath": 3.43, "renekton": 2.82, "malphite": 2.65, "maokai": 2.18, "gragas": 2.09, "tahmkench": 1.87, "trundle": 1.75, "rumble": 1.71, "irelia": 1.64, "wukong": 1.34, "jayce": 1.25, "urgot": 0.96, "sett": 0.88, "nasus": 0.85, "kennen": 0.78, "poppy": 0.64, "sylas": 0.63, "malzahar": 0.59, "garen": 0.56, "akali": 0.39, "riven": 0.38, "teemo": 0.28, "ryze": 0.19, "ornn": 0.15, "yasuo": 0.12, "sion": 0.09, "aatrox": 0.08, "volibear": 0.07, "vladimir": -0.02, "kled": -0.05, "drmundo": -0.12, "lissandra": -0.12, "camille": -0.15, "gangplank": -0.25, "yone": -0.25, "aurora": -0.37, "pantheon": -0.48, "gnar": -0.54, "swain": -0.61, "gwen": -0.73, "shen": -0.84, "yorick": -0.95, "kayle": -0.97, "jax": -1.39, "olaf": -1.41, "quinn": -1.41, "zaahen": -1.49, "tryndamere": -1.49, "anivia": -1.58, "warwick": -1.65, "ambessa": -1.79, "singed": -1.88, "darius": -2.11, "heimerdinger": -2.22, "ksante": -2.52, "fiora": -3.00, "vayne": -3.15]
        case "morgana": return ["hwei": 3.58, "leona": 2.72, "pantheon": 2.67, "swain": 2.19, "taric": 1.80, "zoe": 1.76, "braum": 1.66, "alistar": 1.58, "rakan": 1.38, "sylas": 1.26, "shaco": 0.95, "nautilus": 0.87, "elise": 0.76, "maokai": 0.75, "thresh": 0.56, "camille": 0.33, "leblanc": 0.12, "poppy": -0.00, "ashe": -0.03, "neeko": -0.13, "pyke": -0.13, "zilean": -0.26, "amumu": -0.38, "bard": -0.43, "soraka": -0.74, "zyra": -0.76, "senna": -0.79, "renata": -0.90, "lux": -0.93, "blitzcrank": -0.99, "lulu": -1.01, "shen": -1.02, "tahmkench": -1.08, "rell": -1.13, "nami": -1.16, "sona": -1.26, "brand": -1.46, "galio": -1.50, "seraphine": -1.58, "karma": -1.62, "xerath": -1.86, "janna": -1.99, "velkoz": -2.08, "milio": -2.97, "yuumi": -3.30]
        case "naafiri": return ["ezreal": 5.47, "teemo": 3.90, "khazix": 3.49, "ivern": 3.32, "jayce": 3.18, "graves": 2.53, "udyr": 2.53, "qiyana": 2.52, "sylas": 2.47, "leesin": 2.31, "rengar": 2.14, "zed": 2.08, "leblanc": 2.04, "malphite": 1.84, "mel": 1.72, "shaco": 1.71, "elise": 1.59, "volibear": 1.51, "ahri": 1.49, "orianna": 1.43, "karthus": 1.38, "anivia": 1.37, "gragas": 1.34, "zoe": 1.25, "gwen": 1.25, "aurelionsol": 1.08, "darius": 1.06, "annie": 1.05, "kindred": 1.02, "zaahen": 0.92, "xerath": 0.84, "quinn": 0.76, "veigar": 0.62, "drmundo": 0.60, "ryze": 0.56, "viego": 0.56, "cassiopeia": 0.42, "nidalee": 0.37, "evelynn": 0.37, "velkoz": 0.35, "pantheon": 0.33, "locke": 0.26, "fiddlesticks": 0.25, "lux": 0.21, "masteryi": 0.18, "xinzhao": 0.11, "sejuani": 0.09, "syndra": 0.07, "galio": 0.07, "maokai": 0.06, "kassadin": 0.02, "twistedfate": -0.08, "irelia": -0.09, "hwei": -0.13, "jax": -0.35, "aurora": -0.36, "amumu": -0.38, "vladimir": -0.42, "katarina": -0.43, "trundle": -0.44, "akshan": -0.47, "akali": -0.54, "taliyah": -0.56, "ambessa": -0.57, "malzahar": -0.62, "chogath": -0.68, "aatrox": -0.72, "diana": -0.78, "vi": -0.78, "azir": -0.80, "zac": -0.85, "kayle": -0.86, "ekko": -1.00, "jarvaniv": -1.09, "briar": -1.09, "rammus": -1.09, "fizz": -1.17, "warwick": -1.22, "viktor": -1.26, "talon": -1.32, "nocturne": -1.42, "yasuo": -1.48, "vex": -1.65, "shyvana": -1.68, "lillia": -1.70, "belveth": -1.75, "reksai": -2.23, "lissandra": -2.34, "skarner": -2.40, "nunu": -2.56, "kayn": -3.31, "zyra": -3.53, "sion": -3.55, "yone": -3.81, "wukong": -3.92, "hecarim": -4.01]
        case "nami": return ["pantheon": 3.29, "shaco": 2.83, "ashe": 2.65, "camille": 2.64, "swain": 2.60, "xerath": 2.19, "lux": 2.18, "soraka": 1.47, "shen": 1.42, "neeko": 1.38, "sylas": 1.32, "elise": 1.26, "karma": 1.19, "zilean": 1.16, "morgana": 1.16, "pyke": 1.06, "lulu": 0.77, "sona": 0.77, "velkoz": 0.76, "zoe": 0.76, "hwei": 0.71, "janna": 0.67, "rakan": 0.46, "seraphine": 0.45, "poppy": 0.41, "brand": 0.22, "renata": 0.11, "tahmkench": 0.02, "rell": -0.10, "bard": -0.12, "senna": -0.17, "leblanc": -0.29, "alistar": -0.35, "nautilus": -0.38, "milio": -0.45, "yuumi": -0.56, "taric": -0.59, "maokai": -0.73, "zyra": -0.76, "leona": -0.83, "braum": -1.12, "galio": -1.33, "thresh": -1.41, "blitzcrank": -1.47, "amumu": -2.22]
        case "nasus": return ["vladimir": 5.65, "drmundo": 3.63, "irelia": 2.88, "gnar": 2.86, "tryndamere": 2.83, "malphite": 2.61, "vayne": 2.38, "yasuo": 2.28, "kayle": 1.94, "kennen": 1.65, "akali": 1.60, "teemo": 1.56, "renekton": 1.35, "poppy": 1.10, "heimerdinger": 1.04, "jayce": 0.94, "singed": 0.81, "malzahar": 0.47, "yorick": 0.36, "fiora": 0.30, "pantheon": 0.28, "aurora": 0.26, "sett": 0.21, "ryze": 0.13, "olaf": -0.12, "maokai": -0.15, "trundle": -0.17, "lissandra": -0.27, "chogath": -0.33, "jax": -0.46, "quinn": -0.66, "gwen": -0.73, "kled": -0.73, "warwick": -0.76, "riven": -0.78, "camille": -0.82, "mordekaiser": -0.85, "volibear": -0.88, "sion": -0.92, "swain": -0.92, "illaoi": -0.97, "yone": -1.01, "rumble": -1.12, "darius": -1.17, "tahmkench": -1.18, "ornn": -1.24, "shen": -1.28, "gragas": -1.30, "gangplank": -1.33, "anivia": -1.34, "sylas": -1.56, "urgot": -1.83, "ksante": -2.12, "wukong": -2.32, "garen": -2.40, "ambessa": -2.82, "aatrox": -3.37, "zaahen": -3.39]
        case "nautilus": return ["yuumi": 4.95, "ashe": 3.70, "camille": 3.67, "leblanc": 3.53, "zoe": 3.46, "karma": 2.65, "shaco": 2.45, "pantheon": 2.31, "sylas": 2.23, "tahmkench": 1.81, "zyra": 1.56, "poppy": 1.54, "xerath": 1.36, "pyke": 1.27, "shen": 1.06, "milio": 1.05, "lux": 0.75, "maokai": 0.67, "velkoz": 0.65, "sona": 0.55, "senna": 0.50, "bard": 0.42, "nami": 0.38, "brand": 0.25, "blitzcrank": 0.24, "lulu": -0.21, "zilean": -0.31, "janna": -0.32, "soraka": -0.50, "elise": -0.56, "thresh": -0.81, "morgana": -0.87, "seraphine": -1.07, "hwei": -1.42, "neeko": -1.61, "swain": -2.15, "amumu": -2.24, "leona": -2.27, "galio": -2.45, "braum": -2.54, "alistar": -2.63, "rakan": -3.10, "taric": -3.23, "renata": -3.30, "rell": -4.36]
        case "neeko": return ["elise": 2.14, "poppy": 2.02, "shaco": 1.76, "maokai": 1.73, "nautilus": 1.61, "camille": 1.25, "velkoz": 1.10, "hwei": 1.02, "pantheon": 0.99, "thresh": 0.98, "amumu": 0.90, "leona": 0.61, "swain": 0.47, "xerath": 0.45, "brand": 0.43, "braum": 0.36, "ashe": 0.25, "bard": 0.22, "pyke": 0.22, "zoe": 0.19, "morgana": 0.13, "blitzcrank": 0.12, "rakan": -0.26, "rell": -0.30, "zyra": -0.32, "shen": -0.50, "seraphine": -0.57, "lulu": -0.75, "senna": -0.78, "sylas": -0.83, "lux": -0.85, "karma": -1.08, "galio": -1.10, "soraka": -1.16, "tahmkench": -1.24, "nami": -1.38, "renata": -1.46, "sona": -1.54, "leblanc": -1.61, "zilean": -1.63, "taric": -1.79, "milio": -1.87, "yuumi": -2.02, "alistar": -2.03, "janna": -3.79]
        case "nidalee": return ["kindred": 3.40, "viego": 3.26, "jayce": 2.96, "zed": 2.95, "qiyana": 2.70, "karthus": 2.35, "taliyah": 2.34, "fizz": 2.07, "talon": 1.94, "ambessa": 1.58, "jarvaniv": 1.37, "wukong": 1.26, "malphite": 1.04, "nocturne": 1.03, "warwick": 1.01, "lillia": 0.87, "maokai": 0.79, "udyr": 0.76, "locke": 0.72, "briar": 0.54, "xinzhao": 0.53, "volibear": 0.52, "teemo": 0.52, "graves": 0.31, "chogath": 0.30, "darius": 0.25, "aatrox": 0.19, "shaco": 0.13, "gwen": 0.08, "leesin": 0.03, "ekko": -0.09, "hecarim": -0.27, "reksai": -0.29, "naafiri": -0.37, "trundle": -0.42, "gragas": -0.46, "evelynn": -0.49, "shyvana": -0.53, "pantheon": -0.53, "rengar": -0.67, "diana": -0.67, "masteryi": -0.71, "sion": -0.72, "belveth": -0.73, "khazix": -0.78, "zac": -0.82, "jax": -0.88, "quinn": -0.98, "sylas": -0.99, "skarner": -1.07, "ivern": -1.11, "nunu": -1.27, "elise": -1.42, "zaahen": -1.64, "fiddlesticks": -1.70, "drmundo": -1.73, "kayn": -1.80, "vi": -1.84, "amumu": -2.12, "rammus": -2.89, "sejuani": -3.70, "zyra": -4.20]
        case "nilah": return ["samira": 3.40, "ezreal": 3.09, "twitch": 3.06, "kaisa": 2.68, "aphelios": 2.22, "missfortune": 1.72, "yasuo": 1.30, "kalista": 1.28, "caitlyn": 1.16, "mel": 0.91, "katarina": 0.90, "jhin": 0.54, "ashe": 0.38, "veigar": 0.22, "draven": 0.08, "swain": 0.08, "ziggs": 0.07, "hwei": 0.06, "syndra": 0.01, "velkoz": -0.02, "kogmaw": -0.04, "aurelionsol": -0.20, "sivir": -0.26, "karthus": -0.41, "zeri": -0.43, "varus": -0.79, "viktor": -1.14, "tristana": -1.25, "vayne": -1.32, "yunara": -1.35, "jinx": -1.82, "lucian": -1.90, "smolder": -2.13, "corki": -2.38, "xayah": -3.33]
        case "nocturne": return ["qiyana": 3.36, "jayce": 2.44, "rengar": 2.24, "ambessa": 2.03, "teemo": 1.98, "zed": 1.92, "evelynn": 1.60, "naafiri": 1.42, "elise": 0.94, "shaco": 0.88, "ivern": 0.64, "diana": 0.62, "volibear": 0.55, "fiddlesticks": 0.53, "amumu": 0.51, "zac": 0.48, "skarner": 0.46, "udyr": 0.45, "vi": 0.33, "darius": 0.33, "zaahen": 0.23, "graves": 0.18, "kayn": 0.12, "gragas": 0.08, "karthus": 0.06, "fizz": -0.02, "lillia": -0.05, "talon": -0.07, "leesin": -0.08, "kindred": -0.13, "viego": -0.16, "quinn": -0.20, "locke": -0.21, "malphite": -0.27, "pantheon": -0.31, "nunu": -0.35, "briar": -0.36, "khazix": -0.49, "ekko": -0.64, "gwen": -0.70, "xinzhao": -0.89, "reksai": -1.00, "jarvaniv": -1.01, "jax": -1.01, "nidalee": -1.03, "trundle": -1.14, "sejuani": -1.21, "zyra": -1.23, "rammus": -1.40, "drmundo": -1.56, "warwick": -1.63, "sylas": -1.70, "chogath": -1.89, "aatrox": -1.90, "taliyah": -1.98, "hecarim": -2.29, "maokai": -2.45, "masteryi": -2.50, "shyvana": -3.02, "sion": -3.22, "belveth": -3.66, "wukong": -4.09]
        case "nunu": return ["evelynn": 2.86, "naafiri": 2.56, "ambessa": 2.15, "jayce": 2.11, "graves": 2.00, "shaco": 1.88, "gwen": 1.71, "hecarim": 1.57, "karthus": 1.29, "nidalee": 1.27, "trundle": 1.27, "sion": 1.20, "talon": 1.09, "wukong": 1.06, "volibear": 1.04, "reksai": 1.03, "qiyana": 1.01, "zac": 0.95, "leesin": 0.86, "rammus": 0.78, "teemo": 0.78, "jax": 0.75, "malphite": 0.67, "vi": 0.58, "lillia": 0.56, "fiddlesticks": 0.46, "ivern": 0.45, "zyra": 0.41, "drmundo": 0.39, "locke": 0.36, "nocturne": 0.35, "sejuani": 0.32, "ekko": 0.24, "amumu": 0.23, "rengar": 0.20, "khazix": 0.17, "shyvana": 0.16, "aatrox": 0.03, "zed": -0.08, "fizz": -0.16, "xinzhao": -0.18, "gragas": -0.26, "udyr": -0.26, "elise": -0.34, "sylas": -0.36, "briar": -0.46, "viego": -0.52, "kayn": -0.59, "quinn": -0.62, "skarner": -0.64, "kindred": -0.68, "warwick": -0.81, "darius": -0.83, "jarvaniv": -0.91, "maokai": -0.98, "belveth": -1.12, "pantheon": -1.19, "taliyah": -1.24, "masteryi": -1.35, "zaahen": -1.44, "diana": -2.73, "chogath": -2.99]
        case "olaf": return ["teemo": 3.58, "malzahar": 2.74, "kennen": 2.61, "sylas": 2.51, "shen": 2.39, "yasuo": 2.20, "ornn": 2.18, "poppy": 2.02, "jayce": 1.90, "riven": 1.69, "urgot": 1.62, "gnar": 1.53, "malphite": 1.44, "mordekaiser": 1.41, "warwick": 1.18, "yone": 1.11, "gragas": 0.95, "drmundo": 0.88, "chogath": 0.80, "maokai": 0.74, "ryze": 0.61, "quinn": 0.49, "yorick": 0.48, "ambessa": 0.32, "heimerdinger": 0.23, "anivia": 0.23, "nasus": 0.12, "vayne": -0.10, "garen": -0.21, "rumble": -0.22, "singed": -0.24, "aurora": -0.27, "sion": -0.61, "lissandra": -0.64, "ksante": -0.65, "pantheon": -0.69, "gwen": -0.71, "irelia": -0.72, "zaahen": -0.79, "illaoi": -0.89, "gangplank": -0.93, "wukong": -0.93, "swain": -0.93, "renekton": -0.96, "fiora": -1.10, "tahmkench": -1.11, "jax": -1.13, "trundle": -1.19, "aatrox": -1.20, "darius": -1.47, "kled": -1.75, "volibear": -1.77, "sett": -1.77, "akali": -2.02, "tryndamere": -2.03, "vladimir": -2.35, "kayle": -2.39, "camille": -2.65]
        case "orianna": return ["ezreal": 3.23, "smolder": 2.59, "ryze": 1.67, "malphite": 1.13, "lissandra": 1.06, "mel": 1.04, "galio": 0.97, "cassiopeia": 0.94, "tristana": 0.72, "swain": 0.61, "talon": 0.46, "viktor": 0.36, "kassadin": 0.35, "pantheon": 0.32, "sion": 0.22, "ziggs": 0.08, "malzahar": 0.06, "vladimir": 0.06, "zed": -0.02, "aurora": -0.20, "yasuo": -0.29, "vex": -0.32, "sylas": -0.34, "irelia": -0.36, "twistedfate": -0.37, "yone": -0.59, "azir": -0.60, "anivia": -0.69, "ahri": -0.71, "annie": -0.84, "akali": -0.87, "qiyana": -0.94, "diana": -1.00, "katarina": -1.06, "brand": -1.11, "kayle": -1.17, "hwei": -1.22, "naafiri": -1.43, "riven": -1.48, "lux": -1.60, "fizz": -1.63, "zoe": -1.75, "akshan": -1.82, "taliyah": -1.90, "velkoz": -1.92, "aurelionsol": -1.95, "veigar": -2.17, "locke": -2.19, "syndra": -2.32, "leblanc": -2.82, "ekko": -3.21, "xerath": -4.27]
        case "ornn": return ["chogath": 5.90, "malphite": 3.20, "vayne": 2.59, "volibear": 2.49, "jayce": 2.46, "teemo": 2.38, "quinn": 1.91, "vladimir": 1.66, "heimerdinger": 1.65, "gragas": 1.62, "tahmkench": 1.34, "renekton": 1.29, "gnar": 1.27, "ryze": 1.27, "nasus": 1.24, "jax": 1.21, "malzahar": 1.15, "kennen": 1.12, "trundle": 1.09, "sylas": 1.01, "wukong": 0.99, "rumble": 0.94, "aurora": 0.88, "gangplank": 0.82, "urgot": 0.79, "maokai": 0.64, "pantheon": 0.63, "yorick": 0.63, "illaoi": 0.51, "akali": 0.49, "swain": 0.34, "drmundo": 0.29, "warwick": 0.16, "garen": 0.14, "darius": 0.14, "lissandra": 0.07, "sion": -0.03, "ksante": -0.09, "gwen": -0.12, "kled": -0.12, "yasuo": -0.13, "mordekaiser": -0.15, "camille": -0.16, "sett": -0.31, "ambessa": -0.31, "anivia": -0.83, "zaahen": -0.91, "aatrox": -0.94, "irelia": -0.98, "tryndamere": -0.99, "riven": -1.09, "shen": -1.27, "fiora": -1.46, "yone": -1.54, "poppy": -1.70, "kayle": -1.94, "olaf": -2.18, "singed": -2.93]
        case "pantheon": return ["akali": 3.03, "yasuo": 2.71, "kassadin": 2.64, "sylas": 2.61, "mel": 2.30, "ambessa": 1.99, "jax": 1.79, "yone": 1.70, "darius": 1.67, "vayne": 1.67, "trundle": 1.65, "sett": 1.56, "tryndamere": 1.47, "renekton": 1.45, "akshan": 1.30, "warwick": 1.29, "nunu": 1.19, "teemo": 1.14, "vladimir": 1.08, "syndra": 1.04, "riven": 1.03, "vex": 0.98, "camille": 0.98, "ksante": 0.97, "rumble": 0.89, "talon": 0.75, "olaf": 0.69, "briar": 0.67, "cassiopeia": 0.66, "veigar": 0.64, "urgot": 0.58, "galio": 0.57, "swain": 0.57, "shaco": 0.55, "leesin": 0.54, "jayce": 0.54, "nidalee": 0.53, "kled": 0.49, "fizz": 0.49, "mordekaiser": 0.48, "twistedfate": 0.48, "udyr": 0.44, "illaoi": 0.43, "karthus": 0.36, "kayle": 0.32, "nocturne": 0.31, "aurora": 0.31, "ashe": 0.31, "anivia": 0.13, "volibear": 0.12, "bard": 0.03, "yuumi": -0.06, "rammus": -0.11, "reksai": -0.11, "shen": -0.20, "aurelionsol": -0.20, "quinn": -0.20, "gnar": -0.22, "singed": -0.22, "nasus": -0.28, "aatrox": -0.31, "vi": -0.32, "orianna": -0.32, "naafiri": -0.33, "kayn": -0.34, "kennen": -0.36, "irelia": -0.38, "qiyana": -0.39, "heimerdinger": -0.39, "azir": -0.42, "evelynn": -0.46, "garen": -0.49, "ivern": -0.50, "xerath": -0.50, "ekko": -0.55, "gwen": -0.58, "ornn": -0.63, "hecarim": -0.69, "gragas": -0.70, "pyke": -0.72, "annie": -0.76, "leblanc": -0.79, "zed": -0.79, "masteryi": -0.84, "skarner": -0.91, "katarina": -0.92, "sion": -0.94, "amumu": -0.98, "neeko": -0.99, "lux": -0.99, "leona": -1.05, "chogath": -1.09, "sejuani": -1.11, "diana": -1.12, "ryze": -1.14, "rell": -1.17, "jarvaniv": -1.30, "zaahen": -1.38, "fiddlesticks": -1.38, "karma": -1.42, "belveth": -1.44, "fiora": -1.48, "velkoz": -1.54, "shyvana": -1.56, "viktor": -1.63, "xinzhao": -1.65, "lulu": -1.71, "yorick": -1.72, "braum": -1.74, "taliyah": -1.76, "tahmkench": -1.80, "malzahar": -1.81, "zoe": -1.84, "lissandra": -1.92, "rengar": -1.94, "taric": -1.95, "zac": -1.96, "lillia": -2.00, "seraphine": -2.05, "brand": -2.06, "zyra": -2.07, "gangplank": -2.11, "zilean": -2.11, "soraka": -2.24, "khazix": -2.24, "sona": -2.25, "nautilus": -2.31, "viego": -2.34, "thresh": -2.54, "locke": -2.63, "graves": -2.64, "elise": -2.65, "morgana": -2.67, "blitzcrank": -2.77, "malphite": -2.81, "wukong": -2.82, "senna": -2.99, "milio": -3.20, "hwei": -3.23, "nami": -3.29, "renata": -3.51, "drmundo": -3.58, "janna": -3.69, "kindred": -3.73, "rakan": -3.84, "alistar": -4.02, "ahri": -4.05, "maokai": -4.19, "poppy": -4.42]
        case "poppy": return ["pantheon": 4.42, "irelia": 4.01, "yuumi": 3.16, "leblanc": 3.10, "sylas": 2.60, "fiora": 2.49, "tryndamere": 2.41, "rakan": 2.29, "alistar": 2.22, "maokai": 1.98, "pyke": 1.87, "ambessa": 1.82, "ksante": 1.76, "akali": 1.73, "ornn": 1.70, "tahmkench": 1.67, "gnar": 1.61, "gragas": 1.58, "jayce": 1.38, "shen": 1.30, "zaahen": 1.24, "gwen": 1.21, "malphite": 1.15, "sion": 1.14, "renata": 1.09, "xerath": 1.01, "sett": 0.88, "jax": 0.84, "swain": 0.77, "renekton": 0.67, "thresh": 0.67, "singed": 0.63, "amumu": 0.60, "elise": 0.57, "vayne": 0.51, "aatrox": 0.50, "quinn": 0.49, "rumble": 0.47, "aurora": 0.45, "brand": 0.41, "yorick": 0.34, "shaco": 0.33, "braum": 0.32, "teemo": 0.27, "milio": 0.25, "yasuo": 0.19, "hwei": 0.17, "riven": 0.12, "ryze": 0.07, "bard": 0.07, "blitzcrank": 0.02, "morgana": 0.00, "ashe": -0.04, "zoe": -0.10, "lux": -0.12, "heimerdinger": -0.21, "chogath": -0.25, "kled": -0.25, "camille": -0.30, "taric": -0.33, "rell": -0.34, "nami": -0.41, "seraphine": -0.41, "vladimir": -0.53, "urgot": -0.54, "mordekaiser": -0.64, "yone": -0.84, "trundle": -0.92, "drmundo": -0.93, "nasus": -1.10, "volibear": -1.10, "warwick": -1.10, "leona": -1.16, "gangplank": -1.18, "janna": -1.21, "zyra": -1.26, "lulu": -1.31, "garen": -1.32, "velkoz": -1.43, "zilean": -1.43, "nautilus": -1.54, "galio": -1.60, "karma": -1.84, "illaoi": -2.00, "neeko": -2.02, "olaf": -2.02, "senna": -2.10, "kayle": -2.55, "kennen": -2.61, "sona": -2.97, "darius": -3.26, "soraka": -3.29]
        case "pyke": return ["hwei": 3.05, "ashe": 3.04, "zoe": 2.71, "shen": 2.38, "tahmkench": 2.19, "swain": 2.03, "lux": 1.91, "shaco": 1.89, "galio": 1.59, "karma": 1.40, "camille": 1.34, "seraphine": 1.31, "velkoz": 1.27, "yuumi": 1.02, "lulu": 0.91, "senna": 0.80, "taric": 0.75, "pantheon": 0.72, "zilean": 0.64, "xerath": 0.58, "janna": 0.53, "bard": 0.41, "morgana": 0.13, "zyra": 0.05, "leblanc": 0.05, "braum": 0.04, "brand": -0.03, "sylas": -0.04, "neeko": -0.22, "amumu": -0.22, "sona": -0.67, "blitzcrank": -0.77, "milio": -0.79, "leona": -0.88, "alistar": -0.91, "nami": -1.06, "elise": -1.22, "nautilus": -1.27, "rakan": -1.27, "thresh": -1.78, "poppy": -1.87, "rell": -1.88, "soraka": -2.00, "renata": -2.37, "maokai": -2.50]
        case "qiyana": return ["syndra": 3.13, "locke": 2.89, "ezreal": 2.81, "zed": 2.57, "kassadin": 1.83, "ambessa": 1.74, "leblanc": 1.61, "jayce": 1.09, "aurora": 1.08, "vladimir": 1.02, "orianna": 0.94, "volibear": 0.81, "ryze": 0.73, "cassiopeia": 0.61, "hwei": 0.54, "akali": 0.53, "kayle": 0.45, "pantheon": 0.39, "vi": 0.38, "ziggs": 0.33, "galio": 0.31, "jax": 0.29, "veigar": 0.25, "fizz": 0.22, "tristana": 0.11, "swain": 0.08, "smolder": 0.08, "ivern": 0.04, "mel": 0.01, "ahri": -0.01, "velkoz": -0.03, "anivia": -0.05, "amumu": -0.06, "rammus": -0.21, "malzahar": -0.27, "xerath": -0.28, "annie": -0.29, "azir": -0.35, "aurelionsol": -0.43, "yasuo": -0.44, "akshan": -0.45, "gwen": -0.51, "khazix": -0.56, "teemo": -0.66, "zoe": -0.69, "lissandra": -0.70, "ekko": -0.70, "quinn": -0.72, "kindred": -0.79, "brand": -0.82, "irelia": -0.83, "riven": -0.83, "katarina": -0.85, "lillia": -0.91, "viktor": -0.93, "udyr": -0.97, "nunu": -1.01, "vex": -1.04, "masteryi": -1.11, "viego": -1.11, "gragas": -1.31, "twistedfate": -1.36, "shaco": -1.44, "aatrox": -1.45, "darius": -1.58, "graves": -1.60, "trundle": -1.65, "talon": -1.69, "xinzhao": -1.74, "shyvana": -2.10, "zyra": -2.12, "belveth": -2.14, "yone": -2.21, "wukong": -2.28, "lux": -2.29, "kayn": -2.46, "fiddlesticks": -2.49, "reksai": -2.50, "elise": -2.50, "naafiri": -2.52, "zac": -2.54, "diana": -2.67, "nidalee": -2.70, "warwick": -2.70, "jarvaniv": -2.72, "leesin": -2.74, "zaahen": -2.80, "hecarim": -2.91, "karthus": -2.92, "maokai": -2.96, "briar": -2.97, "sylas": -2.97, "taliyah": -3.16, "malphite": -3.35, "nocturne": -3.36, "skarner": -3.44, "evelynn": -3.49, "sejuani": -3.77, "chogath": -4.40, "sion": -4.45, "drmundo": -4.45, "rengar": -4.97]
        case "quinn": return ["tryndamere": 3.32, "garen": 2.70, "ambessa": 2.59, "jayce": 2.20, "renekton": 2.18, "evelynn": 2.02, "urgot": 2.01, "illaoi": 1.94, "volibear": 1.75, "gragas": 1.68, "chogath": 1.67, "mordekaiser": 1.41, "warwick": 1.27, "vayne": 1.17, "shyvana": 1.17, "rengar": 1.10, "trundle": 1.05, "riven": 1.03, "nidalee": 0.98, "udyr": 0.98, "fiora": 0.94, "heimerdinger": 0.75, "qiyana": 0.72, "sion": 0.68, "nasus": 0.66, "darius": 0.63, "jax": 0.63, "nunu": 0.62, "karthus": 0.62, "taliyah": 0.61, "rumble": 0.58, "belveth": 0.57, "reksai": 0.53, "gwen": 0.52, "aatrox": 0.52, "briar": 0.44, "anivia": 0.44, "sylas": 0.39, "gnar": 0.36, "shen": 0.33, "nocturne": 0.20, "camille": 0.20, "pantheon": 0.20, "yasuo": 0.19, "swain": 0.17, "sett": 0.11, "ekko": 0.11, "yone": 0.09, "vladimir": 0.07, "aurora": -0.00, "gangplank": -0.01, "akali": -0.02, "ryze": -0.04, "fiddlesticks": -0.05, "malzahar": -0.10, "wukong": -0.16, "lillia": -0.17, "yorick": -0.24, "leesin": -0.27, "tahmkench": -0.33, "ksante": -0.38, "singed": -0.41, "drmundo": -0.44, "hecarim": -0.47, "xinzhao": -0.48, "olaf": -0.49, "poppy": -0.49, "zaahen": -0.72, "amumu": -0.73, "naafiri": -0.76, "skarner": -0.79, "ivern": -0.79, "teemo": -0.83, "kled": -0.95, "vi": -0.98, "talon": -1.33, "kayn": -1.39, "zyra": -1.44, "zac": -1.48, "malphite": -1.54, "zed": -1.78, "khazix": -1.80, "irelia": -1.89, "ornn": -1.91, "kayle": -1.91, "shaco": -1.96, "jarvaniv": -1.96, "kennen": -2.15, "viego": -2.26, "graves": -2.32, "sejuani": -2.37, "rammus": -2.38, "elise": -2.48, "kindred": -2.48, "masteryi": -2.95, "diana": -3.52]
        case "rakan": return ["camille": 4.16, "pantheon": 3.84, "yuumi": 3.14, "nautilus": 3.10, "blitzcrank": 2.92, "tahmkench": 2.87, "elise": 2.49, "braum": 2.40, "karma": 2.26, "zoe": 1.96, "ashe": 1.77, "galio": 1.71, "shen": 1.43, "thresh": 1.42, "pyke": 1.27, "milio": 1.13, "leona": 0.91, "amumu": 0.86, "taric": 0.69, "rell": 0.66, "swain": 0.55, "zyra": 0.47, "neeko": 0.26, "xerath": 0.26, "bard": -0.13, "alistar": -0.15, "lulu": -0.17, "sylas": -0.30, "nami": -0.46, "brand": -0.55, "soraka": -0.63, "leblanc": -0.69, "renata": -0.74, "janna": -0.86, "shaco": -0.86, "zilean": -0.97, "sona": -1.04, "morgana": -1.38, "lux": -1.42, "hwei": -1.59, "seraphine": -1.89, "maokai": -1.96, "poppy": -2.29, "velkoz": -2.63, "senna": -2.66]
        case "rammus": return ["jayce": 3.38, "nidalee": 2.89, "quinn": 2.38, "zed": 2.18, "kayn": 2.13, "elise": 1.97, "belveth": 1.65, "briar": 1.56, "sejuani": 1.54, "masteryi": 1.53, "zyra": 1.53, "nocturne": 1.40, "evelynn": 1.39, "karthus": 1.33, "leesin": 1.29, "shaco": 1.27, "viego": 1.23, "talon": 1.19, "rengar": 1.14, "naafiri": 1.09, "locke": 0.99, "taliyah": 0.93, "khazix": 0.92, "graves": 0.74, "kindred": 0.70, "jax": 0.58, "udyr": 0.55, "fizz": 0.54, "malphite": 0.45, "volibear": 0.41, "darius": 0.38, "gwen": 0.31, "teemo": 0.28, "drmundo": 0.27, "qiyana": 0.21, "ambessa": 0.17, "sion": 0.16, "gragas": 0.15, "pantheon": 0.11, "jarvaniv": 0.08, "trundle": 0.07, "zaahen": -0.03, "vi": -0.07, "ekko": -0.15, "sylas": -0.36, "warwick": -0.44, "maokai": -0.45, "skarner": -0.48, "nunu": -0.78, "amumu": -0.88, "reksai": -0.88, "xinzhao": -1.01, "shyvana": -1.03, "ivern": -1.03, "chogath": -1.16, "aatrox": -1.21, "zac": -1.22, "fiddlesticks": -1.26, "diana": -1.67, "hecarim": -2.20, "lillia": -2.50, "wukong": -2.60]
        case "reksai": return ["evelynn": 3.89, "jayce": 3.56, "masteryi": 2.52, "qiyana": 2.50, "naafiri": 2.23, "zac": 2.05, "fiddlesticks": 2.03, "belveth": 1.84, "hecarim": 1.80, "kayn": 1.67, "locke": 1.64, "talon": 1.46, "zaahen": 1.34, "briar": 1.29, "sejuani": 1.07, "viego": 1.04, "zed": 1.04, "drmundo": 1.04, "nocturne": 1.00, "karthus": 0.92, "rammus": 0.88, "malphite": 0.84, "rengar": 0.81, "ekko": 0.81, "shyvana": 0.68, "zyra": 0.64, "fizz": 0.60, "jax": 0.58, "leesin": 0.56, "trundle": 0.53, "vi": 0.40, "shaco": 0.37, "gragas": 0.34, "nidalee": 0.29, "elise": 0.17, "lillia": 0.15, "ambessa": 0.14, "pantheon": 0.11, "gwen": 0.06, "xinzhao": 0.02, "darius": -0.05, "warwick": -0.07, "maokai": -0.13, "ivern": -0.21, "diana": -0.25, "volibear": -0.25, "teemo": -0.27, "wukong": -0.28, "jarvaniv": -0.39, "amumu": -0.40, "quinn": -0.53, "aatrox": -0.72, "sylas": -0.97, "khazix": -0.98, "nunu": -1.03, "chogath": -1.04, "sion": -1.12, "kindred": -1.42, "skarner": -1.62, "udyr": -1.71, "graves": -1.86, "taliyah": -1.99]
        case "rell": return ["nautilus": 4.36, "yuumi": 2.33, "leblanc": 1.98, "shaco": 1.94, "ashe": 1.90, "pyke": 1.88, "sylas": 1.86, "braum": 1.68, "tahmkench": 1.67, "elise": 1.52, "zoe": 1.43, "blitzcrank": 1.39, "karma": 1.37, "camille": 1.33, "pantheon": 1.17, "morgana": 1.13, "xerath": 0.99, "milio": 0.95, "maokai": 0.87, "hwei": 0.86, "soraka": 0.79, "shen": 0.78, "bard": 0.73, "taric": 0.67, "leona": 0.62, "lulu": 0.41, "poppy": 0.34, "neeko": 0.30, "brand": 0.23, "seraphine": 0.17, "nami": 0.10, "galio": 0.10, "thresh": -0.02, "lux": -0.31, "sona": -0.39, "senna": -0.60, "rakan": -0.66, "velkoz": -0.77, "zyra": -0.78, "alistar": -0.99, "amumu": -1.26, "zilean": -1.36, "janna": -1.38, "renata": -1.61, "swain": -2.16]
        case "renata": return ["pantheon": 3.51, "nautilus": 3.30, "pyke": 2.37, "camille": 2.27, "thresh": 2.24, "rell": 1.61, "shaco": 1.56, "maokai": 1.55, "neeko": 1.46, "ashe": 1.42, "sylas": 1.19, "shen": 1.01, "morgana": 0.90, "amumu": 0.80, "rakan": 0.74, "swain": 0.65, "zoe": 0.59, "blitzcrank": 0.41, "leona": 0.40, "lux": 0.31, "milio": 0.29, "leblanc": 0.22, "elise": 0.17, "bard": 0.14, "brand": 0.06, "hwei": -0.05, "nami": -0.11, "tahmkench": -0.19, "alistar": -0.27, "karma": -0.43, "galio": -0.44, "soraka": -0.45, "yuumi": -0.48, "xerath": -0.67, "braum": -0.84, "poppy": -1.09, "sona": -1.37, "janna": -1.68, "taric": -1.90, "lulu": -1.95, "seraphine": -2.09, "zyra": -2.36, "senna": -2.43, "zilean": -2.60, "velkoz": -3.04]
        case "renekton": return ["yasuo": 4.51, "riven": 3.76, "yone": 2.04, "irelia": 1.90, "ambessa": 1.87, "trundle": 1.55, "yorick": 1.49, "singed": 1.45, "ksante": 1.10, "olaf": 0.96, "jayce": 0.93, "sett": 0.89, "tahmkench": 0.71, "fiora": 0.70, "akali": 0.67, "camille": 0.59, "kennen": 0.55, "malphite": 0.49, "volibear": 0.34, "sylas": 0.26, "malzahar": 0.18, "lissandra": 0.17, "maokai": 0.16, "tryndamere": 0.13, "gragas": -0.09, "vladimir": -0.21, "ryze": -0.21, "darius": -0.22, "aatrox": -0.28, "sion": -0.39, "jax": -0.63, "poppy": -0.67, "zaahen": -0.69, "garen": -0.82, "wukong": -0.88, "kled": -0.90, "shen": -0.91, "gwen": -0.92, "warwick": -0.96, "vayne": -1.23, "ornn": -1.29, "nasus": -1.35, "drmundo": -1.41, "pantheon": -1.45, "chogath": -1.62, "urgot": -1.65, "heimerdinger": -1.90, "rumble": -2.10, "quinn": -2.18, "illaoi": -2.46, "aurora": -2.67, "swain": -2.74, "gnar": -2.76, "mordekaiser": -2.82, "kayle": -3.19, "gangplank": -3.31, "anivia": -3.51, "teemo": -4.49]
        case "rengar": return ["qiyana": 4.97, "talon": 4.09, "khazix": 3.76, "lillia": 3.41, "zed": 3.31, "jayce": 3.23, "evelynn": 2.41, "shaco": 2.06, "pantheon": 1.94, "locke": 1.72, "teemo": 1.61, "ivern": 0.98, "taliyah": 0.94, "ambessa": 0.69, "nidalee": 0.67, "zyra": 0.55, "volibear": 0.49, "karthus": 0.48, "amumu": 0.14, "viego": 0.07, "nunu": -0.20, "trundle": -0.21, "ekko": -0.24, "kayn": -0.32, "sylas": -0.46, "maokai": -0.47, "elise": -0.49, "drmundo": -0.63, "leesin": -0.64, "graves": -0.67, "fizz": -0.73, "fiddlesticks": -0.80, "reksai": -0.81, "sejuani": -0.84, "jarvaniv": -0.92, "malphite": -0.92, "quinn": -1.10, "rammus": -1.14, "shyvana": -1.24, "udyr": -1.25, "gragas": -1.28, "zac": -1.46, "aatrox": -1.57, "belveth": -1.60, "vi": -1.71, "kindred": -1.87, "sion": -1.92, "briar": -1.97, "jax": -2.03, "naafiri": -2.14, "gwen": -2.14, "zaahen": -2.18, "chogath": -2.23, "nocturne": -2.24, "skarner": -2.43, "hecarim": -2.57, "diana": -2.66, "masteryi": -2.73, "darius": -2.75, "xinzhao": -3.86, "warwick": -4.25, "wukong": -4.47]
        case "riven": return ["sylas": 3.49, "zed": 3.37, "yasuo": 3.24, "kassadin": 3.20, "shen": 3.09, "sion": 2.95, "yone": 2.94, "ksante": 2.87, "gwen": 2.83, "syndra": 2.73, "fizz": 2.70, "katarina": 2.65, "lux": 2.31, "twistedfate": 2.17, "locke": 2.13, "sett": 2.01, "ekko": 1.87, "ambessa": 1.86, "irelia": 1.62, "orianna": 1.48, "vladimir": 1.30, "tahmkench": 1.28, "akshan": 1.24, "galio": 1.18, "ornn": 1.09, "malzahar": 1.01, "qiyana": 0.83, "gangplank": 0.80, "hwei": 0.79, "nasus": 0.78, "gragas": 0.77, "darius": 0.77, "akali": 0.73, "viktor": 0.66, "xerath": 0.66, "aurora": 0.65, "anivia": 0.59, "veigar": 0.50, "tryndamere": 0.47, "fiora": 0.45, "mel": 0.45, "swain": 0.37, "wukong": 0.35, "warwick": 0.28, "diana": 0.27, "aatrox": 0.27, "teemo": 0.20, "yorick": 0.19, "aurelionsol": 0.12, "talon": 0.06, "zoe": 0.00, "rumble": -0.02, "poppy": -0.12, "maokai": -0.18, "gnar": -0.25, "camille": -0.38, "mordekaiser": -0.38, "heimerdinger": -0.38, "velkoz": -0.38, "singed": -0.41, "jax": -0.45, "ryze": -0.48, "cassiopeia": -0.56, "taliyah": -0.60, "kled": -0.70, "volibear": -0.82, "annie": -1.00, "pantheon": -1.03, "quinn": -1.03, "azir": -1.07, "vayne": -1.19, "illaoi": -1.23, "trundle": -1.29, "drmundo": -1.51, "leblanc": -1.54, "olaf": -1.69, "kayle": -1.86, "kennen": -2.02, "jayce": -2.12, "malphite": -2.16, "urgot": -2.17, "lissandra": -2.19, "zaahen": -2.53, "ahri": -2.64, "garen": -2.78, "vex": -3.15, "chogath": -3.33, "renekton": -3.76]
        case "rumble": return ["jax": 2.38, "malphite": 2.14, "renekton": 2.10, "drmundo": 1.27, "nasus": 1.12, "gwen": 1.04, "trundle": 0.99, "fiora": 0.77, "kled": 0.65, "gnar": 0.64, "ksante": 0.64, "camille": 0.64, "vayne": 0.47, "warwick": 0.45, "jayce": 0.34, "olaf": 0.22, "sylas": 0.17, "sion": 0.12, "malzahar": 0.04, "riven": 0.02, "tahmkench": -0.04, "gangplank": -0.14, "maokai": -0.22, "lissandra": -0.25, "volibear": -0.28, "garen": -0.33, "anivia": -0.41, "swain": -0.43, "sett": -0.47, "urgot": -0.47, "poppy": -0.47, "yorick": -0.54, "quinn": -0.58, "yasuo": -0.64, "tryndamere": -0.71, "heimerdinger": -0.72, "teemo": -0.81, "irelia": -0.82, "pantheon": -0.89, "darius": -0.90, "shen": -0.91, "vladimir": -0.93, "ornn": -0.94, "wukong": -1.03, "zaahen": -1.20, "kayle": -1.32, "kennen": -1.35, "aatrox": -1.41, "mordekaiser": -1.71, "chogath": -1.72, "illaoi": -1.80, "aurora": -1.81, "ryze": -2.11, "singed": -2.15, "akali": -2.22, "gragas": -2.51, "ambessa": -2.54, "yone": -3.82]
        case "ryze": return ["ezreal": 3.51, "jax": 3.09, "malphite": 2.91, "fiora": 2.49, "sett": 2.29, "ambessa": 2.26, "kennen": 2.25, "talon": 2.24, "rumble": 2.11, "volibear": 2.08, "swain": 2.03, "sylas": 1.96, "kayle": 1.92, "darius": 1.73, "singed": 1.37, "leblanc": 1.33, "teemo": 1.29, "mel": 1.22, "pantheon": 1.14, "akali": 0.87, "illaoi": 0.87, "ksante": 0.86, "gangplank": 0.78, "vex": 0.76, "fizz": 0.70, "garen": 0.65, "gnar": 0.62, "sion": 0.58, "vayne": 0.49, "riven": 0.48, "gragas": 0.43, "gwen": 0.43, "kled": 0.36, "camille": 0.35, "smolder": 0.31, "lux": 0.30, "renekton": 0.21, "heimerdinger": 0.13, "trundle": 0.13, "ekko": 0.09, "drmundo": 0.07, "urgot": 0.06, "quinn": 0.04, "ziggs": 0.01, "zoe": -0.01, "jayce": -0.03, "zaahen": -0.05, "tryndamere": -0.05, "yorick": -0.06, "poppy": -0.07, "nasus": -0.13, "warwick": -0.18, "mordekaiser": -0.19, "shen": -0.19, "locke": -0.27, "chogath": -0.28, "katarina": -0.32, "tristana": -0.35, "brand": -0.41, "twistedfate": -0.44, "aurora": -0.50, "naafiri": -0.56, "olaf": -0.61, "annie": -0.67, "qiyana": -0.73, "anivia": -0.84, "aurelionsol": -0.87, "tahmkench": -0.97, "lissandra": -1.14, "taliyah": -1.16, "akshan": -1.17, "yasuo": -1.18, "aatrox": -1.26, "ornn": -1.27, "ahri": -1.30, "diana": -1.55, "orianna": -1.67, "azir": -1.70, "cassiopeia": -1.72, "viktor": -1.84, "zed": -1.86, "hwei": -1.86, "xerath": -1.94, "veigar": -1.96, "vladimir": -1.97, "kassadin": -2.03, "syndra": -2.08, "irelia": -2.14, "velkoz": -2.17, "yone": -2.81, "galio": -3.10, "malzahar": -3.17]
        case "samira": return ["ezreal": 3.78, "kaisa": 1.91, "aphelios": 1.89, "varus": 1.73, "lucian": 1.67, "twitch": 1.66, "draven": 1.03, "yasuo": 1.01, "jhin": 0.92, "aurelionsol": 0.51, "ashe": 0.46, "katarina": 0.42, "caitlyn": 0.38, "mel": 0.29, "sivir": 0.16, "vayne": -0.03, "smolder": -0.24, "kalista": -0.36, "yunara": -0.45, "ziggs": -0.85, "kogmaw": -0.92, "hwei": -1.01, "missfortune": -1.08, "zeri": -1.10, "swain": -1.25, "xerath": -1.37, "velkoz": -1.42, "viktor": -1.47, "tristana": -1.70, "corki": -1.82, "syndra": -2.16, "xayah": -2.41, "veigar": -2.93, "karthus": -2.95, "nilah": -3.40, "jinx": -3.54]
        case "sejuani": return ["zed": 4.16, "qiyana": 3.77, "nidalee": 3.70, "kindred": 3.37, "elise": 2.77, "malphite": 2.70, "viego": 2.48, "masteryi": 2.45, "karthus": 2.37, "quinn": 2.37, "jayce": 2.20, "khazix": 2.18, "graves": 1.68, "hecarim": 1.32, "nocturne": 1.21, "locke": 1.21, "warwick": 1.14, "pantheon": 1.11, "xinzhao": 1.06, "belveth": 1.05, "rengar": 0.84, "chogath": 0.65, "zaahen": 0.62, "taliyah": 0.61, "gragas": 0.57, "sylas": 0.38, "jarvaniv": 0.37, "shaco": 0.37, "udyr": 0.37, "diana": 0.27, "fizz": 0.27, "fiddlesticks": 0.24, "volibear": 0.13, "aatrox": 0.13, "teemo": 0.01, "leesin": -0.04, "naafiri": -0.09, "zyra": -0.09, "amumu": -0.29, "nunu": -0.32, "evelynn": -0.35, "vi": -0.43, "darius": -0.51, "shyvana": -0.57, "sion": -0.70, "kayn": -0.84, "ekko": -0.86, "talon": -0.89, "drmundo": -0.93, "reksai": -1.07, "briar": -1.09, "jax": -1.14, "ambessa": -1.26, "gwen": -1.42, "ivern": -1.50, "rammus": -1.54, "trundle": -1.66, "maokai": -2.00, "wukong": -2.55, "zac": -2.64, "skarner": -2.75, "lillia": -5.39]
        case "senna": return ["shen": 3.11, "pantheon": 2.99, "swain": 2.90, "rakan": 2.66, "renata": 2.43, "poppy": 2.10, "taric": 1.96, "lulu": 1.69, "alistar": 1.49, "braum": 1.28, "soraka": 1.19, "galio": 1.18, "camille": 1.18, "milio": 1.12, "morgana": 0.79, "neeko": 0.78, "ashe": 0.67, "rell": 0.60, "bard": 0.56, "brand": 0.47, "karma": 0.46, "leblanc": 0.27, "nami": 0.17, "zilean": 0.14, "sona": 0.13, "yuumi": 0.11, "tahmkench": 0.07, "seraphine": -0.12, "maokai": -0.17, "zyra": -0.27, "leona": -0.38, "janna": -0.48, "nautilus": -0.50, "xerath": -0.50, "thresh": -0.77, "pyke": -0.80, "velkoz": -0.86, "elise": -0.86, "amumu": -0.90, "sylas": -0.96, "zoe": -0.99, "shaco": -1.16, "blitzcrank": -1.77, "lux": -2.06, "hwei": -2.10]
        case "seraphine": return ["camille": 2.77, "swain": 2.42, "shen": 2.21, "renata": 2.09, "pantheon": 2.05, "rakan": 1.89, "shaco": 1.69, "ashe": 1.66, "morgana": 1.58, "thresh": 1.26, "tahmkench": 1.21, "alistar": 1.11, "nautilus": 1.07, "blitzcrank": 1.05, "lulu": 1.02, "brand": 0.87, "galio": 0.84, "maokai": 0.82, "neeko": 0.57, "braum": 0.45, "amumu": 0.43, "poppy": 0.41, "leblanc": 0.35, "hwei": 0.28, "senna": 0.12, "lux": -0.15, "rell": -0.17, "zyra": -0.23, "leona": -0.33, "nami": -0.45, "soraka": -0.48, "janna": -0.51, "zilean": -0.54, "bard": -0.71, "elise": -0.90, "xerath": -1.00, "sylas": -1.00, "karma": -1.16, "sona": -1.16, "pyke": -1.31, "taric": -1.50, "yuumi": -1.55, "velkoz": -1.70, "zoe": -2.08, "milio": -2.10]
        case "sett": return ["sylas": 4.12, "fiora": 2.78, "yasuo": 2.74, "irelia": 2.63, "shen": 2.62, "olaf": 1.77, "yone": 1.70, "tahmkench": 1.52, "maokai": 1.43, "darius": 1.38, "chogath": 1.38, "yorick": 1.33, "wukong": 1.17, "lissandra": 0.93, "sion": 0.92, "camille": 0.90, "trundle": 0.78, "gwen": 0.76, "rumble": 0.47, "akali": 0.40, "ornn": 0.31, "ksante": 0.30, "gangplank": 0.28, "vladimir": 0.20, "tryndamere": 0.13, "jayce": 0.12, "heimerdinger": 0.10, "jax": 0.02, "urgot": -0.07, "quinn": -0.11, "anivia": -0.11, "nasus": -0.21, "garen": -0.24, "drmundo": -0.27, "swain": -0.30, "volibear": -0.37, "malzahar": -0.40, "kled": -0.58, "warwick": -0.59, "teemo": -0.62, "gragas": -0.63, "aatrox": -0.65, "singed": -0.84, "mordekaiser": -0.88, "poppy": -0.88, "renekton": -0.89, "illaoi": -0.94, "ambessa": -1.01, "kennen": -1.12, "zaahen": -1.14, "aurora": -1.28, "pantheon": -1.56, "kayle": -1.91, "riven": -2.01, "malphite": -2.01, "gnar": -2.28, "ryze": -2.29, "vayne": -3.34]
        case "shaco": return ["masteryi": 4.39, "warwick": 2.92, "locke": 2.87, "teemo": 2.69, "jayce": 2.54, "malphite": 2.41, "zaahen": 2.34, "leesin": 2.08, "khazix": 2.07, "quinn": 1.96, "darius": 1.75, "ekko": 1.46, "qiyana": 1.44, "maokai": 1.27, "zac": 1.24, "zed": 1.22, "senna": 1.16, "drmundo": 1.16, "zilean": 1.13, "wukong": 1.12, "camille": 1.06, "leona": 0.87, "rakan": 0.86, "kindred": 0.78, "swain": 0.69, "chogath": 0.67, "amumu": 0.65, "fizz": 0.63, "evelynn": 0.60, "taliyah": 0.58, "fiddlesticks": 0.54, "elise": 0.52, "sylas": 0.51, "ambessa": 0.49, "belveth": 0.34, "shyvana": 0.34, "udyr": 0.30, "zoe": 0.30, "ashe": 0.25, "shen": 0.13, "jax": 0.08, "jarvaniv": -0.04, "nidalee": -0.13, "ivern": -0.32, "poppy": -0.33, "leblanc": -0.35, "gwen": -0.37, "reksai": -0.37, "sejuani": -0.37, "kayn": -0.37, "vi": -0.39, "volibear": -0.40, "skarner": -0.46, "briar": -0.51, "trundle": -0.53, "pantheon": -0.55, "lux": -0.58, "lillia": -0.64, "zyra": -0.76, "gragas": -0.80, "nocturne": -0.88, "graves": -0.94, "brand": -0.94, "morgana": -0.95, "taric": -0.97, "blitzcrank": -1.00, "viego": -1.02, "bard": -1.16, "xerath": -1.25, "rammus": -1.27, "talon": -1.33, "hecarim": -1.33, "tahmkench": -1.43, "renata": -1.56, "aatrox": -1.56, "sion": -1.66, "seraphine": -1.69, "alistar": -1.69, "naafiri": -1.71, "neeko": -1.76, "xinzhao": -1.86, "nunu": -1.88, "pyke": -1.89, "galio": -1.93, "rell": -1.94, "milio": -2.05, "rengar": -2.06, "karma": -2.10, "janna": -2.30, "soraka": -2.34, "nautilus": -2.45, "braum": -2.78, "nami": -2.83, "velkoz": -2.88, "diana": -2.94, "sona": -3.39, "thresh": -3.48, "karthus": -3.68, "yuumi": -4.37, "lulu": -5.06]
        case "shen": return ["malphite": 4.02, "tahmkench": 3.03, "ambessa": 2.91, "jax": 2.71, "camille": 2.32, "yorick": 1.98, "irelia": 1.85, "maokai": 1.84, "vladimir": 1.77, "akali": 1.63, "volibear": 1.48, "sion": 1.46, "teemo": 1.34, "xerath": 1.32, "nasus": 1.28, "ornn": 1.27, "drmundo": 1.18, "sylas": 1.12, "brand": 1.06, "morgana": 1.02, "ksante": 0.99, "yone": 0.92, "renekton": 0.91, "rumble": 0.91, "mordekaiser": 0.84, "leona": 0.82, "tryndamere": 0.61, "wukong": 0.57, "fiora": 0.53, "chogath": 0.53, "malzahar": 0.52, "neeko": 0.50, "swain": 0.49, "kennen": 0.44, "gragas": 0.28, "pantheon": 0.20, "ryze": 0.19, "gangplank": 0.14, "velkoz": 0.09, "warwick": 0.09, "taric": 0.06, "gwen": -0.04, "trundle": -0.04, "lissandra": -0.11, "shaco": -0.13, "janna": -0.20, "yasuo": -0.23, "yuumi": -0.28, "zyra": -0.28, "quinn": -0.33, "kayle": -0.39, "aurora": -0.43, "blitzcrank": -0.44, "garen": -0.68, "sona": -0.68, "bard": -0.71, "singed": -0.73, "anivia": -0.77, "rell": -0.78, "galio": -0.80, "gnar": -0.81, "thresh": -0.82, "renata": -1.01, "kled": -1.03, "heimerdinger": -1.04, "nautilus": -1.06, "zaahen": -1.17, "urgot": -1.23, "jayce": -1.24, "vayne": -1.26, "darius": -1.29, "poppy": -1.30, "aatrox": -1.35, "nami": -1.42, "rakan": -1.43, "milio": -1.50, "alistar": -1.56, "lulu": -1.62, "lux": -1.63, "zilean": -2.12, "braum": -2.16, "seraphine": -2.21, "karma": -2.35, "pyke": -2.38, "olaf": -2.39, "illaoi": -2.51, "sett": -2.62, "soraka": -2.77, "riven": -3.09, "senna": -3.11]
        case "shyvana": return ["jayce": 4.29, "zed": 3.59, "malphite": 3.46, "nocturne": 3.02, "leesin": 2.40, "zyra": 2.22, "qiyana": 2.10, "skarner": 1.99, "ambessa": 1.89, "naafiri": 1.68, "pantheon": 1.56, "fiddlesticks": 1.55, "vi": 1.52, "amumu": 1.44, "karthus": 1.33, "rengar": 1.24, "diana": 1.19, "warwick": 1.16, "belveth": 1.05, "rammus": 1.03, "taliyah": 1.02, "zac": 0.74, "chogath": 0.60, "sejuani": 0.57, "nidalee": 0.53, "xinzhao": 0.47, "talon": 0.46, "hecarim": 0.42, "drmundo": 0.40, "viego": 0.38, "teemo": 0.34, "elise": 0.30, "volibear": 0.29, "jarvaniv": 0.29, "graves": 0.19, "gragas": 0.08, "khazix": 0.02, "kayn": -0.02, "trundle": -0.12, "nunu": -0.16, "fizz": -0.22, "shaco": -0.34, "locke": -0.39, "briar": -0.42, "zaahen": -0.45, "gwen": -0.46, "kindred": -0.52, "reksai": -0.68, "masteryi": -0.84, "ekko": -0.86, "evelynn": -0.89, "maokai": -0.92, "aatrox": -0.93, "wukong": -1.16, "quinn": -1.17, "jax": -1.38, "ivern": -1.76, "sion": -2.42, "lillia": -2.62, "udyr": -2.66, "darius": -3.11, "sylas": -7.14]
        case "singed": return ["ksante": 4.05, "jax": 3.76, "sylas": 3.44, "ornn": 2.93, "irelia": 2.75, "kled": 2.51, "aatrox": 2.39, "yasuo": 2.36, "rumble": 2.15, "ambessa": 2.09, "mordekaiser": 1.88, "gwen": 1.84, "malphite": 1.72, "yone": 1.54, "gragas": 1.52, "heimerdinger": 1.45, "drmundo": 1.32, "zaahen": 1.09, "illaoi": 1.06, "sion": 0.92, "vladimir": 0.87, "sett": 0.84, "shen": 0.73, "garen": 0.48, "riven": 0.41, "quinn": 0.41, "gnar": 0.32, "maokai": 0.30, "olaf": 0.24, "pantheon": 0.22, "chogath": 0.16, "akali": 0.14, "trundle": 0.10, "teemo": 0.04, "yorick": 0.02, "camille": -0.08, "malzahar": -0.19, "warwick": -0.25, "aurora": -0.27, "swain": -0.28, "volibear": -0.32, "lissandra": -0.43, "wukong": -0.59, "tahmkench": -0.63, "poppy": -0.63, "kennen": -0.80, "nasus": -0.81, "tryndamere": -0.99, "ryze": -1.37, "renekton": -1.45, "darius": -1.73, "vayne": -1.76, "fiora": -1.82, "anivia": -1.82, "urgot": -1.87, "gangplank": -2.27, "jayce": -2.49, "kayle": -2.84]
        case "sion": return ["malzahar": 4.79, "fizz": 4.52, "qiyana": 4.45, "teemo": 4.33, "akali": 4.05, "malphite": 3.90, "khazix": 3.63, "naafiri": 3.55, "nocturne": 3.22, "elise": 3.19, "hecarim": 3.01, "masteryi": 2.49, "vladimir": 2.49, "shyvana": 2.42, "sylas": 2.39, "jayce": 2.24, "evelynn": 2.16, "kayle": 1.95, "talon": 1.94, "rengar": 1.92, "ivern": 1.90, "urgot": 1.85, "leblanc": 1.73, "azir": 1.72, "heimerdinger": 1.70, "gangplank": 1.67, "shaco": 1.66, "tahmkench": 1.63, "yorick": 1.60, "leesin": 1.59, "veigar": 1.57, "jax": 1.52, "kayn": 1.51, "gragas": 1.48, "zoe": 1.45, "jarvaniv": 1.39, "diana": 1.36, "gnar": 1.32, "viego": 1.28, "karthus": 1.26, "belveth": 1.25, "warwick": 1.22, "kennen": 1.18, "irelia": 1.16, "annie": 1.14, "kindred": 1.14, "graves": 1.12, "reksai": 1.12, "yasuo": 1.06, "amumu": 0.99, "pantheon": 0.94, "nasus": 0.92, "lux": 0.90, "akshan": 0.89, "illaoi": 0.73, "nidalee": 0.72, "sejuani": 0.70, "vex": 0.69, "olaf": 0.61, "vayne": 0.60, "skarner": 0.44, "renekton": 0.39, "tryndamere": 0.33, "taliyah": 0.32, "zac": 0.30, "fiddlesticks": 0.26, "viktor": 0.21, "mel": 0.19, "briar": 0.10, "vi": 0.07, "xinzhao": 0.07, "ornn": 0.03, "volibear": -0.03, "syndra": -0.03, "cassiopeia": -0.04, "anivia": -0.08, "mordekaiser": -0.09, "rumble": -0.12, "rammus": -0.16, "hwei": -0.21, "orianna": -0.22, "velkoz": -0.31, "kassadin": -0.34, "drmundo": -0.42, "kled": -0.51, "swain": -0.54, "ryze": -0.58, "chogath": -0.59, "quinn": -0.68, "xerath": -0.68, "wukong": -0.70, "maokai": -0.74, "twistedfate": -0.76, "ksante": -0.85, "aurelionsol": -0.87, "zyra": -0.90, "sett": -0.92, "singed": -0.92, "garen": -1.01, "trundle": -1.06, "zaahen": -1.14, "fiora": -1.14, "poppy": -1.14, "ekko": -1.17, "nunu": -1.20, "ambessa": -1.23, "udyr": -1.33, "aurora": -1.37, "locke": -1.39, "shen": -1.46, "camille": -1.47, "galio": -1.53, "lillia": -1.56, "zed": -1.66, "ahri": -2.01, "gwen": -2.09, "aatrox": -2.17, "lissandra": -2.58, "katarina": -2.66, "riven": -2.95, "darius": -3.15, "yone": -3.60]
        case "sivir": return ["ezreal": 3.91, "smolder": 2.65, "swain": 2.36, "kalista": 1.68, "syndra": 1.21, "tristana": 1.04, "kaisa": 1.01, "jhin": 0.99, "ziggs": 0.88, "corki": 0.82, "caitlyn": 0.77, "missfortune": 0.46, "nilah": 0.26, "varus": -0.01, "samira": -0.16, "vayne": -0.18, "xerath": -0.37, "mel": -0.51, "veigar": -0.59, "yasuo": -0.61, "karthus": -0.84, "xayah": -0.94, "ashe": -0.99, "draven": -1.05, "jinx": -1.11, "velkoz": -1.23, "aphelios": -1.25, "lucian": -1.28, "yunara": -1.83, "kogmaw": -1.95, "twitch": -2.61, "hwei": -2.74, "zeri": -2.78, "katarina": -2.89, "aurelionsol": -3.71, "viktor": -3.76]
        case "skarner": return ["qiyana": 3.44, "jayce": 3.23, "sejuani": 2.75, "rengar": 2.43, "naafiri": 2.40, "diana": 2.38, "hecarim": 2.15, "graves": 1.95, "karthus": 1.91, "xinzhao": 1.85, "evelynn": 1.75, "reksai": 1.62, "zed": 1.37, "elise": 1.12, "nidalee": 1.07, "pantheon": 0.91, "quinn": 0.79, "khazix": 0.73, "nunu": 0.64, "warwick": 0.57, "malphite": 0.51, "darius": 0.49, "rammus": 0.48, "shaco": 0.46, "leesin": 0.34, "wukong": 0.29, "drmundo": 0.26, "ambessa": 0.23, "chogath": 0.17, "locke": 0.17, "gragas": 0.16, "talon": 0.11, "sylas": -0.00, "jarvaniv": 0.00, "jax": -0.03, "fizz": -0.08, "zaahen": -0.12, "volibear": -0.15, "kindred": -0.15, "maokai": -0.19, "zyra": -0.35, "sion": -0.44, "nocturne": -0.46, "taliyah": -0.62, "viego": -0.64, "masteryi": -0.77, "ekko": -0.88, "udyr": -1.01, "kayn": -1.09, "amumu": -1.12, "ivern": -1.17, "gwen": -1.30, "vi": -1.31, "briar": -1.57, "belveth": -1.69, "aatrox": -1.81, "fiddlesticks": -1.87, "shyvana": -1.99, "trundle": -1.99, "zac": -2.57, "lillia": -2.85]
        case "smolder": return ["ezreal": 3.32, "vayne": 2.46, "kalista": 2.33, "nilah": 2.13, "xerath": 2.02, "caitlyn": 1.14, "galio": 0.98, "malzahar": 0.96, "lucian": 0.84, "xayah": 0.78, "draven": 0.66, "missfortune": 0.59, "hwei": 0.51, "kaisa": 0.45, "ziggs": 0.34, "jhin": 0.31, "samira": 0.24, "corki": 0.21, "taliyah": 0.07, "tristana": 0.05, "qiyana": -0.08, "kogmaw": -0.13, "anivia": -0.25, "ryze": -0.31, "annie": -0.34, "jinx": -0.36, "aurelionsol": -0.48, "kassadin": -0.58, "karthus": -0.65, "vex": -0.77, "yasuo": -0.84, "irelia": -0.86, "aurora": -0.88, "azir": -0.93, "syndra": -0.98, "swain": -1.04, "ashe": -1.07, "lissandra": -1.12, "aphelios": -1.12, "zoe": -1.20, "veigar": -1.25, "zeri": -1.25, "akshan": -1.29, "yunara": -1.32, "vladimir": -1.38, "diana": -1.47, "viktor": -1.53, "katarina": -1.56, "twitch": -1.60, "leblanc": -1.69, "sylas": -1.69, "varus": -1.82, "akali": -1.97, "ekko": -2.02, "velkoz": -2.08, "lux": -2.14, "mel": -2.15, "orianna": -2.59, "sivir": -2.65, "twistedfate": -2.85, "fizz": -2.85, "zed": -2.88, "ahri": -3.95, "locke": -4.01, "yone": -4.26]
        case "sona": return ["shaco": 3.39, "ashe": 3.20, "poppy": 2.97, "camille": 2.88, "zoe": 2.46, "pantheon": 2.25, "xerath": 1.89, "leblanc": 1.65, "maokai": 1.60, "braum": 1.60, "neeko": 1.54, "zilean": 1.44, "renata": 1.37, "swain": 1.36, "morgana": 1.26, "hwei": 1.19, "velkoz": 1.16, "seraphine": 1.16, "bard": 1.09, "rakan": 1.04, "karma": 0.80, "zyra": 0.80, "shen": 0.68, "pyke": 0.67, "alistar": 0.65, "blitzcrank": 0.58, "lux": 0.56, "lulu": 0.50, "milio": 0.48, "thresh": 0.48, "brand": 0.47, "rell": 0.39, "leona": 0.33, "galio": -0.04, "yuumi": -0.05, "senna": -0.13, "sylas": -0.27, "janna": -0.31, "nautilus": -0.55, "nami": -0.77, "soraka": -0.88, "amumu": -1.08, "elise": -1.24, "taric": -1.65, "tahmkench": -1.71]
        case "soraka": return ["ashe": 3.53, "tahmkench": 3.50, "poppy": 3.29, "swain": 3.11, "shen": 2.77, "camille": 2.34, "shaco": 2.34, "pantheon": 2.24, "hwei": 2.19, "pyke": 2.00, "lux": 1.93, "zyra": 1.48, "amumu": 1.22, "karma": 1.17, "neeko": 1.16, "xerath": 1.16, "elise": 1.13, "taric": 1.06, "galio": 0.99, "sona": 0.88, "brand": 0.87, "zoe": 0.80, "morgana": 0.74, "leona": 0.68, "sylas": 0.66, "rakan": 0.63, "nautilus": 0.50, "seraphine": 0.48, "renata": 0.45, "janna": 0.45, "velkoz": 0.10, "milio": 0.09, "bard": 0.08, "lulu": -0.07, "braum": -0.16, "zilean": -0.16, "alistar": -0.34, "maokai": -0.67, "rell": -0.79, "blitzcrank": -0.79, "thresh": -0.93, "leblanc": -1.18, "senna": -1.19, "nami": -1.47, "yuumi": -2.49]
        case "swain": return ["kaisa": 6.02, "ezreal": 5.45, "draven": 5.14, "caitlyn": 4.39, "xayah": 3.88, "jhin": 3.88, "lissandra": 3.62, "vex": 3.47, "missfortune": 3.32, "akali": 3.30, "kalista": 3.22, "jinx": 3.18, "corki": 3.02, "volibear": 2.77, "renekton": 2.74, "malzahar": 2.72, "chogath": 2.72, "twitch": 2.67, "alistar": 2.63, "malphite": 2.60, "twistedfate": 2.44, "kayle": 2.34, "yunara": 2.33, "tristana": 2.22, "ashe": 2.21, "gnar": 2.20, "aurora": 2.20, "kennen": 2.20, "rell": 2.16, "nautilus": 2.15, "vayne": 2.10, "sylas": 2.07, "galio": 2.01, "camille": 2.00, "yasuo": 1.87, "garen": 1.75, "vladimir": 1.72, "bard": 1.70, "leona": 1.69, "aphelios": 1.67, "zoe": 1.64, "ambessa": 1.64, "jax": 1.63, "thresh": 1.59, "yone": 1.58, "gragas": 1.50, "gangplank": 1.45, "lucian": 1.42, "diana": 1.41, "ksante": 1.39, "elise": 1.30, "kogmaw": 1.29, "ziggs": 1.26, "samira": 1.25, "tahmkench": 1.22, "annie": 1.14, "cassiopeia": 1.10, "veigar": 1.04, "smolder": 1.04, "viktor": 0.96, "warwick": 0.96, "trundle": 0.96, "olaf": 0.93, "nasus": 0.92, "aurelionsol": 0.90, "locke": 0.89, "jayce": 0.88, "mel": 0.80, "kassadin": 0.77, "akshan": 0.66, "mordekaiser": 0.61, "tryndamere": 0.58, "sion": 0.54, "illaoi": 0.54, "darius": 0.46, "rumble": 0.43, "varus": 0.42, "ahri": 0.39, "kled": 0.32, "fiora": 0.32, "anivia": 0.31, "sett": 0.30, "singed": 0.28, "heimerdinger": 0.28, "taliyah": 0.27, "maokai": 0.25, "zeri": 0.24, "braum": 0.19, "talon": 0.19, "fizz": 0.16, "teemo": 0.12, "hwei": 0.08, "amumu": 0.07, "aatrox": 0.07, "zed": 0.03, "blitzcrank": 0.01, "drmundo": -0.07, "nilah": -0.08, "qiyana": -0.08, "quinn": -0.17, "urgot": -0.24, "yorick": -0.32, "ornn": -0.34, "riven": -0.37, "neeko": -0.47, "shen": -0.49, "brand": -0.54, "rakan": -0.55, "pantheon": -0.57, "azir": -0.60, "orianna": -0.61, "renata": -0.65, "xerath": -0.66, "shaco": -0.69, "gwen": -0.70, "syndra": -0.75, "poppy": -0.77, "irelia": -0.94, "taric": -1.03, "leblanc": -1.17, "sona": -1.36, "lux": -1.40, "zaahen": -1.40, "yuumi": -1.51, "lulu": -1.57, "ekko": -1.74, "zilean": -1.75, "velkoz": -1.90, "ryze": -2.03, "pyke": -2.03, "morgana": -2.19, "sivir": -2.36, "seraphine": -2.42, "janna": -2.42, "nami": -2.60, "karma": -2.81, "senna": -2.90, "milio": -3.03, "soraka": -3.11, "katarina": -3.12, "zyra": -4.37]
        case "sylas": return ["shyvana": 7.14, "malphite": 5.23, "irelia": 5.11, "hecarim": 3.94, "ezreal": 3.41, "qiyana": 2.97, "kayle": 2.81, "gnar": 2.51, "fizz": 2.27, "jayce": 2.04, "tristana": 2.02, "zilean": 1.96, "nocturne": 1.70, "smolder": 1.69, "zed": 1.63, "talon": 1.61, "gragas": 1.58, "maokai": 1.58, "nasus": 1.56, "karthus": 1.43, "amumu": 1.35, "akshan": 1.25, "lissandra": 1.16, "masteryi": 1.14, "anivia": 1.07, "seraphine": 1.00, "nidalee": 0.99, "reksai": 0.97, "senna": 0.96, "syndra": 0.87, "neeko": 0.83, "azir": 0.83, "jarvaniv": 0.81, "taric": 0.78, "xinzhao": 0.73, "vayne": 0.69, "chogath": 0.67, "leblanc": 0.65, "ashe": 0.62, "vladimir": 0.49, "rengar": 0.46, "drmundo": 0.44, "fiddlesticks": 0.37, "nunu": 0.36, "rammus": 0.36, "orianna": 0.34, "ziggs": 0.34, "graves": 0.32, "twistedfate": 0.32, "rakan": 0.30, "viktor": 0.30, "sona": 0.27, "diana": 0.17, "leesin": 0.12, "xerath": 0.12, "zaahen": 0.12, "jax": 0.06, "pyke": 0.04, "kennen": 0.02, "skarner": 0.00, "kled": -0.01, "tryndamere": -0.09, "darius": -0.13, "rumble": -0.17, "locke": -0.17, "ambessa": -0.22, "cassiopeia": -0.25, "renekton": -0.26, "belveth": -0.26, "yuumi": -0.27, "illaoi": -0.27, "zyra": -0.32, "warwick": -0.34, "udyr": -0.35, "kayn": -0.37, "sejuani": -0.38, "quinn": -0.39, "akali": -0.42, "aurelionsol": -0.45, "mel": -0.50, "shaco": -0.51, "ahri": -0.53, "volibear": -0.56, "katarina": -0.59, "mordekaiser": -0.63, "lillia": -0.64, "evelynn": -0.64, "soraka": -0.66, "kassadin": -0.74, "veigar": -0.75, "urgot": -0.75, "camille": -0.75, "malzahar": -0.80, "vi": -0.82, "trundle": -0.83, "bard": -0.89, "annie": -0.93, "brand": -0.96, "ornn": -1.01, "kindred": -1.05, "janna": -1.07, "galio": -1.08, "shen": -1.12, "heimerdinger": -1.12, "tahmkench": -1.13, "aatrox": -1.16, "renata": -1.19, "morgana": -1.26, "gangplank": -1.30, "nami": -1.32, "ekko": -1.34, "teemo": -1.37, "zoe": -1.57, "yorick": -1.57, "ksante": -1.62, "lulu": -1.63, "blitzcrank": -1.75, "yone": -1.83, "rell": -1.86, "aurora": -1.89, "karma": -1.94, "briar": -1.95, "ryze": -1.96, "swain": -2.07, "milio": -2.10, "zac": -2.11, "nautilus": -2.23, "wukong": -2.25, "khazix": -2.28, "gwen": -2.33, "sion": -2.39, "naafiri": -2.47, "elise": -2.47, "taliyah": -2.49, "olaf": -2.51, "velkoz": -2.55, "poppy": -2.60, "pantheon": -2.61, "hwei": -2.68, "fiora": -2.69, "lux": -2.74, "thresh": -2.81, "viego": -2.89, "leona": -2.90, "ivern": -3.08, "singed": -3.44, "riven": -3.49, "yasuo": -3.51, "braum": -3.64, "garen": -3.98, "vex": -4.00, "sett": -4.12, "alistar": -4.89]
        case "syndra": return ["ezreal": 5.72, "cassiopeia": 3.86, "tristana": 2.45, "orianna": 2.32, "samira": 2.16, "ryze": 2.08, "lissandra": 1.98, "vex": 1.97, "jinx": 1.93, "ashe": 1.70, "veigar": 1.61, "azir": 1.60, "corki": 1.53, "mel": 1.50, "twitch": 1.42, "annie": 1.36, "brand": 1.20, "kalista": 1.14, "viktor": 1.11, "smolder": 0.98, "aurora": 0.92, "caitlyn": 0.81, "aphelios": 0.80, "swain": 0.75, "zeri": 0.68, "xayah": 0.61, "kogmaw": 0.47, "hwei": 0.39, "missfortune": 0.33, "twistedfate": 0.32, "yone": 0.18, "kayle": 0.16, "sion": 0.03, "nilah": -0.01, "naafiri": -0.07, "malzahar": -0.07, "akali": -0.10, "yunara": -0.19, "vayne": -0.22, "galio": -0.32, "taliyah": -0.35, "vladimir": -0.37, "lux": -0.47, "talon": -0.54, "jhin": -0.57, "lucian": -0.63, "ahri": -0.75, "varus": -0.76, "akshan": -0.82, "ziggs": -0.82, "sylas": -0.87, "draven": -1.04, "pantheon": -1.04, "sivir": -1.21, "kaisa": -1.25, "anivia": -1.46, "kassadin": -1.53, "zed": -1.56, "irelia": -1.71, "yasuo": -1.89, "malphite": -2.04, "diana": -2.10, "zoe": -2.31, "riven": -2.73, "velkoz": -3.04, "leblanc": -3.09, "qiyana": -3.13, "aurelionsol": -3.22, "locke": -3.54, "xerath": -3.81, "ekko": -3.82, "fizz": -4.09, "katarina": -4.56]
        case "tahmkench": return ["malphite": 3.18, "wukong": 2.72, "gangplank": 2.48, "tryndamere": 2.15, "milio": 2.13, "chogath": 2.00, "trundle": 1.93, "ashe": 1.88, "pantheon": 1.80, "irelia": 1.79, "sona": 1.71, "zyra": 1.66, "akali": 1.62, "teemo": 1.59, "warwick": 1.52, "shaco": 1.43, "zoe": 1.40, "karma": 1.32, "brand": 1.28, "neeko": 1.24, "jax": 1.22, "fiora": 1.20, "nasus": 1.18, "gnar": 1.13, "sylas": 1.13, "olaf": 1.11, "morgana": 1.08, "gwen": 0.97, "ryze": 0.97, "jayce": 0.97, "xerath": 0.95, "vladimir": 0.88, "yuumi": 0.85, "bard": 0.84, "lissandra": 0.77, "hwei": 0.70, "yasuo": 0.65, "singed": 0.63, "maokai": 0.59, "urgot": 0.54, "drmundo": 0.48, "camille": 0.48, "lulu": 0.42, "quinn": 0.33, "garen": 0.26, "amumu": 0.20, "renata": 0.19, "leona": 0.08, "kayle": 0.08, "rumble": 0.04, "galio": 0.02, "blitzcrank": 0.00, "kled": -0.01, "nami": -0.02, "senna": -0.07, "thresh": -0.27, "anivia": -0.29, "yone": -0.30, "zilean": -0.39, "gragas": -0.40, "darius": -0.62, "aurora": -0.63, "renekton": -0.71, "vayne": -0.78, "lux": -0.80, "leblanc": -0.85, "malzahar": -0.93, "kennen": -0.96, "ksante": -1.05, "janna": -1.20, "seraphine": -1.21, "swain": -1.22, "alistar": -1.25, "riven": -1.28, "ornn": -1.34, "zaahen": -1.36, "sett": -1.52, "elise": -1.55, "sion": -1.63, "rell": -1.67, "poppy": -1.67, "nautilus": -1.81, "velkoz": -1.84, "volibear": -1.86, "mordekaiser": -1.87, "taric": -2.01, "pyke": -2.19, "aatrox": -2.55, "braum": -2.71, "heimerdinger": -2.85, "rakan": -2.87, "illaoi": -2.89, "shen": -3.03, "yorick": -3.10, "ambessa": -3.43, "soraka": -3.50]
        case "taliyah": return ["ezreal": 5.67, "yasuo": 4.47, "qiyana": 3.16, "akali": 2.86, "malphite": 2.58, "sylas": 2.49, "cassiopeia": 2.34, "wukong": 2.30, "diana": 2.24, "teemo": 2.07, "graves": 2.04, "reksai": 1.99, "nocturne": 1.98, "talon": 1.91, "orianna": 1.90, "pantheon": 1.76, "galio": 1.74, "jayce": 1.73, "vi": 1.46, "azir": 1.38, "aurora": 1.35, "veigar": 1.33, "ambessa": 1.32, "mel": 1.26, "nunu": 1.24, "gragas": 1.18, "ryze": 1.16, "evelynn": 1.16, "malzahar": 1.14, "fiddlesticks": 1.12, "yone": 1.06, "belveth": 0.99, "irelia": 0.81, "brand": 0.81, "lux": 0.70, "xinzhao": 0.65, "skarner": 0.62, "volibear": 0.60, "riven": 0.60, "leesin": 0.59, "naafiri": 0.56, "jarvaniv": 0.53, "tristana": 0.47, "maokai": 0.46, "locke": 0.39, "lillia": 0.37, "syndra": 0.35, "elise": 0.17, "jax": 0.16, "udyr": 0.12, "warwick": 0.08, "aatrox": 0.06, "ivern": 0.05, "aurelionsol": 0.04, "kindred": 0.03, "smolder": -0.07, "kayle": -0.21, "zaahen": -0.24, "hecarim": -0.25, "swain": -0.27, "zyra": -0.31, "viego": -0.32, "sion": -0.32, "ahri": -0.35, "zac": -0.38, "kassadin": -0.46, "gwen": -0.49, "ziggs": -0.49, "vex": -0.52, "shaco": -0.58, "twistedfate": -0.58, "viktor": -0.60, "sejuani": -0.61, "quinn": -0.61, "chogath": -0.69, "kayn": -0.77, "rammus": -0.93, "rengar": -0.94, "darius": -0.99, "shyvana": -1.02, "lissandra": -1.03, "akshan": -1.06, "masteryi": -1.09, "vladimir": -1.18, "anivia": -1.40, "fizz": -1.48, "trundle": -1.48, "leblanc": -1.60, "briar": -1.68, "zoe": -1.70, "velkoz": -1.77, "drmundo": -1.82, "karthus": -2.12, "amumu": -2.33, "nidalee": -2.34, "khazix": -2.70, "xerath": -2.80, "hwei": -3.32, "annie": -3.52, "zed": -4.08, "ekko": -4.32, "katarina": -4.61]
        case "talon": return ["jayce": 4.15, "ezreal": 2.96, "viktor": 2.69, "kassadin": 2.65, "teemo": 2.58, "malzahar": 2.53, "jax": 2.12, "xerath": 1.95, "kindred": 1.93, "locke": 1.85, "zed": 1.85, "qiyana": 1.69, "viego": 1.39, "akali": 1.36, "shaco": 1.33, "quinn": 1.33, "naafiri": 1.32, "cassiopeia": 1.18, "kayn": 1.14, "lux": 1.10, "akshan": 1.06, "karthus": 0.96, "sejuani": 0.89, "kayle": 0.88, "khazix": 0.82, "veigar": 0.80, "volibear": 0.78, "aurora": 0.76, "udyr": 0.73, "galio": 0.67, "brand": 0.66, "ekko": 0.62, "vi": 0.61, "syndra": 0.54, "twistedfate": 0.54, "briar": 0.48, "azir": 0.44, "fizz": 0.37, "graves": 0.30, "ivern": 0.24, "evelynn": 0.23, "elise": 0.20, "nocturne": 0.07, "tristana": 0.06, "mel": -0.01, "riven": -0.06, "ambessa": -0.08, "skarner": -0.11, "irelia": -0.13, "jarvaniv": -0.13, "gwen": -0.17, "annie": -0.17, "swain": -0.19, "ziggs": -0.19, "anivia": -0.27, "aurelionsol": -0.33, "gragas": -0.40, "hecarim": -0.43, "shyvana": -0.46, "orianna": -0.46, "diana": -0.48, "lillia": -0.53, "vladimir": -0.53, "ahri": -0.59, "amumu": -0.72, "pantheon": -0.75, "leesin": -0.81, "malphite": -0.84, "masteryi": -0.91, "zac": -0.93, "maokai": -0.94, "yasuo": -0.98, "xinzhao": -1.00, "nunu": -1.09, "vex": -1.09, "zyra": -1.09, "zoe": -1.10, "rammus": -1.19, "hwei": -1.28, "leblanc": -1.33, "darius": -1.44, "reksai": -1.46, "trundle": -1.49, "sylas": -1.61, "katarina": -1.65, "velkoz": -1.73, "belveth": -1.80, "aatrox": -1.83, "taliyah": -1.91, "nidalee": -1.94, "sion": -1.94, "drmundo": -2.00, "yone": -2.12, "ryze": -2.24, "wukong": -2.25, "lissandra": -2.28, "warwick": -2.29, "fiddlesticks": -2.31, "chogath": -3.00, "zaahen": -3.01, "rengar": -4.09]
        case "taric": return ["nautilus": 3.23, "leona": 2.37, "tahmkench": 2.01, "pantheon": 1.95, "renata": 1.90, "neeko": 1.79, "blitzcrank": 1.70, "xerath": 1.66, "camille": 1.66, "sona": 1.65, "karma": 1.62, "seraphine": 1.50, "galio": 1.06, "swain": 1.03, "ashe": 1.03, "shaco": 0.97, "maokai": 0.88, "zyra": 0.86, "thresh": 0.83, "brand": 0.73, "yuumi": 0.72, "braum": 0.68, "amumu": 0.67, "nami": 0.59, "velkoz": 0.39, "poppy": 0.33, "milio": 0.07, "zoe": 0.04, "alistar": 0.02, "shen": -0.06, "leblanc": -0.09, "lulu": -0.42, "janna": -0.52, "elise": -0.58, "bard": -0.65, "rell": -0.67, "rakan": -0.69, "pyke": -0.75, "sylas": -0.78, "zilean": -0.85, "soraka": -1.06, "morgana": -1.80, "lux": -1.81, "senna": -1.96]
        case "teemo": return ["vayne": 7.33, "illaoi": 5.47, "zaahen": 5.19, "renekton": 4.49, "warwick": 3.45, "darius": 2.62, "kayle": 2.61, "ambessa": 2.51, "viego": 2.25, "tryndamere": 2.08, "volibear": 2.04, "urgot": 1.81, "yorick": 1.71, "aurora": 1.69, "gwen": 1.51, "wukong": 1.49, "sylas": 1.37, "drmundo": 1.33, "briar": 1.28, "garen": 1.27, "fiora": 1.09, "heimerdinger": 0.85, "quinn": 0.83, "rumble": 0.81, "trundle": 0.79, "gnar": 0.74, "camille": 0.70, "qiyana": 0.66, "belveth": 0.62, "sett": 0.62, "gangplank": 0.60, "kennen": 0.60, "jarvaniv": 0.40, "aatrox": 0.39, "khazix": 0.37, "reksai": 0.27, "vi": 0.14, "sejuani": -0.01, "singed": -0.04, "vladimir": -0.05, "akali": -0.08, "swain": -0.12, "kled": -0.13, "riven": -0.20, "ksante": -0.23, "gragas": -0.25, "zyra": -0.26, "poppy": -0.27, "rammus": -0.28, "mordekaiser": -0.28, "malzahar": -0.30, "anivia": -0.33, "shyvana": -0.34, "karthus": -0.36, "udyr": -0.48, "nidalee": -0.52, "amumu": -0.57, "elise": -0.64, "fiddlesticks": -0.64, "xinzhao": -0.71, "yone": -0.74, "graves": -0.76, "nunu": -0.78, "ekko": -0.79, "jayce": -0.80, "lissandra": -0.87, "evelynn": -1.02, "jax": -1.09, "pantheon": -1.14, "chogath": -1.20, "ryze": -1.29, "shen": -1.34, "nasus": -1.56, "zac": -1.59, "tahmkench": -1.59, "maokai": -1.60, "rengar": -1.61, "leesin": -1.64, "hecarim": -1.64, "yasuo": -1.83, "kindred": -1.89, "diana": -1.92, "nocturne": -1.98, "masteryi": -2.03, "taliyah": -2.07, "lillia": -2.11, "ornn": -2.38, "zed": -2.40, "irelia": -2.52, "talon": -2.58, "kayn": -2.62, "shaco": -2.69, "malphite": -2.82, "olaf": -3.58, "naafiri": -3.90, "sion": -4.33]
        case "thresh": return ["ashe": 6.40, "shaco": 3.48, "yuumi": 3.39, "sylas": 2.81, "camille": 2.56, "pantheon": 2.54, "xerath": 2.05, "milio": 1.97, "pyke": 1.78, "nami": 1.41, "leblanc": 1.41, "bard": 1.29, "lulu": 1.25, "janna": 1.10, "soraka": 0.93, "karma": 0.89, "zoe": 0.85, "amumu": 0.84, "shen": 0.82, "nautilus": 0.81, "senna": 0.77, "elise": 0.60, "lux": 0.53, "zilean": 0.46, "tahmkench": 0.27, "hwei": 0.26, "blitzcrank": 0.22, "zyra": 0.04, "rell": 0.02, "galio": -0.03, "leona": -0.28, "maokai": -0.28, "sona": -0.48, "morgana": -0.56, "poppy": -0.67, "taric": -0.83, "neeko": -0.98, "braum": -1.04, "velkoz": -1.04, "brand": -1.20, "seraphine": -1.26, "alistar": -1.39, "rakan": -1.42, "swain": -1.59, "renata": -2.24]
        case "tristana": return ["ezreal": 2.89, "varus": 2.39, "kalista": 1.78, "samira": 1.70, "aurelionsol": 1.65, "zeri": 1.53, "yunara": 1.50, "nilah": 1.25, "ashe": 1.03, "ziggs": 0.88, "velkoz": 0.61, "azir": 0.53, "twitch": 0.39, "ryze": 0.35, "jinx": 0.29, "xerath": 0.20, "jhin": 0.20, "caitlyn": 0.16, "vladimir": 0.15, "katarina": 0.11, "zed": -0.00, "smolder": -0.05, "talon": -0.06, "qiyana": -0.11, "corki": -0.23, "locke": -0.25, "taliyah": -0.47, "missfortune": -0.54, "vayne": -0.54, "kaisa": -0.57, "xayah": -0.62, "cassiopeia": -0.62, "mel": -0.66, "yone": -0.71, "orianna": -0.72, "anivia": -0.80, "irelia": -0.80, "leblanc": -0.82, "malzahar": -0.92, "draven": -0.93, "sivir": -1.04, "fizz": -1.05, "galio": -1.21, "lux": -1.29, "akali": -1.30, "aphelios": -1.32, "kassadin": -1.42, "lucian": -1.55, "akshan": -1.55, "diana": -1.64, "aurora": -1.70, "zoe": -1.70, "lissandra": -1.85, "twistedfate": -1.90, "viktor": -1.93, "kogmaw": -1.95, "sylas": -2.02, "ahri": -2.05, "swain": -2.22, "ekko": -2.26, "syndra": -2.45, "hwei": -2.73, "annie": -2.88, "karthus": -3.05, "yasuo": -3.65, "veigar": -3.70, "vex": -3.74]
        case "trundle": return ["yorick": 3.53, "hecarim": 2.29, "irelia": 2.24, "gangplank": 2.00, "skarner": 1.99, "heimerdinger": 1.92, "sejuani": 1.66, "qiyana": 1.65, "kayn": 1.55, "talon": 1.49, "taliyah": 1.48, "briar": 1.37, "riven": 1.29, "chogath": 1.22, "olaf": 1.19, "nocturne": 1.14, "sion": 1.06, "graves": 1.05, "ambessa": 1.03, "gnar": 0.97, "zed": 0.92, "poppy": 0.92, "vladimir": 0.87, "sylas": 0.83, "masteryi": 0.79, "tryndamere": 0.79, "evelynn": 0.68, "karthus": 0.68, "kindred": 0.67, "diana": 0.54, "shaco": 0.53, "naafiri": 0.44, "nidalee": 0.42, "jayce": 0.39, "yasuo": 0.34, "illaoi": 0.24, "gwen": 0.21, "rengar": 0.21, "garen": 0.19, "nasus": 0.17, "amumu": 0.16, "zyra": 0.16, "shyvana": 0.12, "shen": 0.04, "gragas": 0.03, "darius": 0.01, "malzahar": -0.00, "aurora": -0.04, "rammus": -0.07, "ivern": -0.09, "khazix": -0.09, "singed": -0.10, "maokai": -0.10, "urgot": -0.11, "lissandra": -0.11, "ryze": -0.13, "warwick": -0.17, "leesin": -0.22, "drmundo": -0.24, "fiddlesticks": -0.25, "vayne": -0.33, "kled": -0.35, "malphite": -0.39, "fiora": -0.39, "kayle": -0.43, "zac": -0.47, "jarvaniv": -0.49, "ksante": -0.51, "xinzhao": -0.52, "reksai": -0.53, "udyr": -0.60, "belveth": -0.62, "elise": -0.71, "sett": -0.78, "yone": -0.79, "teemo": -0.79, "swain": -0.96, "rumble": -0.99, "quinn": -1.05, "lillia": -1.07, "vi": -1.09, "ornn": -1.09, "kennen": -1.20, "anivia": -1.22, "nunu": -1.27, "volibear": -1.28, "ekko": -1.29, "viego": -1.30, "aatrox": -1.48, "renekton": -1.55, "pantheon": -1.65, "mordekaiser": -1.75, "camille": -1.75, "tahmkench": -1.93, "zaahen": -2.28, "wukong": -2.68, "akali": -2.99, "jax": -3.94]
        case "tryndamere": return ["gwen": 3.35, "drmundo": 3.28, "irelia": 2.99, "yasuo": 2.92, "ambessa": 2.69, "illaoi": 2.17, "olaf": 2.03, "yone": 1.90, "ksante": 1.74, "akali": 1.69, "mordekaiser": 1.49, "lissandra": 1.47, "vayne": 1.00, "singed": 0.99, "ornn": 0.99, "kayle": 0.99, "fiora": 0.98, "urgot": 0.95, "gangplank": 0.92, "anivia": 0.85, "zaahen": 0.74, "rumble": 0.71, "yorick": 0.70, "garen": 0.69, "kled": 0.68, "vladimir": 0.29, "kennen": 0.28, "jayce": 0.25, "chogath": 0.24, "maokai": 0.11, "sylas": 0.09, "ryze": 0.05, "malzahar": -0.03, "renekton": -0.13, "sett": -0.13, "aurora": -0.15, "warwick": -0.21, "sion": -0.33, "jax": -0.46, "riven": -0.47, "swain": -0.58, "shen": -0.61, "heimerdinger": -0.62, "trundle": -0.79, "camille": -0.83, "volibear": -0.94, "aatrox": -0.98, "wukong": -1.22, "pantheon": -1.47, "teemo": -2.08, "tahmkench": -2.15, "gnar": -2.27, "poppy": -2.41, "gragas": -2.72, "nasus": -2.83, "darius": -3.19, "quinn": -3.32, "malphite": -4.95]
        case "twistedfate": return ["ezreal": 5.95, "akali": 4.28, "malphite": 3.34, "smolder": 2.85, "leblanc": 2.32, "yone": 2.02, "tristana": 1.90, "azir": 1.88, "malzahar": 1.68, "lissandra": 1.58, "galio": 1.51, "irelia": 1.36, "qiyana": 1.36, "anivia": 1.27, "kayle": 1.20, "sion": 0.76, "taliyah": 0.58, "kassadin": 0.45, "ryze": 0.44, "orianna": 0.37, "ekko": 0.26, "ziggs": 0.23, "vladimir": 0.13, "zed": 0.09, "naafiri": 0.08, "zoe": 0.05, "lux": -0.04, "brand": -0.18, "ahri": -0.20, "sylas": -0.32, "syndra": -0.32, "velkoz": -0.43, "aurelionsol": -0.44, "vex": -0.46, "pantheon": -0.48, "annie": -0.54, "talon": -0.54, "akshan": -0.55, "hwei": -0.60, "fizz": -0.73, "viktor": -0.74, "mel": -0.91, "katarina": -0.93, "cassiopeia": -1.08, "diana": -1.27, "aurora": -1.40, "veigar": -1.65, "locke": -1.94, "riven": -2.17, "xerath": -2.40, "swain": -2.44, "yasuo": -2.65]
        case "twitch": return ["ezreal": 2.71, "sivir": 2.61, "jinx": 1.86, "yunara": 1.62, "smolder": 1.60, "kalista": 1.51, "ashe": 1.40, "ziggs": 1.03, "aphelios": 0.98, "missfortune": 0.95, "jhin": 0.80, "caitlyn": 0.76, "varus": 0.61, "vayne": 0.54, "zeri": 0.28, "viktor": 0.12, "xayah": 0.01, "tristana": -0.39, "kaisa": -0.48, "kogmaw": -0.58, "draven": -0.60, "veigar": -0.75, "mel": -1.01, "katarina": -1.23, "aurelionsol": -1.28, "syndra": -1.42, "samira": -1.66, "lucian": -1.71, "xerath": -1.86, "hwei": -2.04, "velkoz": -2.16, "corki": -2.24, "karthus": -2.47, "yasuo": -2.51, "swain": -2.67, "nilah": -3.06]
        case "udyr": return ["jayce": 4.19, "shyvana": 2.66, "zed": 2.64, "karthus": 2.51, "volibear": 1.79, "reksai": 1.71, "graves": 1.67, "leesin": 1.61, "xinzhao": 1.51, "gwen": 1.46, "ambessa": 1.35, "sion": 1.33, "masteryi": 1.31, "rengar": 1.25, "drmundo": 1.14, "skarner": 1.01, "qiyana": 0.97, "warwick": 0.93, "zac": 0.93, "jax": 0.90, "darius": 0.69, "trundle": 0.60, "chogath": 0.52, "teemo": 0.48, "diana": 0.39, "sylas": 0.35, "nunu": 0.26, "kayn": 0.18, "malphite": 0.14, "maokai": 0.04, "hecarim": 0.03, "briar": -0.07, "aatrox": -0.09, "taliyah": -0.12, "belveth": -0.17, "locke": -0.25, "khazix": -0.27, "shaco": -0.30, "ekko": -0.36, "sejuani": -0.37, "fizz": -0.38, "fiddlesticks": -0.41, "pantheon": -0.44, "nocturne": -0.45, "viego": -0.51, "ivern": -0.51, "rammus": -0.55, "zyra": -0.55, "lillia": -0.62, "talon": -0.73, "kindred": -0.73, "nidalee": -0.76, "gragas": -0.80, "zaahen": -0.95, "quinn": -0.98, "jarvaniv": -0.99, "vi": -1.00, "elise": -1.26, "amumu": -1.37, "evelynn": -1.47, "wukong": -2.15, "naafiri": -2.53]
        case "urgot": return ["ksante": 3.18, "jax": 3.00, "jayce": 2.44, "volibear": 2.25, "riven": 2.17, "fiora": 2.05, "warwick": 1.99, "zaahen": 1.89, "singed": 1.87, "nasus": 1.83, "renekton": 1.65, "akali": 1.50, "darius": 1.25, "malphite": 1.24, "shen": 1.23, "vladimir": 1.20, "chogath": 1.19, "gnar": 1.03, "gragas": 0.85, "sylas": 0.75, "malzahar": 0.72, "aurora": 0.57, "poppy": 0.54, "rumble": 0.47, "camille": 0.46, "vayne": 0.43, "lissandra": 0.38, "aatrox": 0.29, "swain": 0.24, "yone": 0.22, "trundle": 0.11, "sett": 0.07, "heimerdinger": 0.07, "irelia": 0.02, "maokai": -0.02, "ryze": -0.06, "gangplank": -0.41, "gwen": -0.43, "tahmkench": -0.54, "pantheon": -0.58, "wukong": -0.64, "anivia": -0.66, "yorick": -0.68, "ornn": -0.79, "kennen": -0.91, "tryndamere": -0.95, "mordekaiser": -0.96, "garen": -1.03, "ambessa": -1.05, "drmundo": -1.10, "kled": -1.41, "olaf": -1.62, "illaoi": -1.65, "teemo": -1.81, "sion": -1.85, "quinn": -2.01, "kayle": -2.20, "yasuo": -3.05]
        case "varus": return ["ezreal": 2.07, "lucian": 2.06, "yunara": 1.93, "kalista": 1.85, "smolder": 1.82, "kogmaw": 1.77, "nilah": 0.79, "syndra": 0.76, "hwei": 0.73, "kaisa": 0.49, "caitlyn": 0.29, "xayah": 0.22, "corki": 0.15, "sivir": 0.01, "aphelios": -0.03, "draven": -0.29, "swain": -0.42, "jinx": -0.44, "karthus": -0.44, "jhin": -0.50, "vayne": -0.59, "twitch": -0.61, "mel": -0.76, "veigar": -0.76, "katarina": -0.77, "ashe": -0.88, "viktor": -0.94, "aurelionsol": -1.07, "ziggs": -1.31, "missfortune": -1.35, "zeri": -1.63, "samira": -1.73, "tristana": -2.39, "velkoz": -3.00, "xerath": -3.01, "yasuo": -3.91]
        case "vayne": return ["ezreal": 3.52, "sett": 3.34, "mordekaiser": 3.15, "volibear": 2.03, "garen": 1.97, "darius": 1.93, "singed": 1.76, "illaoi": 1.54, "ziggs": 1.37, "nilah": 1.32, "katarina": 1.27, "shen": 1.26, "renekton": 1.23, "riven": 1.19, "jhin": 1.13, "xerath": 1.11, "ksante": 1.00, "drmundo": 0.93, "draven": 0.91, "tahmkench": 0.78, "gnar": 0.73, "varus": 0.59, "tristana": 0.54, "zeri": 0.51, "aurelionsol": 0.34, "trundle": 0.33, "gwen": 0.30, "ambessa": 0.23, "syndra": 0.22, "yone": 0.19, "sivir": 0.18, "zaahen": 0.12, "karthus": 0.10, "olaf": 0.10, "warwick": 0.08, "samira": 0.03, "lissandra": -0.17, "fiora": -0.18, "maokai": -0.19, "caitlyn": -0.21, "aatrox": -0.28, "heimerdinger": -0.29, "aurora": -0.42, "urgot": -0.43, "rumble": -0.47, "ryze": -0.49, "kaisa": -0.50, "yunara": -0.50, "poppy": -0.51, "twitch": -0.54, "kled": -0.56, "camille": -0.57, "gragas": -0.59, "sion": -0.60, "kogmaw": -0.61, "jinx": -0.63, "wukong": -0.64, "sylas": -0.69, "xayah": -0.73, "kayle": -0.77, "viktor": -0.87, "ashe": -0.97, "lucian": -0.99, "tryndamere": -1.00, "anivia": -1.07, "mel": -1.13, "quinn": -1.17, "malzahar": -1.25, "yasuo": -1.39, "vladimir": -1.56, "jax": -1.58, "hwei": -1.61, "pantheon": -1.67, "corki": -1.70, "yorick": -1.70, "velkoz": -1.71, "irelia": -1.96, "chogath": -1.96, "veigar": -2.08, "swain": -2.10, "kalista": -2.17, "missfortune": -2.34, "nasus": -2.38, "akali": -2.39, "smolder": -2.46, "ornn": -2.59, "jayce": -3.04, "aphelios": -3.22, "kennen": -3.22, "gangplank": -4.28, "malphite": -6.74, "teemo": -7.33]
        case "veigar": return ["akali": 4.55, "zeri": 3.91, "tristana": 3.70, "draven": 3.64, "galio": 3.29, "samira": 2.93, "ezreal": 2.90, "ashe": 2.57, "yunara": 2.27, "caitlyn": 2.22, "orianna": 2.17, "lucian": 2.12, "viktor": 2.12, "vayne": 2.08, "ryze": 1.96, "kogmaw": 1.86, "azir": 1.73, "twistedfate": 1.65, "malzahar": 1.49, "jinx": 1.49, "cassiopeia": 1.48, "aphelios": 1.43, "smolder": 1.25, "lissandra": 1.19, "jhin": 1.13, "kalista": 1.03, "aurora": 0.91, "mel": 0.88, "anivia": 0.85, "yasuo": 0.80, "varus": 0.76, "sylas": 0.75, "twitch": 0.75, "malphite": 0.74, "vex": 0.73, "sivir": 0.59, "annie": 0.40, "kaisa": 0.39, "kayle": 0.23, "diana": 0.22, "ahri": 0.21, "karthus": 0.20, "corki": 0.13, "kassadin": -0.19, "missfortune": -0.21, "nilah": -0.22, "qiyana": -0.25, "brand": -0.25, "xayah": -0.41, "riven": -0.50, "naafiri": -0.62, "zoe": -0.62, "pantheon": -0.64, "leblanc": -0.71, "talon": -0.80, "ekko": -0.86, "swain": -1.04, "ziggs": -1.11, "taliyah": -1.33, "aurelionsol": -1.48, "velkoz": -1.51, "sion": -1.57, "irelia": -1.59, "syndra": -1.61, "yone": -1.62, "zed": -1.67, "lux": -1.72, "fizz": -1.75, "locke": -2.18, "hwei": -2.45, "katarina": -2.48, "vladimir": -2.61, "akshan": -2.95, "xerath": -4.49]
        case "velkoz": return ["caitlyn": 5.49, "jinx": 4.34, "yunara": 4.23, "ezreal": 3.91, "lucian": 3.86, "irelia": 3.73, "aphelios": 3.71, "corki": 3.14, "renata": 3.04, "syndra": 3.04, "varus": 3.00, "ashe": 2.94, "shaco": 2.88, "rakan": 2.63, "sylas": 2.55, "galio": 2.44, "draven": 2.43, "xayah": 2.33, "ryze": 2.17, "twitch": 2.16, "morgana": 2.08, "smolder": 2.08, "missfortune": 2.07, "orianna": 1.92, "mel": 1.90, "swain": 1.90, "tahmkench": 1.84, "jhin": 1.84, "vex": 1.79, "kalista": 1.78, "taliyah": 1.77, "kogmaw": 1.74, "talon": 1.73, "vayne": 1.71, "seraphine": 1.70, "lulu": 1.63, "zeri": 1.58, "pantheon": 1.54, "brand": 1.53, "veigar": 1.51, "aurelionsol": 1.51, "viktor": 1.50, "poppy": 1.43, "samira": 1.42, "kaisa": 1.39, "sivir": 1.23, "cassiopeia": 1.09, "hwei": 1.08, "akali": 1.08, "thresh": 1.04, "maokai": 0.98, "kayle": 0.89, "senna": 0.86, "alistar": 0.81, "rell": 0.77, "annie": 0.77, "braum": 0.68, "malphite": 0.67, "azir": 0.60, "zed": 0.59, "leona": 0.56, "lux": 0.55, "twistedfate": 0.43, "yone": 0.38, "riven": 0.38, "locke": 0.33, "sion": 0.31, "ziggs": 0.29, "ahri": 0.28, "lissandra": 0.27, "diana": 0.21, "milio": 0.18, "malzahar": 0.09, "qiyana": 0.03, "nilah": 0.02, "kassadin": 0.01, "zyra": -0.07, "shen": -0.09, "soraka": -0.10, "camille": -0.14, "anivia": -0.19, "zilean": -0.21, "naafiri": -0.35, "vladimir": -0.37, "taric": -0.39, "xerath": -0.46, "tristana": -0.61, "nautilus": -0.65, "aurora": -0.66, "bard": -0.70, "nami": -0.76, "amumu": -0.77, "janna": -0.91, "elise": -0.97, "leblanc": -1.02, "neeko": -1.10, "sona": -1.16, "karma": -1.18, "pyke": -1.27, "yuumi": -1.38, "yasuo": -1.42, "blitzcrank": -2.20, "akshan": -2.68, "katarina": -2.80, "ekko": -2.91, "fizz": -3.19, "zoe": -4.33]
        case "vex": return ["leblanc": 4.87, "ezreal": 4.43, "yone": 4.42, "sylas": 4.00, "tristana": 3.74, "akali": 3.67, "riven": 3.15, "yasuo": 2.90, "akshan": 1.99, "irelia": 1.95, "fizz": 1.75, "azir": 1.73, "naafiri": 1.65, "talon": 1.09, "zed": 1.05, "qiyana": 1.04, "aurelionsol": 1.00, "smolder": 0.77, "galio": 0.76, "diana": 0.74, "taliyah": 0.52, "malphite": 0.50, "twistedfate": 0.46, "orianna": 0.32, "aurora": 0.30, "katarina": 0.18, "kassadin": 0.07, "zoe": 0.06, "ahri": -0.27, "kayle": -0.53, "sion": -0.69, "viktor": -0.70, "ziggs": -0.70, "veigar": -0.73, "ryze": -0.76, "ekko": -0.89, "pantheon": -0.98, "lissandra": -1.02, "malzahar": -1.05, "mel": -1.05, "locke": -1.10, "cassiopeia": -1.46, "annie": -1.74, "velkoz": -1.79, "syndra": -1.97, "xerath": -2.13, "brand": -2.27, "lux": -2.49, "vladimir": -2.51, "hwei": -2.72, "anivia": -2.84, "swain": -3.47]
        case "vi": return ["locke": 4.03, "fiddlesticks": 2.16, "jayce": 1.93, "nidalee": 1.84, "malphite": 1.82, "rengar": 1.71, "skarner": 1.31, "darius": 1.17, "trundle": 1.09, "udyr": 1.00, "quinn": 0.98, "zed": 0.97, "leesin": 0.87, "ekko": 0.86, "sylas": 0.82, "ambessa": 0.82, "naafiri": 0.78, "jarvaniv": 0.45, "sejuani": 0.43, "shaco": 0.39, "pantheon": 0.32, "masteryi": 0.21, "belveth": 0.17, "zyra": 0.14, "rammus": 0.07, "graves": 0.04, "warwick": -0.01, "sion": -0.07, "kayn": -0.08, "teemo": -0.14, "zac": -0.17, "gragas": -0.22, "nocturne": -0.33, "xinzhao": -0.36, "qiyana": -0.38, "reksai": -0.40, "kindred": -0.41, "diana": -0.47, "drmundo": -0.47, "evelynn": -0.48, "nunu": -0.58, "talon": -0.61, "khazix": -0.80, "chogath": -0.82, "lillia": -0.83, "amumu": -0.96, "karthus": -0.98, "jax": -1.13, "ivern": -1.14, "maokai": -1.32, "taliyah": -1.46, "gwen": -1.52, "shyvana": -1.52, "fizz": -1.58, "hecarim": -1.59, "zaahen": -1.83, "viego": -2.09, "elise": -2.14, "briar": -2.19, "volibear": -2.54, "aatrox": -2.79, "wukong": -3.68]
        case "viego": return ["diana": 3.56, "jayce": 2.97, "sylas": 2.89, "xinzhao": 2.79, "jarvaniv": 2.50, "zed": 2.44, "pantheon": 2.34, "quinn": 2.26, "vi": 2.09, "locke": 1.61, "trundle": 1.30, "qiyana": 1.11, "shaco": 1.02, "ambessa": 0.90, "masteryi": 0.81, "graves": 0.67, "skarner": 0.64, "jax": 0.57, "nunu": 0.52, "udyr": 0.51, "taliyah": 0.32, "fizz": 0.23, "leesin": 0.19, "nocturne": 0.16, "kayn": 0.09, "khazix": -0.05, "lillia": -0.06, "rengar": -0.07, "briar": -0.14, "volibear": -0.14, "gwen": -0.29, "shyvana": -0.38, "hecarim": -0.52, "naafiri": -0.56, "drmundo": -0.67, "maokai": -0.69, "kindred": -0.74, "darius": -0.80, "chogath": -0.85, "belveth": -0.86, "malphite": -0.86, "zyra": -0.93, "reksai": -1.04, "fiddlesticks": -1.10, "evelynn": -1.17, "zac": -1.21, "rammus": -1.23, "ekko": -1.26, "wukong": -1.28, "sion": -1.28, "warwick": -1.33, "elise": -1.38, "talon": -1.39, "ivern": -1.78, "gragas": -1.84, "zaahen": -1.85, "karthus": -2.09, "amumu": -2.25, "teemo": -2.25, "aatrox": -2.35, "sejuani": -2.48, "nidalee": -3.26]
        case "viktor": return ["ezreal": 4.94, "sivir": 3.76, "caitlyn": 3.65, "xayah": 3.34, "missfortune": 3.31, "malphite": 3.24, "yunara": 3.08, "yasuo": 2.87, "aphelios": 2.51, "lucian": 2.48, "jinx": 2.48, "kaisa": 2.23, "draven": 2.06, "cassiopeia": 2.04, "tristana": 1.93, "lissandra": 1.92, "ryze": 1.84, "pantheon": 1.63, "smolder": 1.53, "samira": 1.47, "galio": 1.39, "ashe": 1.35, "malzahar": 1.29, "naafiri": 1.26, "azir": 1.19, "nilah": 1.14, "akshan": 1.00, "varus": 0.94, "qiyana": 0.93, "vayne": 0.87, "mel": 0.78, "twistedfate": 0.74, "vex": 0.70, "taliyah": 0.60, "zeri": 0.57, "irelia": 0.48, "zed": 0.47, "kayle": 0.46, "ziggs": 0.29, "vladimir": 0.23, "jhin": 0.00, "twitch": -0.12, "corki": -0.13, "ahri": -0.20, "sion": -0.21, "yone": -0.28, "sylas": -0.30, "orianna": -0.36, "kogmaw": -0.45, "annie": -0.49, "leblanc": -0.59, "riven": -0.66, "swain": -0.96, "zoe": -1.05, "syndra": -1.11, "aurelionsol": -1.12, "katarina": -1.14, "diana": -1.22, "locke": -1.33, "hwei": -1.44, "kassadin": -1.44, "velkoz": -1.50, "aurora": -1.54, "kalista": -1.87, "veigar": -2.12, "anivia": -2.19, "brand": -2.21, "lux": -2.36, "talon": -2.69, "ekko": -2.78, "fizz": -2.84, "akali": -3.18, "xerath": -3.94]
        case "vladimir": return ["ezreal": 5.18, "katarina": 4.03, "yasuo": 3.94, "yone": 3.55, "veigar": 2.61, "vex": 2.51, "olaf": 2.35, "ryze": 1.97, "ziggs": 1.94, "vayne": 1.56, "fizz": 1.56, "ksante": 1.44, "smolder": 1.38, "jayce": 1.33, "irelia": 1.26, "leblanc": 1.24, "taliyah": 1.18, "gwen": 1.14, "akshan": 1.12, "rumble": 0.93, "wukong": 0.84, "zed": 0.80, "jax": 0.78, "kayle": 0.69, "maokai": 0.63, "ahri": 0.55, "talon": 0.53, "poppy": 0.53, "locke": 0.49, "naafiri": 0.42, "velkoz": 0.37, "syndra": 0.37, "heimerdinger": 0.22, "renekton": 0.21, "akali": 0.21, "teemo": 0.05, "mordekaiser": 0.02, "orianna": -0.06, "quinn": -0.07, "volibear": -0.08, "cassiopeia": -0.08, "warwick": -0.09, "twistedfate": -0.13, "diana": -0.15, "xerath": -0.15, "tristana": -0.15, "lux": -0.16, "gragas": -0.17, "sett": -0.20, "viktor": -0.23, "gnar": -0.24, "lissandra": -0.26, "tryndamere": -0.29, "azir": -0.32, "drmundo": -0.39, "gangplank": -0.47, "sylas": -0.49, "darius": -0.52, "illaoi": -0.55, "malphite": -0.56, "mel": -0.64, "aatrox": -0.65, "zaahen": -0.65, "kled": -0.66, "brand": -0.72, "kassadin": -0.81, "ambessa": -0.87, "singed": -0.87, "trundle": -0.87, "tahmkench": -0.88, "fiora": -0.90, "qiyana": -1.02, "pantheon": -1.08, "zoe": -1.10, "kennen": -1.17, "urgot": -1.20, "riven": -1.30, "chogath": -1.40, "garen": -1.43, "ornn": -1.66, "swain": -1.72, "shen": -1.77, "ekko": -1.85, "hwei": -1.88, "aurora": -1.90, "aurelionsol": -2.14, "anivia": -2.19, "sion": -2.49, "galio": -2.50, "camille": -2.50, "annie": -2.52, "yorick": -2.82, "nasus": -5.65, "malzahar": -5.75]
        case "volibear": return ["yasuo": 3.28, "yorick": 3.10, "vi": 2.54, "diana": 2.46, "leesin": 2.33, "xinzhao": 2.31, "kayn": 2.06, "tahmkench": 1.86, "irelia": 1.79, "olaf": 1.77, "hecarim": 1.56, "malzahar": 1.53, "yone": 1.48, "zaahen": 1.48, "trundle": 1.28, "briar": 1.18, "ambessa": 1.18, "darius": 1.14, "poppy": 1.10, "tryndamere": 0.94, "garen": 0.92, "nasus": 0.88, "riven": 0.82, "akali": 0.82, "evelynn": 0.82, "fiddlesticks": 0.81, "camille": 0.74, "zyra": 0.73, "aatrox": 0.72, "elise": 0.70, "warwick": 0.62, "zac": 0.59, "sylas": 0.56, "jarvaniv": 0.42, "kindred": 0.41, "shaco": 0.40, "sett": 0.37, "belveth": 0.36, "singed": 0.32, "rumble": 0.28, "gragas": 0.26, "reksai": 0.25, "chogath": 0.24, "karthus": 0.22, "locke": 0.17, "skarner": 0.15, "viego": 0.14, "vladimir": 0.08, "zed": 0.08, "masteryi": 0.07, "sion": 0.03, "ivern": 0.03, "mordekaiser": -0.07, "pantheon": -0.12, "sejuani": -0.13, "shyvana": -0.29, "renekton": -0.34, "rammus": -0.41, "rengar": -0.49, "nidalee": -0.52, "nocturne": -0.55, "graves": -0.56, "taliyah": -0.60, "malphite": -0.66, "fiora": -0.66, "amumu": -0.68, "talon": -0.78, "qiyana": -0.81, "lillia": -0.85, "khazix": -0.98, "ksante": -0.99, "nunu": -1.04, "gwen": -1.31, "drmundo": -1.34, "aurora": -1.36, "jayce": -1.41, "ekko": -1.44, "maokai": -1.46, "shen": -1.48, "naafiri": -1.51, "gangplank": -1.68, "quinn": -1.75, "udyr": -1.79, "vayne": -2.03, "teemo": -2.04, "ryze": -2.08, "anivia": -2.09, "urgot": -2.25, "heimerdinger": -2.32, "ornn": -2.49, "illaoi": -2.69, "swain": -2.77, "lissandra": -2.83, "kayle": -2.88, "gnar": -2.91, "kled": -3.14, "wukong": -3.51, "kennen": -4.06, "jax": -5.35]
        case "warwick": return ["rengar": 4.25, "gwen": 3.15, "ambessa": 3.14, "qiyana": 2.70, "diana": 2.57, "talon": 2.29, "yasuo": 2.26, "yone": 2.17, "camille": 2.09, "yorick": 2.08, "fiora": 2.08, "irelia": 2.05, "zed": 1.96, "malphite": 1.89, "mordekaiser": 1.65, "nocturne": 1.63, "jayce": 1.50, "aatrox": 1.46, "viego": 1.33, "leesin": 1.24, "naafiri": 1.22, "locke": 1.20, "poppy": 1.10, "evelynn": 1.09, "renekton": 0.96, "aurora": 0.92, "ekko": 0.83, "nunu": 0.81, "nasus": 0.76, "masteryi": 0.69, "sett": 0.59, "kayle": 0.55, "drmundo": 0.52, "karthus": 0.51, "rammus": 0.44, "hecarim": 0.43, "fizz": 0.43, "fiddlesticks": 0.41, "sylas": 0.34, "singed": 0.25, "malzahar": 0.22, "tryndamere": 0.21, "ryze": 0.18, "trundle": 0.17, "zyra": 0.11, "vladimir": 0.09, "reksai": 0.07, "zaahen": 0.06, "lissandra": 0.03, "vi": 0.01, "elise": -0.04, "vayne": -0.08, "taliyah": -0.08, "shen": -0.09, "akali": -0.14, "jarvaniv": -0.15, "ornn": -0.16, "gangplank": -0.20, "riven": -0.28, "briar": -0.37, "khazix": -0.38, "rumble": -0.45, "kled": -0.48, "anivia": -0.48, "garen": -0.54, "skarner": -0.57, "volibear": -0.62, "kennen": -0.73, "ksante": -0.75, "xinzhao": -0.81, "amumu": -0.81, "darius": -0.89, "udyr": -0.93, "swain": -0.96, "chogath": -0.99, "nidalee": -1.01, "sejuani": -1.14, "shyvana": -1.16, "olaf": -1.18, "kayn": -1.18, "lillia": -1.20, "sion": -1.22, "wukong": -1.22, "quinn": -1.27, "pantheon": -1.29, "belveth": -1.32, "heimerdinger": -1.40, "tahmkench": -1.52, "gnar": -1.53, "gragas": -1.54, "maokai": -1.99, "urgot": -1.99, "illaoi": -2.13, "graves": -2.16, "ivern": -2.19, "jax": -2.64, "kindred": -2.75, "shaco": -2.92, "zac": -3.30, "teemo": -3.45]
        case "wukong": return ["masteryi": 4.96, "rengar": 4.47, "zed": 4.47, "nocturne": 4.09, "jayce": 4.09, "naafiri": 3.92, "vi": 3.68, "volibear": 3.51, "kayn": 3.25, "yasuo": 3.01, "pantheon": 2.82, "trundle": 2.68, "rammus": 2.60, "sejuani": 2.55, "ambessa": 2.52, "irelia": 2.41, "nasus": 2.32, "qiyana": 2.28, "sylas": 2.25, "talon": 2.25, "kindred": 2.16, "udyr": 2.15, "elise": 2.12, "graves": 2.07, "garen": 1.96, "drmundo": 1.93, "leesin": 1.86, "xinzhao": 1.85, "camille": 1.83, "belveth": 1.62, "diana": 1.57, "jarvaniv": 1.57, "briar": 1.53, "khazix": 1.47, "yone": 1.39, "viego": 1.28, "warwick": 1.22, "tryndamere": 1.22, "shyvana": 1.16, "darius": 1.09, "zac": 1.07, "rumble": 1.03, "olaf": 0.93, "renekton": 0.88, "hecarim": 0.85, "sion": 0.70, "gangplank": 0.66, "vayne": 0.64, "urgot": 0.64, "singed": 0.59, "fiora": 0.33, "reksai": 0.28, "akali": 0.28, "amumu": 0.20, "kennen": 0.20, "quinn": 0.16, "ekko": -0.01, "gnar": -0.05, "fiddlesticks": -0.06, "evelynn": -0.20, "aurora": -0.22, "heimerdinger": -0.23, "skarner": -0.29, "riven": -0.35, "kled": -0.39, "karthus": -0.50, "ksante": -0.51, "shen": -0.57, "illaoi": -0.57, "yorick": -0.59, "jax": -0.65, "maokai": -0.73, "aatrox": -0.74, "gragas": -0.84, "vladimir": -0.84, "ornn": -0.99, "nunu": -1.06, "zyra": -1.09, "shaco": -1.12, "ivern": -1.13, "lillia": -1.15, "sett": -1.17, "nidalee": -1.26, "mordekaiser": -1.34, "gwen": -1.37, "teemo": -1.49, "chogath": -1.69, "kayle": -1.87, "zaahen": -2.23, "taliyah": -2.30, "malphite": -2.60, "tahmkench": -2.72]
        case "xayah": return ["nilah": 3.33, "kaisa": 2.44, "samira": 2.41, "kalista": 2.30, "ezreal": 2.18, "katarina": 1.69, "yasuo": 1.33, "corki": 1.21, "aurelionsol": 1.14, "sivir": 0.94, "lucian": 0.82, "kogmaw": 0.82, "vayne": 0.73, "tristana": 0.62, "aphelios": 0.56, "veigar": 0.41, "twitch": -0.01, "ziggs": -0.08, "draven": -0.21, "varus": -0.22, "caitlyn": -0.32, "jhin": -0.36, "yunara": -0.51, "zeri": -0.54, "syndra": -0.61, "missfortune": -0.62, "jinx": -0.67, "smolder": -0.78, "hwei": -1.02, "xerath": -1.22, "ashe": -1.47, "velkoz": -2.33, "karthus": -2.56, "viktor": -3.34, "mel": -3.62, "swain": -3.88]
        case "xerath": return ["ezreal": 9.79, "azir": 4.85, "veigar": 4.49, "mel": 4.48, "malzahar": 4.36, "orianna": 4.27, "viktor": 3.94, "zed": 3.93, "syndra": 3.81, "caitlyn": 3.75, "yunara": 3.66, "hwei": 3.48, "aphelios": 3.45, "brand": 3.15, "varus": 3.01, "taliyah": 2.80, "irelia": 2.60, "missfortune": 2.55, "twistedfate": 2.40, "annie": 2.32, "ashe": 2.21, "vex": 2.13, "lux": 2.11, "ryze": 1.94, "ziggs": 1.94, "draven": 1.90, "galio": 1.89, "morgana": 1.86, "twitch": 1.86, "jinx": 1.72, "anivia": 1.47, "lissandra": 1.40, "samira": 1.37, "kayle": 1.33, "elise": 1.26, "shaco": 1.25, "xayah": 1.22, "corki": 1.19, "kassadin": 1.08, "seraphine": 1.00, "maokai": 0.96, "jhin": 0.82, "akali": 0.70, "sion": 0.68, "renata": 0.67, "swain": 0.66, "senna": 0.50, "pantheon": 0.50, "cassiopeia": 0.50, "velkoz": 0.46, "sivir": 0.37, "braum": 0.30, "qiyana": 0.28, "malphite": 0.26, "yone": 0.25, "yasuo": 0.20, "lulu": 0.18, "vladimir": 0.15, "ahri": 0.15, "aurora": 0.13, "zyra": -0.00, "sylas": -0.12, "zeri": -0.17, "tristana": -0.20, "leblanc": -0.24, "rakan": -0.26, "alistar": -0.28, "milio": -0.32, "aurelionsol": -0.33, "neeko": -0.45, "pyke": -0.58, "riven": -0.66, "kaisa": -0.83, "naafiri": -0.84, "tahmkench": -0.95, "kalista": -0.96, "rell": -0.99, "camille": -0.99, "poppy": -1.01, "diana": -1.09, "vayne": -1.11, "soraka": -1.16, "kogmaw": -1.21, "zoe": -1.28, "shen": -1.32, "nautilus": -1.36, "lucian": -1.41, "leona": -1.49, "taric": -1.66, "locke": -1.68, "katarina": -1.68, "akshan": -1.87, "sona": -1.89, "talon": -1.95, "blitzcrank": -2.00, "janna": -2.00, "smolder": -2.02, "thresh": -2.05, "amumu": -2.12, "nami": -2.19, "yuumi": -2.29, "ekko": -2.35, "bard": -2.39, "fizz": -2.71, "karma": -3.03, "zilean": -3.21]
        case "xinzhao": return ["rengar": 3.86, "zed": 2.98, "ambessa": 2.34, "jayce": 2.29, "diana": 2.15, "shaco": 1.86, "qiyana": 1.74, "pantheon": 1.65, "aatrox": 1.61, "graves": 1.14, "locke": 1.14, "leesin": 1.03, "rammus": 1.01, "talon": 1.00, "nocturne": 0.89, "hecarim": 0.81, "zyra": 0.81, "warwick": 0.81, "fiddlesticks": 0.78, "belveth": 0.72, "teemo": 0.71, "trundle": 0.52, "quinn": 0.48, "maokai": 0.40, "vi": 0.36, "karthus": 0.26, "zac": 0.24, "nunu": 0.18, "ivern": 0.13, "jarvaniv": 0.11, "masteryi": 0.06, "khazix": 0.03, "reksai": -0.02, "sion": -0.07, "naafiri": -0.11, "zaahen": -0.11, "kindred": -0.14, "elise": -0.22, "shyvana": -0.47, "nidalee": -0.53, "malphite": -0.62, "ekko": -0.64, "taliyah": -0.65, "sylas": -0.73, "darius": -0.88, "chogath": -0.99, "lillia": -1.00, "sejuani": -1.06, "fizz": -1.08, "jax": -1.29, "briar": -1.30, "gragas": -1.37, "udyr": -1.51, "kayn": -1.62, "skarner": -1.85, "wukong": -1.85, "evelynn": -1.86, "drmundo": -2.26, "volibear": -2.31, "amumu": -2.43, "viego": -2.79, "gwen": -2.85]
        case "yasuo": return ["akshan": 5.93, "ezreal": 5.21, "ashe": 4.79, "draven": 4.73, "varus": 3.91, "tristana": 3.65, "heimerdinger": 3.61, "sylas": 3.51, "mel": 3.13, "caitlyn": 3.11, "urgot": 3.05, "aphelios": 3.03, "katarina": 2.94, "diana": 2.86, "locke": 2.69, "gwen": 2.67, "missfortune": 2.65, "twistedfate": 2.65, "twitch": 2.51, "lucian": 2.25, "ziggs": 2.00, "yorick": 2.00, "illaoi": 1.91, "syndra": 1.89, "teemo": 1.83, "jhin": 1.67, "irelia": 1.57, "hwei": 1.55, "naafiri": 1.48, "zoe": 1.44, "velkoz": 1.42, "vayne": 1.39, "fizz": 1.32, "yunara": 1.31, "gnar": 1.30, "lux": 1.23, "ryze": 1.18, "ahri": 1.16, "ksante": 1.09, "talon": 0.98, "kogmaw": 0.88, "smolder": 0.84, "anivia": 0.65, "rumble": 0.64, "jinx": 0.62, "sivir": 0.61, "aatrox": 0.48, "qiyana": 0.44, "akali": 0.30, "kaisa": 0.30, "orianna": 0.29, "leblanc": 0.27, "ekko": 0.27, "shen": 0.23, "ornn": 0.13, "mordekaiser": -0.12, "aurora": -0.13, "jayce": -0.18, "quinn": -0.19, "poppy": -0.19, "xerath": -0.20, "maokai": -0.21, "zed": -0.24, "kled": -0.28, "kennen": -0.32, "trundle": -0.34, "chogath": -0.37, "cassiopeia": -0.49, "brand": -0.53, "drmundo": -0.57, "kassadin": -0.59, "tahmkench": -0.65, "zeri": -0.68, "veigar": -0.80, "kalista": -0.87, "galio": -0.96, "samira": -1.01, "sion": -1.06, "nilah": -1.30, "gragas": -1.33, "xayah": -1.33, "fiora": -1.46, "corki": -1.59, "kayle": -1.85, "malzahar": -1.87, "swain": -1.87, "ambessa": -1.95, "aurelionsol": -2.06, "olaf": -2.20, "warwick": -2.26, "nasus": -2.28, "jax": -2.30, "singed": -2.36, "zaahen": -2.42, "yone": -2.65, "pantheon": -2.71, "sett": -2.74, "gangplank": -2.75, "camille": -2.85, "viktor": -2.87, "vex": -2.90, "tryndamere": -2.92, "wukong": -3.01, "lissandra": -3.13, "riven": -3.24, "volibear": -3.28, "annie": -3.48, "malphite": -3.76, "vladimir": -3.94, "garen": -4.13, "taliyah": -4.47, "renekton": -4.51, "azir": -4.81, "darius": -6.41]
        case "yone": return ["aurelionsol": 7.20, "ezreal": 5.58, "smolder": 4.26, "yorick": 4.14, "rumble": 3.82, "naafiri": 3.81, "sion": 3.60, "ryze": 2.81, "yasuo": 2.65, "kassadin": 2.44, "gwen": 2.29, "qiyana": 2.21, "talon": 2.12, "sylas": 1.83, "veigar": 1.62, "locke": 1.57, "ornn": 1.54, "drmundo": 1.52, "chogath": 1.42, "ksante": 1.40, "kayle": 1.03, "nasus": 1.01, "heimerdinger": 0.95, "azir": 0.89, "diana": 0.88, "poppy": 0.84, "malzahar": 0.81, "trundle": 0.79, "teemo": 0.74, "tristana": 0.71, "orianna": 0.59, "mel": 0.40, "gragas": 0.30, "tahmkench": 0.30, "viktor": 0.28, "ziggs": 0.26, "mordekaiser": 0.25, "zed": 0.19, "ambessa": 0.16, "maokai": 0.04, "ekko": 0.01, "quinn": -0.09, "aatrox": -0.12, "galio": -0.16, "syndra": -0.18, "hwei": -0.18, "vayne": -0.19, "urgot": -0.22, "xerath": -0.25, "velkoz": -0.38, "cassiopeia": -0.39, "akshan": -0.40, "fizz": -0.43, "garen": -0.48, "anivia": -0.57, "malphite": -0.69, "zoe": -0.83, "shen": -0.92, "illaoi": -0.92, "zaahen": -1.03, "taliyah": -1.06, "olaf": -1.11, "gnar": -1.31, "wukong": -1.39, "volibear": -1.48, "singed": -1.54, "swain": -1.58, "kennen": -1.64, "aurora": -1.67, "jayce": -1.69, "sett": -1.70, "pantheon": -1.70, "tryndamere": -1.90, "twistedfate": -2.02, "renekton": -2.04, "warwick": -2.17, "gangplank": -2.23, "akali": -2.26, "irelia": -2.30, "katarina": -2.31, "ahri": -2.58, "brand": -2.59, "camille": -2.62, "leblanc": -2.65, "kled": -2.74, "riven": -2.94, "fiora": -3.01, "lissandra": -3.26, "lux": -3.54, "vladimir": -3.55, "darius": -3.76, "annie": -3.97, "jax": -4.01, "vex": -4.42]
        case "yorick": return ["drmundo": 3.23, "tahmkench": 3.10, "kennen": 3.07, "jayce": 2.84, "vladimir": 2.82, "akali": 1.95, "pantheon": 1.72, "vayne": 1.70, "aurora": 1.59, "sylas": 1.57, "ksante": 1.55, "gragas": 1.51, "gnar": 1.22, "illaoi": 1.06, "mordekaiser": 0.95, "urgot": 0.68, "zaahen": 0.63, "wukong": 0.59, "rumble": 0.54, "chogath": 0.39, "swain": 0.32, "quinn": 0.24, "darius": 0.07, "ryze": 0.06, "singed": -0.02, "ambessa": -0.16, "camille": -0.16, "riven": -0.19, "poppy": -0.34, "nasus": -0.36, "gangplank": -0.40, "olaf": -0.48, "anivia": -0.52, "ornn": -0.63, "tryndamere": -0.70, "malzahar": -0.70, "aatrox": -0.76, "irelia": -0.94, "malphite": -0.97, "kled": -1.13, "garen": -1.20, "sett": -1.33, "jax": -1.33, "lissandra": -1.36, "maokai": -1.46, "renekton": -1.49, "sion": -1.60, "teemo": -1.71, "shen": -1.98, "yasuo": -2.00, "warwick": -2.08, "heimerdinger": -2.35, "volibear": -3.10, "kayle": -3.24, "fiora": -3.35, "gwen": -3.47, "trundle": -3.53, "yone": -4.14]
        case "yunara": return ["kalista": 2.78, "kaisa": 2.30, "ezreal": 2.02, "sivir": 1.83, "nilah": 1.35, "smolder": 1.32, "ashe": 0.55, "xayah": 0.51, "vayne": 0.50, "samira": 0.45, "syndra": 0.19, "lucian": 0.10, "aphelios": 0.03, "jhin": 0.03, "zeri": -0.23, "jinx": -0.82, "missfortune": -0.88, "corki": -1.22, "yasuo": -1.31, "draven": -1.44, "tristana": -1.50, "kogmaw": -1.52, "caitlyn": -1.54, "twitch": -1.62, "katarina": -1.91, "varus": -1.93, "mel": -2.21, "veigar": -2.27, "swain": -2.33, "hwei": -2.74, "viktor": -3.08, "xerath": -3.66, "ziggs": -3.88, "aurelionsol": -3.94, "velkoz": -4.23, "karthus": -4.93]
        case "yuumi": return ["shaco": 4.37, "ashe": 3.99, "morgana": 3.30, "brand": 2.89, "soraka": 2.49, "xerath": 2.29, "zyra": 2.10, "neeko": 2.02, "seraphine": 1.55, "swain": 1.51, "hwei": 1.47, "velkoz": 1.38, "leblanc": 1.33, "zoe": 0.97, "karma": 0.94, "nami": 0.56, "renata": 0.48, "lux": 0.41, "shen": 0.28, "sylas": 0.27, "camille": 0.15, "pantheon": 0.06, "sona": 0.05, "senna": -0.11, "zilean": -0.23, "milio": -0.25, "bard": -0.26, "maokai": -0.37, "lulu": -0.47, "taric": -0.72, "janna": -0.82, "tahmkench": -0.85, "pyke": -1.02, "amumu": -1.79, "blitzcrank": -1.82, "alistar": -1.84, "galio": -1.97, "braum": -2.28, "rell": -2.33, "elise": -2.33, "rakan": -3.14, "poppy": -3.16, "thresh": -3.39, "leona": -4.57, "nautilus": -4.95]
        case "zaahen": return ["nasus": 3.39, "talon": 3.01, "briar": 2.96, "qiyana": 2.80, "leesin": 2.78, "riven": 2.53, "yasuo": 2.42, "irelia": 2.35, "trundle": 2.28, "wukong": 2.23, "rengar": 2.18, "zac": 2.17, "aatrox": 2.16, "jarvaniv": 2.04, "fiddlesticks": 1.95, "amumu": 1.92, "viego": 1.85, "vi": 1.83, "nidalee": 1.64, "mordekaiser": 1.49, "maokai": 1.47, "gwen": 1.45, "nunu": 1.44, "swain": 1.40, "malzahar": 1.39, "pantheon": 1.38, "tahmkench": 1.36, "kayn": 1.25, "hecarim": 1.23, "rumble": 1.20, "diana": 1.19, "shen": 1.17, "sion": 1.14, "sett": 1.14, "locke": 1.10, "yone": 1.03, "fizz": 0.99, "udyr": 0.95, "ksante": 0.95, "jayce": 0.95, "zed": 0.94, "ornn": 0.91, "kled": 0.84, "olaf": 0.79, "quinn": 0.72, "renekton": 0.69, "vladimir": 0.65, "drmundo": 0.64, "kennen": 0.61, "shyvana": 0.45, "ambessa": 0.30, "taliyah": 0.24, "gangplank": 0.19, "malphite": 0.13, "skarner": 0.12, "xinzhao": 0.11, "ekko": 0.06, "ryze": 0.05, "rammus": 0.03, "karthus": 0.00, "warwick": -0.06, "vayne": -0.12, "sylas": -0.12, "anivia": -0.18, "nocturne": -0.23, "ivern": -0.25, "chogath": -0.29, "graves": -0.31, "darius": -0.32, "masteryi": -0.34, "fiora": -0.38, "camille": -0.57, "sejuani": -0.62, "yorick": -0.63, "gnar": -0.66, "tryndamere": -0.74, "naafiri": -0.92, "zyra": -0.95, "garen": -1.00, "illaoi": -1.04, "singed": -1.09, "aurora": -1.12, "lillia": -1.14, "poppy": -1.24, "kindred": -1.31, "jax": -1.33, "reksai": -1.34, "gragas": -1.42, "volibear": -1.48, "heimerdinger": -1.65, "belveth": -1.81, "evelynn": -1.88, "urgot": -1.89, "lissandra": -1.94, "khazix": -2.23, "akali": -2.27, "shaco": -2.34, "kayle": -2.53, "elise": -2.96, "teemo": -5.19]
        case "zac": return ["jayce": 3.55, "warwick": 3.30, "sejuani": 2.64, "skarner": 2.57, "qiyana": 2.54, "drmundo": 2.47, "zyra": 2.13, "sylas": 2.11, "locke": 1.97, "pantheon": 1.96, "belveth": 1.94, "masteryi": 1.78, "teemo": 1.59, "amumu": 1.56, "quinn": 1.48, "rengar": 1.46, "jax": 1.46, "leesin": 1.44, "malphite": 1.30, "rammus": 1.22, "viego": 1.21, "evelynn": 1.19, "fiddlesticks": 1.07, "talon": 0.93, "karthus": 0.87, "naafiri": 0.85, "nidalee": 0.82, "kindred": 0.63, "elise": 0.61, "gwen": 0.57, "trundle": 0.47, "zed": 0.45, "graves": 0.44, "khazix": 0.44, "taliyah": 0.38, "vi": 0.17, "fizz": 0.02, "ivern": -0.02, "ambessa": -0.13, "xinzhao": -0.24, "sion": -0.30, "ekko": -0.47, "darius": -0.47, "nocturne": -0.48, "aatrox": -0.51, "volibear": -0.59, "gragas": -0.64, "shyvana": -0.74, "chogath": -0.89, "udyr": -0.93, "nunu": -0.95, "jarvaniv": -0.99, "wukong": -1.07, "kayn": -1.13, "maokai": -1.21, "shaco": -1.24, "hecarim": -1.39, "briar": -1.44, "diana": -1.75, "reksai": -2.05, "zaahen": -2.17, "lillia": -3.44]
        case "zed": return ["ezreal": 6.79, "taliyah": 4.08, "kassadin": 3.47, "smolder": 2.88, "teemo": 2.40, "galio": 1.90, "ryze": 1.86, "quinn": 1.78, "veigar": 1.67, "sion": 1.66, "jayce": 1.63, "syndra": 1.56, "mel": 1.47, "locke": 1.43, "hwei": 0.97, "anivia": 0.81, "pantheon": 0.79, "aurora": 0.77, "lissandra": 0.46, "ahri": 0.45, "aurelionsol": 0.43, "leblanc": 0.40, "jax": 0.29, "azir": 0.28, "yasuo": 0.24, "brand": 0.23, "nunu": 0.08, "akali": 0.06, "orianna": 0.02, "tristana": 0.00, "gwen": -0.01, "ziggs": -0.01, "lillia": -0.03, "swain": -0.03, "amumu": -0.06, "volibear": -0.08, "twistedfate": -0.09, "malzahar": -0.10, "cassiopeia": -0.18, "yone": -0.19, "kayn": -0.22, "akshan": -0.42, "annie": -0.43, "zac": -0.45, "viktor": -0.47, "velkoz": -0.59, "vladimir": -0.80, "kayle": -0.86, "aatrox": -0.86, "trundle": -0.92, "fiddlesticks": -0.93, "elise": -0.94, "zaahen": -0.94, "vi": -0.97, "reksai": -1.04, "ambessa": -1.04, "vex": -1.05, "irelia": -1.16, "jarvaniv": -1.21, "shaco": -1.22, "zyra": -1.23, "karthus": -1.23, "fizz": -1.29, "skarner": -1.37, "ivern": -1.38, "sylas": -1.63, "zoe": -1.66, "gragas": -1.72, "talon": -1.85, "hecarim": -1.87, "nocturne": -1.92, "drmundo": -1.93, "warwick": -1.96, "graves": -1.99, "maokai": -2.00, "naafiri": -2.08, "kindred": -2.10, "lux": -2.12, "briar": -2.14, "rammus": -2.18, "evelynn": -2.20, "viego": -2.44, "katarina": -2.44, "qiyana": -2.57, "udyr": -2.64, "diana": -2.77, "malphite": -2.84, "nidalee": -2.95, "xinzhao": -2.98, "leesin": -3.10, "chogath": -3.21, "khazix": -3.23, "belveth": -3.29, "rengar": -3.31, "riven": -3.37, "shyvana": -3.59, "ekko": -3.69, "darius": -3.69, "xerath": -3.93, "sejuani": -4.16, "wukong": -4.47, "masteryi": -4.56]
        case "zeri": return ["ezreal": 4.19, "sivir": 2.78, "missfortune": 2.58, "varus": 1.63, "smolder": 1.25, "kaisa": 1.11, "samira": 1.10, "jhin": 1.05, "ashe": 0.74, "yasuo": 0.68, "xayah": 0.54, "nilah": 0.43, "yunara": 0.23, "xerath": 0.17, "aurelionsol": 0.06, "ziggs": 0.04, "corki": 0.03, "swain": -0.24, "twitch": -0.28, "hwei": -0.36, "aphelios": -0.49, "vayne": -0.51, "viktor": -0.57, "caitlyn": -0.65, "syndra": -0.68, "lucian": -0.75, "jinx": -0.77, "kalista": -0.89, "mel": -0.94, "tristana": -1.53, "kogmaw": -1.57, "velkoz": -1.58, "draven": -2.18, "katarina": -2.20, "karthus": -3.19, "veigar": -3.91]
        case "ziggs": return ["yunara": 3.88, "caitlyn": 2.66, "galio": 2.47, "anivia": 2.40, "irelia": 2.33, "missfortune": 2.24, "ashe": 1.88, "ezreal": 1.60, "aphelios": 1.48, "varus": 1.31, "draven": 1.17, "veigar": 1.11, "lissandra": 0.97, "lucian": 0.89, "samira": 0.85, "syndra": 0.82, "vex": 0.70, "malzahar": 0.62, "leblanc": 0.60, "taliyah": 0.49, "annie": 0.43, "cassiopeia": 0.40, "hwei": 0.31, "aurora": 0.25, "jinx": 0.23, "talon": 0.19, "corki": 0.16, "xayah": 0.08, "jhin": 0.03, "zed": 0.01, "ryze": -0.01, "akshan": -0.01, "zoe": -0.01, "azir": -0.04, "zeri": -0.04, "nilah": -0.07, "orianna": -0.08, "lux": -0.20, "twistedfate": -0.23, "yone": -0.26, "velkoz": -0.29, "viktor": -0.29, "qiyana": -0.33, "sylas": -0.34, "smolder": -0.34, "mel": -0.71, "aurelionsol": -0.82, "kassadin": -0.82, "sivir": -0.88, "tristana": -0.88, "twitch": -1.03, "ekko": -1.17, "fizz": -1.18, "kogmaw": -1.19, "swain": -1.26, "akali": -1.32, "katarina": -1.35, "vayne": -1.37, "kaisa": -1.49, "kalista": -1.62, "karthus": -1.82, "ahri": -1.89, "diana": -1.91, "vladimir": -1.94, "xerath": -1.94, "yasuo": -2.00, "locke": -2.02]
        case "zilean": return ["camille": 3.39, "maokai": 3.23, "xerath": 3.21, "braum": 2.78, "renata": 2.60, "ashe": 2.44, "brand": 2.34, "shen": 2.12, "pantheon": 2.11, "leona": 1.78, "swain": 1.75, "neeko": 1.63, "poppy": 1.43, "rell": 1.36, "blitzcrank": 1.27, "zoe": 1.10, "lux": 0.98, "rakan": 0.97, "taric": 0.85, "leblanc": 0.79, "milio": 0.72, "seraphine": 0.54, "zyra": 0.46, "alistar": 0.44, "tahmkench": 0.39, "nautilus": 0.31, "morgana": 0.26, "yuumi": 0.23, "velkoz": 0.21, "bard": 0.16, "soraka": 0.16, "lulu": 0.09, "karma": -0.03, "amumu": -0.08, "elise": -0.09, "senna": -0.14, "hwei": -0.17, "galio": -0.34, "thresh": -0.46, "janna": -0.46, "pyke": -0.64, "shaco": -1.13, "nami": -1.16, "sona": -1.44, "sylas": -1.96]
        case "zoe": return ["ezreal": 4.74, "velkoz": 4.33, "syndra": 2.31, "seraphine": 2.08, "aurora": 1.92, "akali": 1.86, "pantheon": 1.84, "irelia": 1.78, "orianna": 1.75, "cassiopeia": 1.75, "taliyah": 1.70, "tristana": 1.70, "zed": 1.66, "sylas": 1.57, "xerath": 1.28, "smolder": 1.20, "kayle": 1.11, "vladimir": 1.10, "talon": 1.10, "viktor": 1.05, "senna": 0.99, "fizz": 0.91, "yone": 0.83, "lissandra": 0.82, "malphite": 0.77, "hwei": 0.70, "qiyana": 0.69, "diana": 0.68, "veigar": 0.62, "azir": 0.52, "ahri": 0.31, "anivia": 0.29, "ashe": 0.15, "poppy": 0.10, "janna": 0.10, "ryze": 0.01, "ziggs": 0.01, "riven": -0.00, "aurelionsol": -0.02, "taric": -0.04, "twistedfate": -0.05, "vex": -0.06, "annie": -0.07, "neeko": -0.19, "bard": -0.19, "shaco": -0.30, "brand": -0.32, "locke": -0.38, "lux": -0.44, "renata": -0.59, "galio": -0.69, "elise": -0.70, "nami": -0.76, "soraka": -0.80, "zyra": -0.80, "thresh": -0.85, "yuumi": -0.97, "zilean": -1.10, "lulu": -1.22, "naafiri": -1.25, "milio": -1.34, "tahmkench": -1.40, "rell": -1.43, "mel": -1.43, "yasuo": -1.44, "sion": -1.45, "braum": -1.55, "maokai": -1.57, "swain": -1.64, "leblanc": -1.71, "morgana": -1.76, "rakan": -1.96, "blitzcrank": -2.00, "karma": -2.02, "akshan": -2.03, "katarina": -2.28, "leona": -2.31, "ekko": -2.31, "alistar": -2.33, "sona": -2.46, "pyke": -2.71, "kassadin": -3.07, "nautilus": -3.46, "malzahar": -4.06]
        case "zyra": return ["jayce": 6.04, "swain": 4.37, "nidalee": 4.20, "naafiri": 3.53, "camille": 3.30, "ambessa": 2.78, "leesin": 2.63, "graves": 2.41, "renata": 2.36, "brand": 2.32, "briar": 2.16, "qiyana": 2.12, "pantheon": 2.07, "fiddlesticks": 2.03, "ashe": 1.96, "khazix": 1.85, "jarvaniv": 1.82, "quinn": 1.44, "karma": 1.38, "braum": 1.33, "poppy": 1.26, "elise": 1.26, "nocturne": 1.23, "zed": 1.23, "wukong": 1.09, "talon": 1.09, "evelynn": 1.05, "darius": 1.04, "zaahen": 0.95, "viego": 0.93, "sion": 0.90, "locke": 0.85, "lux": 0.81, "zoe": 0.80, "kayn": 0.80, "rell": 0.78, "aatrox": 0.77, "nami": 0.76, "morgana": 0.76, "shaco": 0.76, "hwei": 0.75, "masteryi": 0.73, "malphite": 0.64, "ivern": 0.61, "udyr": 0.55, "fizz": 0.54, "lulu": 0.44, "bard": 0.41, "skarner": 0.35, "jax": 0.35, "neeko": 0.32, "sylas": 0.32, "taliyah": 0.31, "shen": 0.28, "senna": 0.27, "teemo": 0.26, "seraphine": 0.23, "sejuani": 0.09, "kindred": 0.09, "velkoz": 0.07, "xerath": 0.00, "thresh": -0.04, "pyke": -0.05, "karthus": -0.05, "hecarim": -0.09, "warwick": -0.11, "vi": -0.14, "trundle": -0.16, "gragas": -0.18, "lillia": -0.19, "janna": -0.26, "maokai": -0.29, "milio": -0.31, "ekko": -0.31, "nunu": -0.41, "belveth": -0.45, "zilean": -0.46, "rakan": -0.47, "amumu": -0.50, "rengar": -0.55, "chogath": -0.58, "reksai": -0.64, "galio": -0.71, "volibear": -0.73, "sona": -0.80, "xinzhao": -0.81, "leblanc": -0.83, "drmundo": -0.83, "taric": -0.86, "alistar": -1.06, "blitzcrank": -1.09, "soraka": -1.48, "rammus": -1.53, "nautilus": -1.56, "tahmkench": -1.66, "leona": -1.76, "gwen": -1.97, "yuumi": -2.10, "zac": -2.13, "shyvana": -2.22, "diana": -2.72]
        default: return [:]
        }
    }
}

// MARK: - GameDataL10n
enum GameDataL10n {
    private static func norm(_ s: String) -> String {
        s.precomposedStringWithCanonicalMapping
            .replacingOccurrences(of: " ", with: "")
            .replacingOccurrences(of: "'", with: "")
            .replacingOccurrences(of: "’", with: "")
            .replacingOccurrences(of: "·", with: "")
            .replacingOccurrences(of: "-", with: "")
            .replacingOccurrences(of: ".", with: "")
            .lowercased()
    }

    static func championName(id: String, ko: String, en: String, lang: AppLanguage = .current) -> String {
        switch lang {
        case .ko: return ko
        case .en: return championEn(id) ?? en
        case .zhHans: return championZhName(id) ?? en
        }
    }

    static func matchesChinese(championID: String, query: String) -> Bool {
        let q = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !q.isEmpty else { return false }
        if let n = championZhName(championID), n.contains(q) { return true }
        if let t = championZhTitle(championID), t.contains(q) { return true }
        return false
    }

    static func championEn(_ id: String) -> String? {
        switch id {
        case "aatrox": return "Aatrox"
        case "ahri": return "Ahri"
        case "akali": return "Akali"
        case "akshan": return "Akshan"
        case "alistar": return "Alistar"
        case "ambessa": return "Ambessa"
        case "amumu": return "Amumu"
        case "anivia": return "Anivia"
        case "annie": return "Annie"
        case "aphelios": return "Aphelios"
        case "ashe": return "Ashe"
        case "aurelionsol": return "Aurelion Sol"
        case "aurora": return "Aurora"
        case "azir": return "Azir"
        case "bard": return "Bard"
        case "belveth": return "Bel'Veth"
        case "blitzcrank": return "Blitzcrank"
        case "brand": return "Brand"
        case "braum": return "Braum"
        case "briar": return "Briar"
        case "caitlyn": return "Caitlyn"
        case "camille": return "Camille"
        case "cassiopeia": return "Cassiopeia"
        case "chogath": return "Cho'Gath"
        case "corki": return "Corki"
        case "darius": return "Darius"
        case "diana": return "Diana"
        case "draven": return "Draven"
        case "drmundo": return "Dr. Mundo"
        case "ekko": return "Ekko"
        case "elise": return "Elise"
        case "evelynn": return "Evelynn"
        case "ezreal": return "Ezreal"
        case "fiddlesticks": return "Fiddlesticks"
        case "fiora": return "Fiora"
        case "fizz": return "Fizz"
        case "galio": return "Galio"
        case "gangplank": return "Gangplank"
        case "garen": return "Garen"
        case "gnar": return "Gnar"
        case "gragas": return "Gragas"
        case "graves": return "Graves"
        case "gwen": return "Gwen"
        case "hecarim": return "Hecarim"
        case "heimerdinger": return "Heimerdinger"
        case "hwei": return "Hwei"
        case "illaoi": return "Illaoi"
        case "irelia": return "Irelia"
        case "ivern": return "Ivern"
        case "janna": return "Janna"
        case "jarvaniv": return "Jarvan IV"
        case "jax": return "Jax"
        case "jayce": return "Jayce"
        case "jhin": return "Jhin"
        case "jinx": return "Jinx"
        case "kaisa": return "Kai'Sa"
        case "kalista": return "Kalista"
        case "karma": return "Karma"
        case "karthus": return "Karthus"
        case "kassadin": return "Kassadin"
        case "katarina": return "Katarina"
        case "kayle": return "Kayle"
        case "kayn": return "Kayn"
        case "kennen": return "Kennen"
        case "khazix": return "Kha'Zix"
        case "kindred": return "Kindred"
        case "kled": return "Kled"
        case "kogmaw": return "Kog'Maw"
        case "ksante": return "K'Sante"
        case "leblanc": return "LeBlanc"
        case "leesin": return "Lee Sin"
        case "leona": return "Leona"
        case "lillia": return "Lillia"
        case "lissandra": return "Lissandra"
        case "locke": return "Locke"
        case "lucian": return "Lucian"
        case "lulu": return "Lulu"
        case "lux": return "Lux"
        case "malphite": return "Malphite"
        case "malzahar": return "Malzahar"
        case "maokai": return "Maokai"
        case "masteryi": return "Master Yi"
        case "mel": return "Mel"
        case "milio": return "Milio"
        case "missfortune": return "Miss Fortune"
        case "mordekaiser": return "Mordekaiser"
        case "morgana": return "Morgana"
        case "naafiri": return "Naafiri"
        case "nami": return "Nami"
        case "nasus": return "Nasus"
        case "nautilus": return "Nautilus"
        case "neeko": return "Neeko"
        case "nidalee": return "Nidalee"
        case "nilah": return "Nilah"
        case "nocturne": return "Nocturne"
        case "nunu": return "Nunu & Willump"
        case "olaf": return "Olaf"
        case "orianna": return "Orianna"
        case "ornn": return "Ornn"
        case "pantheon": return "Pantheon"
        case "poppy": return "Poppy"
        case "pyke": return "Pyke"
        case "qiyana": return "Qiyana"
        case "quinn": return "Quinn"
        case "rakan": return "Rakan"
        case "rammus": return "Rammus"
        case "reksai": return "Rek'Sai"
        case "rell": return "Rell"
        case "renata": return "Renata Glasc"
        case "renekton": return "Renekton"
        case "rengar": return "Rengar"
        case "riven": return "Riven"
        case "rumble": return "Rumble"
        case "ryze": return "Ryze"
        case "samira": return "Samira"
        case "sejuani": return "Sejuani"
        case "senna": return "Senna"
        case "seraphine": return "Seraphine"
        case "sett": return "Sett"
        case "shaco": return "Shaco"
        case "shen": return "Shen"
        case "shyvana": return "Shyvana"
        case "singed": return "Singed"
        case "sion": return "Sion"
        case "sivir": return "Sivir"
        case "skarner": return "Skarner"
        case "smolder": return "Smolder"
        case "sona": return "Sona"
        case "soraka": return "Soraka"
        case "swain": return "Swain"
        case "sylas": return "Sylas"
        case "syndra": return "Syndra"
        case "tahmkench": return "Tahm Kench"
        case "taliyah": return "Taliyah"
        case "talon": return "Talon"
        case "taric": return "Taric"
        case "teemo": return "Teemo"
        case "thresh": return "Thresh"
        case "tristana": return "Tristana"
        case "trundle": return "Trundle"
        case "tryndamere": return "Tryndamere"
        case "twistedfate": return "Twisted Fate"
        case "twitch": return "Twitch"
        case "udyr": return "Udyr"
        case "urgot": return "Urgot"
        case "varus": return "Varus"
        case "vayne": return "Vayne"
        case "veigar": return "Veigar"
        case "velkoz": return "Vel'Koz"
        case "vex": return "Vex"
        case "vi": return "Vi"
        case "viego": return "Viego"
        case "viktor": return "Viktor"
        case "vladimir": return "Vladimir"
        case "volibear": return "Volibear"
        case "warwick": return "Warwick"
        case "wukong": return "Wukong"
        case "xayah": return "Xayah"
        case "xerath": return "Xerath"
        case "xinzhao": return "Xin Zhao"
        case "yasuo": return "Yasuo"
        case "yone": return "Yone"
        case "yorick": return "Yorick"
        case "yunara": return "Yunara"
        case "yuumi": return "Yuumi"
        case "zaahen": return "Zaahen"
        case "zac": return "Zac"
        case "zed": return "Zed"
        case "zeri": return "Zeri"
        case "ziggs": return "Ziggs"
        case "zilean": return "Zilean"
        case "zoe": return "Zoe"
        case "zyra": return "Zyra"
        default: return nil
        }
    }

    static func championZhName(_ id: String) -> String? {
        switch id {
        case "aatrox": return "亚托克斯"
        case "ahri": return "阿狸"
        case "akali": return "阿卡丽"
        case "akshan": return "阿克尚"
        case "alistar": return "阿利斯塔"
        case "ambessa": return "安蓓萨"
        case "amumu": return "阿木木"
        case "anivia": return "艾尼维亚"
        case "annie": return "安妮"
        case "aphelios": return "厄斐琉斯"
        case "ashe": return "艾希"
        case "aurelionsol": return "奥瑞利安·索尔"
        case "aurora": return "阿萝拉"
        case "azir": return "阿兹尔"
        case "bard": return "巴德"
        case "belveth": return "卑尔维斯"
        case "blitzcrank": return "布里茨"
        case "brand": return "布兰德"
        case "braum": return "布隆"
        case "briar": return "贝蕾亚"
        case "caitlyn": return "凯特琳"
        case "camille": return "卡蜜尔"
        case "cassiopeia": return "卡西奥佩娅"
        case "chogath": return "科加斯"
        case "corki": return "库奇"
        case "darius": return "德莱厄斯"
        case "diana": return "黛安娜"
        case "draven": return "德莱文"
        case "drmundo": return "蒙多医生"
        case "ekko": return "艾克"
        case "elise": return "伊莉丝"
        case "evelynn": return "伊芙琳"
        case "ezreal": return "伊泽瑞尔"
        case "fiddlesticks": return "费德提克"
        case "fiora": return "菲奥娜"
        case "fizz": return "菲兹"
        case "galio": return "加里奥"
        case "gangplank": return "普朗克"
        case "garen": return "盖伦"
        case "gnar": return "纳尔"
        case "gragas": return "古拉加斯"
        case "graves": return "格雷福斯"
        case "gwen": return "格温"
        case "hecarim": return "赫卡里姆"
        case "heimerdinger": return "黑默丁格"
        case "hwei": return "彗"
        case "illaoi": return "俄洛伊"
        case "irelia": return "艾瑞莉娅"
        case "ivern": return "艾翁"
        case "janna": return "迦娜"
        case "jarvaniv": return "嘉文四世"
        case "jax": return "贾克斯"
        case "jayce": return "杰斯"
        case "jhin": return "烬"
        case "jinx": return "金克丝"
        case "kaisa": return "卡莎"
        case "kalista": return "卡莉丝塔"
        case "karma": return "卡尔玛"
        case "karthus": return "卡尔萨斯"
        case "kassadin": return "卡萨丁"
        case "katarina": return "卡特琳娜"
        case "kayle": return "凯尔"
        case "kayn": return "凯隐"
        case "kennen": return "凯南"
        case "khazix": return "卡兹克"
        case "kindred": return "千珏"
        case "kled": return "克烈"
        case "kogmaw": return "克格莫"
        case "ksante": return "奎桑提"
        case "leblanc": return "乐芙兰"
        case "leesin": return "李青"
        case "leona": return "蕾欧娜"
        case "lillia": return "莉莉娅"
        case "lissandra": return "丽桑卓"
        case "locke": return "洛克"
        case "lucian": return "卢锡安"
        case "lulu": return "璐璐"
        case "lux": return "拉克丝"
        case "malphite": return "墨菲特"
        case "malzahar": return "玛尔扎哈"
        case "maokai": return "茂凯"
        case "masteryi": return "易"
        case "mel": return "梅尔"
        case "milio": return "米利欧"
        case "missfortune": return "厄运小姐"
        case "mordekaiser": return "莫德凯撒"
        case "morgana": return "莫甘娜"
        case "naafiri": return "纳亚菲利"
        case "nami": return "娜美"
        case "nasus": return "内瑟斯"
        case "nautilus": return "诺提勒斯"
        case "neeko": return "妮蔻"
        case "nidalee": return "奈德丽"
        case "nilah": return "尼菈"
        case "nocturne": return "魔腾"
        case "nunu": return "努努和威朗普"
        case "olaf": return "奥拉夫"
        case "orianna": return "奥莉安娜"
        case "ornn": return "奥恩"
        case "pantheon": return "潘森"
        case "poppy": return "波比"
        case "pyke": return "派克"
        case "qiyana": return "奇亚娜"
        case "quinn": return "奎因"
        case "rakan": return "洛"
        case "rammus": return "拉莫斯"
        case "reksai": return "雷克塞"
        case "rell": return "芮尔"
        case "renata": return "烈娜塔 · 戈拉斯克"
        case "renekton": return "雷克顿"
        case "rengar": return "雷恩加尔"
        case "riven": return "锐雯"
        case "rumble": return "兰博"
        case "ryze": return "瑞兹"
        case "samira": return "莎弥拉"
        case "sejuani": return "瑟庄妮"
        case "senna": return "赛娜"
        case "seraphine": return "萨勒芬妮"
        case "sett": return "瑟提"
        case "shaco": return "萨科"
        case "shen": return "慎"
        case "shyvana": return "希瓦娜"
        case "singed": return "辛吉德"
        case "sion": return "赛恩"
        case "sivir": return "希维尔"
        case "skarner": return "斯卡纳"
        case "smolder": return "斯莫德"
        case "sona": return "娑娜"
        case "soraka": return "索拉卡"
        case "swain": return "斯维因"
        case "sylas": return "塞拉斯"
        case "syndra": return "辛德拉"
        case "tahmkench": return "塔姆"
        case "taliyah": return "塔莉垭"
        case "talon": return "泰隆"
        case "taric": return "塔里克"
        case "teemo": return "提莫"
        case "thresh": return "锤石"
        case "tristana": return "崔丝塔娜"
        case "trundle": return "特朗德尔"
        case "tryndamere": return "泰达米尔"
        case "twistedfate": return "崔斯特"
        case "twitch": return "图奇"
        case "udyr": return "乌迪尔"
        case "urgot": return "厄加特"
        case "varus": return "韦鲁斯"
        case "vayne": return "薇恩"
        case "veigar": return "维迦"
        case "velkoz": return "维克兹"
        case "vex": return "薇古丝"
        case "vi": return "蔚"
        case "viego": return "佛耶戈"
        case "viktor": return "维克托"
        case "vladimir": return "弗拉基米尔"
        case "volibear": return "沃利贝尔"
        case "warwick": return "沃里克"
        case "wukong": return "孙悟空"
        case "xayah": return "霞"
        case "xerath": return "泽拉斯"
        case "xinzhao": return "赵信"
        case "yasuo": return "亚索"
        case "yone": return "永恩"
        case "yorick": return "约里克"
        case "yunara": return "芸阿娜"
        case "yuumi": return "悠米"
        case "zaahen": return "亚恒"
        case "zac": return "扎克"
        case "zed": return "劫"
        case "zeri": return "泽丽"
        case "ziggs": return "吉格斯"
        case "zilean": return "基兰"
        case "zoe": return "佐伊"
        case "zyra": return "婕拉"
        default: return nil
        }
    }

    static func championZhTitle(_ id: String) -> String? {
        switch id {
        case "aatrox": return "暗裔剑魔"
        case "ahri": return "九尾妖狐"
        case "akali": return "离群之刺"
        case "akshan": return "影哨"
        case "alistar": return "牛头酋长"
        case "ambessa": return "铁血狼母"
        case "amumu": return "殇之木乃伊"
        case "anivia": return "冰晶凤凰"
        case "annie": return "黑暗之女"
        case "aphelios": return "残月之肃"
        case "ashe": return "寒冰射手"
        case "aurelionsol": return "铸星龙王"
        case "aurora": return "双界灵兔"
        case "azir": return "沙漠皇帝"
        case "bard": return "星界游神"
        case "belveth": return "虚空女皇"
        case "blitzcrank": return "蒸汽机器人"
        case "brand": return "复仇焰魂"
        case "braum": return "弗雷尔卓德之心"
        case "briar": return "狂厄蔷薇"
        case "caitlyn": return "皮城女警"
        case "camille": return "青钢影"
        case "cassiopeia": return "魔蛇之拥"
        case "chogath": return "虚空恐惧"
        case "corki": return "英勇投弹手"
        case "darius": return "诺克萨斯之手"
        case "diana": return "皎月女神"
        case "draven": return "荣耀行刑官"
        case "drmundo": return "祖安狂人"
        case "ekko": return "时间刺客"
        case "elise": return "蜘蛛女皇"
        case "evelynn": return "痛苦之拥"
        case "ezreal": return "探险家"
        case "fiddlesticks": return "远古恐惧"
        case "fiora": return "无双剑姬"
        case "fizz": return "潮汐海灵"
        case "galio": return "正义巨像"
        case "gangplank": return "海洋之灾"
        case "garen": return "德玛西亚之力"
        case "gnar": return "迷失之牙"
        case "gragas": return "酒桶"
        case "graves": return "法外狂徒"
        case "gwen": return "灵罗娃娃"
        case "hecarim": return "战争之影"
        case "heimerdinger": return "大发明家"
        case "hwei": return "异画师"
        case "illaoi": return "海兽祭司"
        case "irelia": return "刀锋舞者"
        case "ivern": return "翠神"
        case "janna": return "风暴之怒"
        case "jarvaniv": return "德玛西亚皇子"
        case "jax": return "武器大师"
        case "jayce": return "未来守护者"
        case "jhin": return "戏命师"
        case "jinx": return "暴走萝莉"
        case "kaisa": return "虚空之女"
        case "kalista": return "复仇之矛"
        case "karma": return "天启者"
        case "karthus": return "死亡颂唱者"
        case "kassadin": return "虚空行者"
        case "katarina": return "不祥之刃"
        case "kayle": return "正义天使"
        case "kayn": return "影流之镰"
        case "kennen": return "狂暴之心"
        case "khazix": return "虚空掠夺者"
        case "kindred": return "永猎双子"
        case "kled": return "暴怒骑士"
        case "kogmaw": return "深渊巨口"
        case "ksante": return "纳祖芒荣耀"
        case "leblanc": return "诡术妖姬"
        case "leesin": return "盲僧"
        case "leona": return "曙光女神"
        case "lillia": return "含羞蓓蕾"
        case "lissandra": return "冰霜女巫"
        case "locke": return "灰烬驱魔人"
        case "lucian": return "圣枪游侠"
        case "lulu": return "仙灵女巫"
        case "lux": return "光辉女郎"
        case "malphite": return "熔岩巨兽"
        case "malzahar": return "虚空先知"
        case "maokai": return "扭曲树精"
        case "masteryi": return "无极剑圣"
        case "mel": return "流光镜影"
        case "milio": return "明烛"
        case "missfortune": return "赏金猎人"
        case "mordekaiser": return "铁铠冥魂"
        case "morgana": return "堕落天使"
        case "naafiri": return "百裂冥犬"
        case "nami": return "唤潮鲛姬"
        case "nasus": return "沙漠死神"
        case "nautilus": return "深海泰坦"
        case "neeko": return "万花通灵"
        case "nidalee": return "狂野女猎手"
        case "nilah": return "不羁之悦"
        case "nocturne": return "永恒梦魇"
        case "nunu": return "雪原双子"
        case "olaf": return "狂战士"
        case "orianna": return "发条魔灵"
        case "ornn": return "山隐之焰"
        case "pantheon": return "不屈之枪"
        case "poppy": return "圣锤之毅"
        case "pyke": return "血港鬼影"
        case "qiyana": return "元素女皇"
        case "quinn": return "德玛西亚之翼"
        case "rakan": return "幻翎"
        case "rammus": return "披甲龙龟"
        case "reksai": return "虚空遁地兽"
        case "rell": return "镕铁少女"
        case "renata": return "炼金男爵"
        case "renekton": return "荒漠屠夫"
        case "rengar": return "傲之追猎者"
        case "riven": return "放逐之刃"
        case "rumble": return "机械公敌"
        case "ryze": return "符文法师"
        case "samira": return "沙漠玫瑰"
        case "sejuani": return "北地之怒"
        case "senna": return "涤魂圣枪"
        case "seraphine": return "星籁歌姬"
        case "sett": return "腕豪"
        case "shaco": return "恶魔小丑"
        case "shen": return "暮光之眼"
        case "shyvana": return "龙血武姬"
        case "singed": return "炼金术士"
        case "sion": return "亡灵战神"
        case "sivir": return "战争女神"
        case "skarner": return "上古领主"
        case "smolder": return "炽炎雏龙"
        case "sona": return "琴瑟仙女"
        case "soraka": return "众星之子"
        case "swain": return "诺克萨斯统领"
        case "sylas": return "解脱者"
        case "syndra": return "暗黑元首"
        case "tahmkench": return "河流之王"
        case "taliyah": return "岩雀"
        case "talon": return "刀锋之影"
        case "taric": return "瓦洛兰之盾"
        case "teemo": return "迅捷斥候"
        case "thresh": return "魂锁典狱长"
        case "tristana": return "麦林炮手"
        case "trundle": return "巨魔之王"
        case "tryndamere": return "蛮族之王"
        case "twistedfate": return "卡牌大师"
        case "twitch": return "瘟疫之源"
        case "udyr": return "兽灵行者"
        case "urgot": return "无畏战车"
        case "varus": return "惩戒之箭"
        case "vayne": return "暗夜猎手"
        case "veigar": return "邪恶小法师"
        case "velkoz": return "虚空之眼"
        case "vex": return "愁云使者"
        case "vi": return "皮城执法官"
        case "viego": return "破败之王"
        case "viktor": return "奥术先驱"
        case "vladimir": return "猩红收割者"
        case "volibear": return "不灭狂雷"
        case "warwick": return "祖安怒兽"
        case "wukong": return "齐天大圣"
        case "xayah": return "逆羽"
        case "xerath": return "远古巫灵"
        case "xinzhao": return "德邦总管"
        case "yasuo": return "疾风剑豪"
        case "yone": return "封魔剑魂"
        case "yorick": return "牧魂人"
        case "yunara": return "不破之誓"
        case "yuumi": return "魔法猫咪"
        case "zaahen": return "不落魔锋"
        case "zac": return "生化魔人"
        case "zed": return "影流之主"
        case "zeri": return "祖安花火"
        case "ziggs": return "爆破鬼才"
        case "zilean": return "时光守护者"
        case "zoe": return "暮光星灵"
        case "zyra": return "荆棘之兴"
        default: return nil
        }
    }

    static func item(_ koName: String, lang: AppLanguage = .current) -> String {
        guard lang != .ko else { return koName }
        if let pair = itemPair(norm(koName)) { return lang == .en ? pair.0 : pair.1 }
        return koName
    }

    private static func itemPair(_ key: String) -> (String, String)? {
        switch key {
        case "<raritylegendary>가차없는포격</raritylegendary><br><subtitleleft><silver>바다뱀은화500닢</silver></subtitleleft>": return ("<rarityLegendary>Fire at Will</rarityLegendary><br><subtitleLeft><silver>500 Silver Serpents</silver></subtitleLeft>", "<rarityLegendary>随意开火</rarityLegendary><br><subtitleLeft><silver>500银蛇币</silver></subtitleLeft>")
        case "<raritylegendary>사기진작</raritylegendary><br><subtitleleft><silver>바다뱀은화500닢</silver></subtitleleft>": return ("<rarityLegendary>Raise Morale</rarityLegendary><br><subtitleLeft><silver>500 Silver Serpents</silver></subtitleLeft>", "<rarityLegendary>鼓舞士气</rarityLegendary><br><subtitleLeft><silver>500银蛇币</silver></subtitleLeft>")
        case "<raritylegendary>죽음의여신</raritylegendary><br><subtitleleft><silver>바다뱀은화500닢</silver></subtitleleft>": return ("<rarityLegendary>Death's Daughter</rarityLegendary><br><subtitleLeft><silver>500 Silver Serpents</silver></subtitleLeft>", "<rarityLegendary>死亡之女</rarityLegendary><br><subtitleLeft><silver>500银蛇币</silver></subtitleLeft>")
        case "b.f.대검": return ("B. F. Sword", "暴风之剑")
        case "bf대검": return ("B. F. Sword", "暴风之剑")
        case "fc급행열차": return ("FC Limited Express", "最终都市特快")
        case "가고일돌갑옷": return ("Gargoyle Stoneplate", "石像鬼石板甲")
        case "가속의밴들주스": return ("Bandle Juice of Haste", "班德尔急速饮品")
        case "가속의주스": return ("Juice of Haste", "急速饮品")
        case "가시갑옷": return ("Thornmail", "荆棘之甲")
        case "가엔": return ("Guardian Angel", "守护天使")
        case "가차없는포격바다뱀은화500닢": return ("Fire at Will500 Silver Serpents", "随意开火500银蛇币")
        case "갈라진하늘": return ("Sundered Sky", "焚天")
        case "감시하는와드석": return ("Watchful Wardstone", "戒备眼石")
        case "강력순간이동(상단공격로퀘스트보상)": return ("Unleashed Teleport (Top Lane Quest Reward)", "解封的传送 (上路任务奖励)")
        case "강철가시채찍": return ("Ironspike Whip", "铁刺鞭")
        case "강철심장": return ("Heartsteel", "心之钢")
        case "강철어깨보호대": return ("Steel Shoulderguards", "钢铁护肩")
        case "강철의솔라리펜던트": return ("Locket of the Iron Solari", "钢铁烈阳之匣")
        case "강철의영약": return ("Elixir of Iron", "钢铁合剂")
        case "강철인장": return ("Steel Sigil", "钢铁印章")
        case "강철폭풍": return ("Steel Tempest", "斩钢闪")
        case "개척자": return ("Trailblazer", "引路者")
        case "개틀링토끼건": return ("Gatling Bunny-Guns", "机关兔兔枪")
        case "갱플랭크placeholder": return ("Gangplank Placeholder", "普朗克 占位")
        case "거대한히드라": return ("Titanic Hydra", "巨型九头蛇")
        case "거드라": return ("Titanic Hydra", "巨型九头蛇")
        case "거인의허리띠": return ("Giant's Belt", "巨人腰带")
        case "건메탈군화": return ("Gunmetal Greaves", "炮铜胫甲")
        case "검은안개낫": return ("Black Mist Scythe", "黑雾巨镰")
        case "경계": return ("Terminus", "界弓")
        case "경계의와드석": return ("Vigilant Wardstone", "警觉眼石")
        case "고대골렘의영혼": return ("Spirit of the Ancient Golem", "远古魔像之精魄")
        case "고대유물방패": return ("Relic Shield", "圣物之盾")
        case "고대인의의지": return ("Will of the Ancients", "远古意志")
        case "고무의와드석": return ("Stirring Wardstone", "萌动眼石")
        case "고속연사포": return ("Rapid Firecannon", "疾射火炮")
        case "고속토끼속사포": return ("Rapid Rabbit Raindown", "疾速兔降")
        case "고양된저주": return ("Hopped-Up Hex", "跳跃灵体")
        case "고연포": return ("Rapid Firecannon", "疾射火炮")
        case "곡괭이": return ("Pickaxe", "十字镐")
        case "곡궁": return ("Recurve Bow", "反曲之弓")
        case "골드능력치모루교환권": return ("Gold Stat Anvil Voucher", "黄金阶属性锻造器兑换券")
        case "곰의강타": return ("Grizzly Smash", "巨熊重击")
        case "공생형밑창": return ("Symbiotic Soles", "共生鞋鱼")
        case "공허": return ("Void Staff", "虚空之杖")
        case "공허의불길": return ("Void Immolation", "虚空献祭")
        case "공허의지팡이": return ("Void Staff", "虚空之杖")
        case "공허한광휘": return ("Hollow Radiance", "璀璨回响")
        case "과잉성장": return ("Overgrowth", "增生")
        case "과충전": return ("Overcharged", "过载")
        case "과충전ha": return ("OvererchargedHA", "过载 - 嚎哭深渊")
        case "관통탄환": return ("Penetrating Bullets", "穿透型子弹")
        case "광전사의군화": return ("Berserker's Greaves", "狂战士胫甲")
        case "광휘역장": return ("Radiant Field", "耀光力场")
        case "광휘의검": return ("Sheen", "耀光")
        case "광휘의미덕": return ("Radiant Virtue", "辉耀美德")
        case "광휘의특이점": return ("Lucent Singularity", "透光奇点")
        case "구원": return ("Redemption", "救赎")
        case "구인수": return ("Guinsoo's Rageblade", "鬼索的狂暴之刃")
        case "구인수의격노검": return ("Guinsoo's Rageblade", "鬼索的狂暴之刃")
        case "구조물현상금": return ("Structure Bounty", "建筑物赏金")
        case "군단의방패": return ("Aegis of the Legion", "军团圣盾")
        case "굳건한의지의완전한비스킷": return ("Total Biscuit of Everlasting Will", "永续意志夹心饼干")
        case "굶드라": return ("Ravenous Hydra", "贪欲九头蛇")
        case "굶주린히드라": return ("Ravenous Hydra", "贪欲九头蛇")
        case "궁극의히드라": return ("Ultra Hydra", "终极九头蛇")
        case "귀여운발사기": return ("UwU Blaster", "UwU魔爆炮")
        case "귀환": return ("Recall", "回城")
        case "귀환비활성화": return ("Disabled Recall", "禁用回城")
        case "균열": return ("Riftmaker", "裂隙制造者")
        case "균열생성기": return ("Riftmaker", "裂隙制造者")
        case "그림자검": return ("Umbral Glaive", "黯影阔剑")
        case "그림자불꽃": return ("Shadowflame", "影焰")
        case "그치지않는폭풍": return ("Unceasing Cyclone", "不息气旋")
        case "금지된우상": return ("Forbidden Idol", "禁忌雕像")
        case "기괴한가면": return ("Haunting Guise", "幽魂面具")
        case "기동력의장화": return ("Mobility Boots", "疾行之靴")
        case "기사의맹세": return ("Knight's Vow", "骑士之誓")
        case "기회": return ("Opportunity", "禁忌时机")
        case "꽁지깃": return ("Rectrix", "剑翎")
        case "꽃피는새벽의검": return ("Sword of Blossoming Dawn", "花晓之剑")
        case "꿈생성기": return ("Dream Maker", "圆梦使者")
        case "끝없는갈망": return ("Endless Hunger", "无穷饥渴")
        case "끝없는절망": return ("Unending Despair", "无终恨意")
        case "나보리명멸검": return ("Navori Flickerblade", "纳沃利烁刃")
        case "날개달린단검": return ("Winged Dagger", "带翼羽刃")
        case "내셔": return ("Nashor's Tooth", "纳什之牙")
        case "내셔의이빨": return ("Nashor's Tooth", "纳什之牙")
        case "노란색장신구": return ("Yellow Trinket", "黄色饰品")
        case "닌자의신발": return ("Ninja Tabi", "忍者足具")
        case "다용도도구": return ("Multitool", "多功能工具")
        case "다이아몬드창": return ("Diamond-Tipped Spear", "钻头长矛")
        case "단검": return ("Dagger", "短剑")
        case "달빛마법검": return ("Moonflair Spellblade", "月华咒刃")
        case "당근격돌": return ("Carrot Crash", "胡萝卜撞击")
        case "당혹": return ("Perplexity", "困惑")
        case "대자연의힘": return ("Force of Nature", "自然之力")
        case "대천사": return ("Archangel's Staff", "大天使之杖")
        case "대천사의지팡이": return ("Archangel's Staff", "大天使之杖")
        case "대천사의포옹": return ("Seraph's Embrace", "炽天使之拥")
        case "덤불조끼": return ("Bramble Vest", "棘刺背心")
        case "도란의검": return ("Doran's Blade", "多兰之刃")
        case "도란의반지": return ("Doran's Ring", "多兰之戒")
        case "도란의방패": return ("Doran's Shield", "多兰之盾")
        case "도란의투구": return ("Doran's Helm", "多兰之盔")
        case "도란의활": return ("Doran's Bow", "多兰之弓")
        case "도마뱀장로의영혼": return ("Spirit of the Elder Lizard", "蜥蜴长老之精魄")
        case "도미닉": return ("Lord Dominik's Regards", "多米尼克领主的致意")
        case "도미닉경의인사": return ("Lord Dominik's Regards", "多米尼克领主的致意")
        case "도박꾼의칼날": return ("Gambler's Blade", "投机者之刃")
        case "독사의송곳니": return ("Serpent's Fang", "巨蛇之牙")
        case "돌풍": return ("Galeforce", "狂风之力")
        case "동물메아리": return ("Anima Echo", "幻灵回响")
        case "동물의종말": return ("Animapocalypse", "幻灵启示录")
        case "동물지뢰": return ("Ani-Mines", "幻灵地雷")
        case "드락사르의황혼검": return ("Duskblade of Draktharr", "德拉克萨的暮刃")
        case "땅굴채굴기": return ("Tunneler", "掘道钻头")
        case "떠도는폭풍": return ("Wandering Storms", "漂泊风暴")
        case "라바돈": return ("Rabadon's Deathcap", "灭世者的死亡之帽")
        case "라바돈의죽음모자": return ("Rabadon's Deathcap", "灭世者的死亡之帽")
        case "라일라이의수정홀": return ("Rylai's Crystal Scepter", "瑞莱的冰晶节杖")
        case "라코어의방패": return ("Shield of the Rakkor", "拉阔尔之盾")
        case "란두인": return ("Randuin's Omen", "兰顿之兆")
        case "란두인의예언": return ("Randuin's Omen", "兰顿之兆")
        case "레비아탄갑옷": return ("Leviathan", "利维坦之甲")
        case "롱소드": return ("Long Sword", "长剑")
        case "루난의허리케인": return ("Runaan's Hurricane", "卢安娜的飓风")
        case "루덴의메아리": return ("Luden's Echo", "卢登的回声")
        case "루비수정": return ("Ruby Crystal", "红水晶")
        case "루비시야석": return ("Ruby Sightstone", "洞察红宝石")
        case "룬강철어깨갑옷": return ("Runesteel Spaulders", "符钢肩甲")
        case "룬글레이브": return ("Runeglaive", "符文阔剑")
        case "룬나침반": return ("Runic Compass", "符文罗盘")
        case "룬방벽": return ("Runic Bulwark", "符文壁垒")
        case "룬조각기": return ("Runecarver", "符文雕刻者")
        case "리글의랜턴": return ("Wriggle's Lantern", "瑞格之灯")
        case "리안드리": return ("Liandry's Torment", "兰德里的折磨")
        case "리안드리의고뇌": return ("Liandry's Anguish", "兰德里的苦楚")
        case "리안드리의고통": return ("Liandry's Torment", "兰德里的折磨")
        case "리치베인": return ("Lich Bane", "巫妖之祸")
        case "마공학핵mk-1": return ("Hex Core mk-1", "海克斯核心mk-1型")
        case "마공학핵mk-2": return ("Hex Core mk-2", "海克斯核心mk-2型")
        case "마공학핵mk1": return ("Hex Core mk-1", "海克斯核心mk-1型")
        case "마공학핵mk2": return ("Hex Core mk-2", "海克斯核心mk-2型")
        case "마공화살동료": return ("Hexbolt Companion", "海克斯弹丸配枪")
        case "마나무네": return ("Manamune", "魔宗")
        case "마나물약": return ("Mana Potion", "法力药水")
        case "마나의보주": return ("Mana Manipulator", "御魔之器")
        case "마드레드의갈퀴손": return ("Madred's Razors", "麦瑞德之爪")
        case "마드레드의피갈퀴손": return ("Madred's Bloodrazor", "麦瑞德裂血手套")
        case "마법공학교류발전기": return ("Hextech Alternator", "海克斯科技发电机")
        case "마법공학로켓벨트": return ("Hextech Rocketbelt", "海克斯科技火箭腰带")
        case "마법공학리볼버": return ("Hextech Revolver", "海克斯科技左轮枪")
        case "마법공학총검": return ("Hextech Gunblade", "海克斯科技枪刃")
        case "마법광학장치c44": return ("Hexoptics C44", "海克斯镜片 C44")
        case "마법무효화의망토": return ("Null-Magic Mantle", "抗魔斗篷")
        case "마법사의신발": return ("Sorcerer's Shoes", "法师之靴")
        case "마법사의최후": return ("Wit's End", "智慧末刃")
        case "마법의영약": return ("Elixir of Sorcery", "巫术合剂")
        case "만년서리": return ("Everfrost", "永霜")
        case "망각의구": return ("Oblivion Orb", "湮灭宝珠")
        case "망령의두건": return ("Spectre's Cowl", "幽魂斗篷")
        case "망령의영혼": return ("Spirit of the Spectral Wraith", "破碎幽灵之精魄")
        case "망령해적검": return ("Spectral Cutlass", "幽魂弯刀")
        case "망원형개조": return ("Farsight Alteration", "远见改造")
        case "망자의갑옷": return ("Dead Man's Plate", "亡者的板甲")
        case "망토와단검": return ("Cloak and Dagger", "斗篷与短剑")
        case "맨발화학물질분사기": return ("Bearfoot Chem-Dispenser", "熊掌化学喷雾器")
        case "맬모셔스의아귀": return ("Maw of Malmortius", "玛莫提乌斯之噬")
        case "메아리치는박쥐칼날": return ("Echoing Batblades", "回响蝠刃")
        case "메자이의영혼약탈자": return ("Mejai's Soulstealer", "梅贾的窃魂卷")
        case "명석함의아이오니아장화": return ("Ionian Boots of Lucidity", "明朗之靴")
        case "모렐로": return ("Morellonomicon", "莫雷洛秘典")
        case "모렐로노미콘": return ("Morellonomicon", "莫雷洛秘典")
        case "모루교환권": return ("Anvil Voucher", "锻造器兑换券")
        case "몰락한왕의검": return ("Blade of The Ruined King", "破败王者之刃")
        case "몰왕": return ("Blade of The Ruined King", "破败王者之刃")
        case "몰왕검": return ("Blade of The Ruined King", "破败王者之刃")
        case "무덤꽃": return ("Cryptbloom", "蜕生")
        case "무라마나": return ("Muramana", "魔切")
        case "무언의서약": return ("Wordless Promise", "无言承诺")
        case "무장진격": return ("Armored Advance", "装甲战靴")
        case "무한의괴물퇴치기": return ("Neverending Mobstomper", "不休踩弹")
        case "무한의대검": return ("Infinity Edge", "无尽之刃")
        case "미니언해체분석기": return ("Minion Dematerializer", "小兵去质器")
        case "미카엘": return ("Mikael's Blessing", "米凯尔的祝福")
        case "미카엘의도가니": return ("Mikael's Crucible", "米凯尔的坩埚")
        case "미카엘의축복": return ("Mikael's Blessing", "米凯尔的祝福")
        case "민첩성의망토": return ("Cloak of Agility", "灵巧披风")
        case "민첩의영약": return ("Elixir of Agility", "灵巧合剂")
        case "바미의불씨": return ("Bami's Cinder", "斑比的熔渣")
        case "반향": return ("Reverberation", "混响之刃")
        case "발걸음분쇄기": return ("Stridebreaker", "挺进破坏者")
        case "발자국중독장치": return ("Paw Print Poisoner", "爪爪投毒器")
        case "밤의끝자락": return ("Edge of Night", "夜之锋刃")
        case "밤의수확자": return ("Night Harvester", "暗夜收割者")
        case "방출의마법봉": return ("Blasting Wand", "爆裂魔杖")
        case "방탄양말": return ("Anti-tower Socks", "反防御塔袜子")
        case "방패타격": return ("Shield Slam", "盾牌猛击")
        case "밴들유리거울": return ("Bandleglass Mirror", "班德尔玻璃镜")
        case "밴들파이프": return ("Bandlepipes", "班德尔音管")
        case "밴시의장막": return ("Banshee's Veil", "女妖面纱")
        case "번개끈": return ("Lightning Braid", "闪电穗带")
        case "번개막대": return ("Lightning Rod", "闪电杖")
        case "베이가의승천의부적": return ("Veigar's Talisman of Ascension", "维迦的飞升护符")
        case "베인의크로마칼날": return ("Vayne's Chromablades", "薇恩的炫彩刃")
        case "벼락폭풍검": return ("Voltaic Cyclosword", "电震涡流剑")
        case "별빛밤망토": return ("Cloak of Starry Night", "星夜斗篷")
        case "부서진여왕의왕관": return ("Crown of the Shattered Queen", "破碎王后之冕")
        case "부서진팔목보호대": return ("Shattered Armguard", "碎裂的护臂")
        case "부패물약": return ("Corrupting Potion", "腐败药水")
        case "분노의영약": return ("Elixir of Wrath", "愤怒合剂")
        case "분노의칼": return ("Rageknife", "狂怒小刀")
        case "불경한히드라": return ("Profane Hydra", "亵渎九头蛇")
        case "불굴의영약": return ("Elixir of Fortitude", "坚韧合剂")
        case "불귀신": return ("Hamstringer", "断筋者")
        case "불멸의길": return ("Immortal Path", "不朽之路")
        case "불멸의철갑궁": return ("Immortal Shieldbow", "不朽盾弓")
        case "불사대마왕의왕관": return ("Demon King's Crown", "魔王之冕")
        case "불타는향로": return ("Ardent Censer", "炽热香炉")
        case "블랙홀건틀릿": return ("Black Hole Gauntlet", "黑洞护手")
        case "블클": return ("Black Cleaver", "黑色切割者")
        case "비상의월갑": return ("Winged Moonplate", "带翼的月板甲")
        case "비술의검": return ("Sword of the Occult", "神秘之剑")
        case "비전탐지기": return ("Arcane Sweeper", "奥术探测器")
        case "빌지워터해적검": return ("Bilgewater Cutlass", "比尔吉沃特弯刀")
        case "빗발칼날": return ("Hailblade", "冰雹刀刃")
        case "빙하의장막": return ("Glacial Shroud", "冰川护甲")
        case "빛나는티끌": return ("Glowing Mote", "荧尘")
        case "빨간색장신구": return ("Red Trinket", "红色饰品")
        case "사기진작바다뱀은화500닢": return ("Raise Morale500 Silver Serpents", "鼓舞士气500银蛇币")
        case "사냥꾼의마체테": return ("Hunter's Machete", "猎人的宽刃刀")
        case "사라진양피지": return ("Lost Chapter", "遗失的章节")
        case "사슬끈분쇄자": return ("Chainlaced Crushers", "带链碾碎者")
        case "사신의대가": return ("Reaper's Toll", "收割者的过路费")
        case "사자의광명": return ("Light of the Lion", "雄狮之光")
        case "사자의비가": return ("Lioness's Lament", "雌狮之怨")
        case "사중부메랑": return ("Quad-o-rang", "四重回旋刃")
        case "사파이어수정": return ("Sapphire Crystal", "蓝水晶")
        case "살점포식자": return ("Flesheater", "食肉斧剑")
        case "삼위일체": return ("Trinity Force", "三相之力")
        case "상급귀환": return ("Enhanced Recall", "强化回城")
        case "상단공격로퀘스트": return ("Top Lane Quest", "上路任务")
        case "상단공격로퀘스트보상": return ("Top Lane Quest Reward", "上路任务奖励")
        case "상어잡이해양기뢰": return ("Anti-Shark Sea Mine", "反鲨海弹")
        case "새끼바람돌이": return ("Gustwalker Hatchling", "风行狐幼体")
        case "새끼이끼쿵쿵이": return ("Mosstomper Seedling", "踏苔蜥幼苗")
        case "새끼화염발톱": return ("Scorchclaw Pup", "焰爪猫幼崽")
        case "새벽심장": return ("Dawncore", "黎明核心")
        case "생명선": return ("Lifeline", "救生索")
        case "생명의샘펜던트": return ("Lifewell Pendant", "生命水井坠饰")
        case "서포터퀘스트": return ("Support Quest", "辅助任务")
        case "서포터퀘스트보상": return ("Support Quest Reward", "辅助任务奖励")
        case "서풍": return ("Zephyr", "灵风")
        case "선체파괴자": return ("Hullbreaker", "破舰者")
        case "선혈포식자": return ("Goredrinker", "渴血战斧")
        case "섭정시해": return ("Regicide", "弑王")
        case "세계의결실": return ("Bounty of Worlds", "异世珍藏")
        case "세계지도집": return ("World Atlas", "云游图鉴")
        case "세릴다": return ("Serylda's Grudge", "赛瑞尔达的怨恨")
        case "세릴다의원한": return ("Serylda's Grudge", "赛瑞尔达的怨恨")
        case "소용돌이장갑": return ("Vortex Glove", "漩涡手套")
        case "속도의장화": return ("Boots of Speed", "速度之靴")
        case "속삭이는머리띠": return ("Whispering Circlet", "耳语头环")
        case "솔라리": return ("Locket of the Iron Solari", "钢铁烈阳之匣")
        case "쇠사슬조끼": return ("Chain Vest", "锁子甲")
        case "쇼진": return ("Spear of Shojin", "朔极之矛")
        case "쇼진의창": return ("Spear of Shojin", "朔极之矛")
        case "수당": return ("Your Cut", "你也有份")
        case "수은장식띠": return ("Quicksilver Sash", "水银饰带")
        case "수정팔보호구": return ("Crystalline Bracer", "晶体护腕")
        case "수정플라스크": return ("Crystalline Flask", "水晶瓶")
        case "수호자": return ("Vanguard", "前卫")
        case "수호자의검": return ("Guardian's Blade", "守护者之刃")
        case "수호자의단검": return ("Guardian's Dirk", "守护者短匕")
        case "수호자의망치": return ("Guardian's Hammer", "守护者战锤")
        case "수호자의보주": return ("Guardian's Orb", "守护者法球")
        case "수호자의부적": return ("Guardian's Amulet", "守护者护符")
        case "수호자의뿔피리": return ("Guardian's Horn", "守护者号角")
        case "수호자의장막": return ("Guardian's Shroud", "守护者法衣")
        case "수호자카탈리스트": return ("Catalyst the Protector", "催化神石")
        case "수호천사": return ("Guardian Angel", "守护天使")
        case "수확의낫": return ("Cull", "萃取")
        case "숙련의영약": return ("Elixir of Skill", "技能合剂")
        case "슈렐리아": return ("Shurelya's Battlesong", "舒瑞娅的战歌")
        case "슈렐리아의군가": return ("Shurelya's Battlesong", "舒瑞娅的战歌")
        case "슈렐리아의몽상": return ("Shurelya's Reverie", "舒瑞娅的狂想曲")
        case "슈세이의마나통": return ("Shushei's Mana Jug", "Shushei的法力壶")
        case "슈퍼메크방어구": return ("Super Mech Armor", "超级士兵 装甲")
        case "슈퍼메크전력장": return ("Super Mech Power Field", "超级士兵 能量场")
        case "스타크의열정": return ("Stark's Fervor", "斯塔克的狂热")
        case "스태틱의검": return ("Statikk Sword", "斯塔缇克之剑")
        case "스태틱의단검": return ("Statikk Shiv", "斯塔缇克电刃")
        case "스테락": return ("Sterak's Gage", "斯特拉克的挑战护手")
        case "스테락의도전": return ("Sterak's Gage", "斯特拉克的挑战护手")
        case "승천의부적": return ("Talisman Of Ascension", "飞升护符")
        case "시야석": return ("Sightstone", "洞察之石")
        case "시야와드": return ("Sight Ward", "侦查守卫")
        case "신기루검": return ("Mirage Blade", "幻境之刃")
        case "신록의장벽": return ("Verdant Barrier", "翠绿屏障")
        case "신발구매불가(패시브이동속도)": return ("No Boots (Passive Move Speed)", "无法购买鞋子（被动移速）")
        case "신발구매불필요(아군밀착)": return ("No Boots Needed (Attached to Ally)", "无需购买鞋子（附身队友）")
        case "신성의검": return ("Sword of the Divine", "神圣之剑")
        case "신성한파괴자": return ("Divine Sunderer", "神圣分离者")
        case "신속의장화": return ("Boots of Swiftness", "轻灵之靴")
        case "신속행진": return ("Swiftmarch", "迅速进军")
        case "실체화장비": return ("Actualizer", "实现器")
        case "실험적마공학판": return ("Experimental Hexplate", "海克斯注力刚壁")
        case "심연의가면": return ("Abyssal Mask", "深渊面具")
        case "심연의홀": return ("Abyssal Scepter", "深渊权杖")
        case "싸움꾼의장갑": return ("Brawler's Gloves", "格斗手套")
        case "쌍둥이가면": return ("Twin Mask", "双生面具")
        case "쌍둥이그림자": return ("Twin Shadows", "双生暗影")
        case "쐐기검": return ("Stinger", "蜂刺")
        case "쓸데없이큰지팡이": return ("Needlessly Large Rod", "无用大棒")
        case "아이오니아장화": return ("Ionian Boots of Lucidity", "明朗之靴")
        case "아트마의심판": return ("Atma's Reckoning", "阿塔玛的清算")
        case "아트마의창": return ("Atma's Impaler", "阿塔玛之戟")
        case "악곡의왕관": return ("Diadem of Songs", "歌之权冠")
        case "악마사냥꾼의화살": return ("Fiendhunter Bolts", "猎魔人弩箭")
        case "악마의마법서": return ("Fiendish Codex", "恶魔法典")
        case "악마의포옹": return ("Demonic Embrace", "恶魔之拥")
        case "악의": return ("Malignance", "残疫")
        case "암흑의인장": return ("Dark Seal", "黑暗封印")
        case "야생의섬광": return ("Feral Flare", "烈焰之炬")
        case "야수화": return ("The Brutalizer", "残暴之力")
        case "야옹야옹": return ("Meow Meow", "喵喵枪")
        case "약간신비한신발": return ("Slightly Magical Footwear", "有点神奇之鞋")
        case "어둠불꽃횃불": return ("Blackfire Torch", "黯炎火炬")
        case "억겁의카탈리스트": return ("Catalyst of Aeons", "万世催化石")
        case "얼어붙은건틀릿": return ("Iceborn Gauntlet", "冰脉护手")
        case "얼어붙은망치": return ("Frozen Mallet", "冰霜之锤")
        case "얼어붙은심장": return ("Frozen Heart", "冰霜之心")
        case "얼음방패": return ("Glacial Buckler", "冰川圆盾")
        case "얼음송곳니": return ("Frostfang", "冰霜之牙")
        case "얼음작렬갑옷": return ("Iceblast Armor", "冰爆护甲")
        case "얼음정수의파편": return ("Shard of True Ice", "极冰碎片")
        case "에그노그": return ("Eggnog", "蛋酒")
        case "에테르환영": return ("Aether Wisp", "以太精魂")
        case "엔트로피의힘": return ("Force Of Entropy", "熵之力")
        case "여신의눈물": return ("Tear of the Goddess", "女神之泪")
        case "역병의보석": return ("Blighting Jewel", "枯萎珠宝")
        case "역병의비수": return ("Malady", "腐蚀之刃")
        case "연인의도탄": return ("Lover's Ricochet", "爱意飞射")
        case "열정의검": return ("Zeal", "狂热")
        case "영겁": return ("Rod of Ages", "时光之杖")
        case "영겁의지팡이": return ("Rod of Ages", "时光之杖")
        case "영원한전진": return ("Forever Forward", "永远前进")
        case "영혼의갑옷": return ("Soul Shroud", "灵魂法衣")
        case "영혼의낫": return ("Spectral Sickle", "幽魂镰刀")
        case "예언자의렌즈": return ("Oracle Lens", "神谕透镜")
        case "예언자의영약": return ("Oracle's Elixir", "先知药剂")
        case "오만": return ("Hubris", "狂妄")
        case "온기가필요한자의도끼": return ("Hearthbound Axe", "缚炉之斧")
        case "완성형마공학핵": return ("Perfect Hex Core", "完美海克斯核心")
        case "완전빙결": return ("Deep Freeze", "深度冻结")
        case "왕귀여운발사기": return ("OwO Blaster", "OwO魔爆炮")
        case "요새파괴자": return ("Bastionbreaker", "破垒者")
        case "요새화": return ("Fortification", "防御工事")
        case "요우무": return ("Youmuu's Ghostblade", "幽梦之灵")
        case "요우무의유령검": return ("Youmuu's Ghostblade", "幽梦之灵")
        case "요정의부적": return ("Faerie Charm", "仙女护符")
        case "용기교환권": return ("Bravery Voucher", "勇敢举动兑换券")
        case "용맹의징표": return ("Emblem of Valor", "英勇纹章")
        case "용암의방패": return ("Shield of Molten Stone", "熔石之盾")
        case "용의심장": return ("Dragonheart", "龙心")
        case "우글렛의마녀모자": return ("Wooglet's Witchcap", "沃格勒特的巫师帽")
        case "우주의추진력": return ("Cosmic Drive", "星界驱驰")
        case "운명의재": return ("Fated Ashes", "命定灰烬")
        case "워모그": return ("Warmog's Armor", "狂徒铠甲")
        case "워모그의갑옷": return ("Warmog's Armor", "狂徒铠甲")
        case "원기회복의구슬": return ("Rejuvenation Bead", "治疗宝珠")
        case "원기회복의완전한비스킷": return ("Total Biscuit of Rejuvenation", "活力夹心饼干")
        case "원칙의원형낫": return ("Axiom Arc", "公理圆弧")
        case "원형질안전벨트": return ("Protoplasm Harness", "原生质护带")
        case "월석": return ("Moonstone Renewer", "月石再生器")
        case "월석재생기": return ("Moonstone Renewer", "月石再生器")
        case "월식": return ("Eclipse", "星蚀")
        case "유령무희": return ("Phantom Dancer", "幻影之舞")
        case "유령배회자": return ("Ghostcrawlers", "鬼蟹")
        case "유미봇": return ("YuumiBot", "悠米无人机")
        case "유미봇_최종_최종": return ("YuumiBot_Final_FINAL", "悠米无人机_最终版_最终最终版")
        case "윤탈야생화살": return ("Yun Tal Wildarrows", "育恩塔尔荒野箭")
        case "은빛여명": return ("Silvermere Dawn", "密银黎明")
        case "음전자망토": return ("Negatron Cloak", "负极斗篷")
        case "음향의물결": return ("Sound Wave", "声波")
        case "이온충격기": return ("Ionic Spark", "离子火花")
        case "이중갑옷": return ("Reinforced Armor", "加固城防")
        case "이중깡충깡충포화": return ("Double Bun-Bun Barrage", "双重兔兔弹幕")
        case "인도의저주": return ("Guiding Hex", "附灵飞弹")
        case "인피": return ("Infinity Edge", "无尽之刃")
        case "일라이자의기적": return ("Eleisa's Miracle", "艾莉莎的奇迹")
        case "잉걸불칼": return ("Emberknife", "灰烬小刀")
        case "자객의발톱": return ("Prowler's Claw", "暗行者之爪")
        case "자르반1세의": return ("Jarvan I's", "嘉文一世之靴")
        case "자자크의세계가시": return ("Zaz'Zak's Realmspike", "扎兹沙克的溃口")
        case "작은파티선물": return ("Small Party Favor", "小型派对礼品")
        case "잔혹행위": return ("Cruelty", "残忍")
        case "잠긴무기슬롯": return ("Locked Weapon Slot", "锁定的武器栏位")
        case "장화": return ("Boots", "鞋子")
        case "저녁갑주": return ("Evenshroud", "薄暮法袍")
        case "저항공성기": return ("Ohmwrecker", "干扰水晶")
        case "적응형투구": return ("Adaptive Helm", "适应性头盔")
        case "전령의눈": return ("Eye of the Herald", "先锋之眼")
        case "전방정찰": return ("Scouting Ahead", "侦察前方")
        case "전설마법사아이템": return ("Legendary Mage Item", "传说级法师装备")
        case "전설서포터아이템": return ("Legendary Support Item", "传说级辅助装备")
        case "전설암살자아이템": return ("Legendary Assassin Item", "传说级刺客装备")
        case "전설원거리딜러아이템": return ("Legendary Marksman Item", "传说级射手装备")
        case "전설전사아이템": return ("Legendary Fighter Item", "传说级战士装备")
        case "전설탱커아이템": return ("Legendary Tank Item", "传说级坦克装备")
        case "전투고양이총알세례": return ("Battle Cat Barrage", "战猫弹幕")
        case "전투토끼석궁": return ("Battle Bunny Crossbow", "战兔十字弩")
        case "절멸자": return ("The Annihilator", "歼灭者")
        case "절정의화살": return ("Noonquiver", "正午箭袋")
        case "점화석": return ("Kindlegem", "燃烧宝石")
        case "정글퀘스트": return ("Jungle Quest", "打野任务")
        case "정글퀘스트보상": return ("Jungle Quest Reward", "打野任务奖励")
        case "정령석": return ("Spirit Stone", "精魄之石")
        case "정령의형상": return ("Spirit Visage", "振奋盔甲")
        case "정수약탈자": return ("Essence Reaver", "夺萃之镰")
        case "정찰병의새총": return ("Scout's Slingshot", "斥候弹弓")
        case "제국의명령": return ("Imperial Mandate", "帝国指令")
        case "제어와드": return ("Control Ward", "控制守卫")
        case "조종의손아귀": return ("Puppeteer", "傀儡操纵器")
        case "조화의성배": return ("Chalice of Harmony", "和谐圣杯")
        case "족쇄할퀴기": return ("Pillory Swipe", "木枷挥击")
        case "존야": return ("Zhonya's Hourglass", "中娅沙漏")
        case "존야의모래시계": return ("Zhonya's Hourglass", "中娅沙漏")
        case "종말의겨울": return ("Fimbulwinter", "末日寒冬")
        case "죄악포식자": return ("Sin Eater", "食罪者")
        case "주문도둑의검": return ("Spellthief's Edge", "窃法之刃")
        case "주문투척자의신발": return ("Spellslinger's Shoes", "灵能使之靴")
        case "주문포식자": return ("Hexdrinker", "海克斯饮魔刀")
        case "죽음불꽃손아귀": return ("Deathfire Grasp", "冥火之拥")
        case "죽음의검": return ("Deathblade", "死亡之刃")
        case "죽음의무도": return ("Death's Dance", "死亡之舞")
        case "죽음의여신바다뱀은화500닢": return ("Death's Daughter500 Silver Serpents", "死亡之女500银蛇币")
        case "중단공격로퀘스트": return ("Mid Lane Quest", "中路任务")
        case "중단공격로퀘스트보상": return ("Mid Lane Quest Reward", "中路任务奖励")
        case "즈롯차원문": return ("Zz'Rot Portal", "兹若特传送门")
        case "증강레벨": return ("Augment Level", "强化符文等级")
        case "증오의사슬": return ("Anathema's Chains", "厌恨锁链")
        case "증폭의고서": return ("Amplifying Tome", "增幅典籍")
        case "지능의영약": return ("Elixir of Brilliance", "智慧合剂")
        case "지배자의피갑옷": return ("Overlord's Bloodmail", "霸王血铠")
        case "지옥불손도끼": return ("Hellfire Hatchet", "恶火小斧")
        case "지크의융합": return ("Zeke's Convergence", "基克的聚合")
        case "지평선의초점": return ("Horizon Focus", "视界专注")
        case "지휘관의깃발": return ("Banner of Command", "号令之旗")
        case "진화한불꽃사격": return ("Evolved Embershot", "进化余烬射击")
        case "질책": return ("Fulmination", "爆鸣")
        case "징수의총": return ("The Collector", "收集者")
        case "징크스의삼중다이너마이트": return ("Jinx's Tri-Namite", "金克丝三连炸")
        case "참수자": return ("Decapitator", "斩首者")
        case "창공의서약": return ("Empyrean Promise", "至高天诺言")
        case "처형인": return ("Executioner's Calling", "死刑宣告")
        case "처형인의대검": return ("Executioner's Calling", "死刑宣告")
        case "천갑옷": return ("Cloth Armor", "布甲")
        case "천상의이의": return ("Celestial Opposition", "星界据守")
        case "체력물약": return ("Health Potion", "生命药水")
        case "체질": return ("Gusto", "嗜好")
        case "촉수후려치기": return ("Tentacle Slam", "触手重击")
        case "최후의도시대중교통": return ("Final City Transit", "最终都市列车")
        case "최후의속삭임": return ("Last Whisper", "最后的轻语")
        case "추가능력치": return ("Stat Bonus", "属性加成")
        case "추적자의팔목보호대": return ("Seeker's Armguard", "探索者的护臂")
        case "축복의성배": return ("Chalice of Blessing", "祝福圣杯")
        case "충전형물약": return ("Refillable Potion", "复用型药水")
        case "칠흑의양날도끼": return ("Black Cleaver", "黑色切割者")
        case "카파주스": return ("Cappa Juice", "帽子饮品")
        case "칼날부메랑": return ("Blade-o-rang", "回旋刃")
        case "칼리스타의칠흑의창": return ("Kalista's Black Spear", "卡莉丝塔的黑色长矛")
        case "캔디콘": return ("Candy Corn", "玉米糖")
        case "케이닉루컨": return ("Kaenic Rookern", "败魔")
        case "콜필드의전투망치": return ("Caulfield's Warhammer", "考尔菲德的战锤")
        case "퀘스트:상단": return ("Quest: Top", "任务：上路")
        case "퀘스트:서포터": return ("Quest: Support", "任务：辅助")
        case "퀘스트:정글": return ("Quest: Jungle", "任务：打野")
        case "퀘스트:중단": return ("Quest: Mid", "任务：中路")
        case "퀘스트:하단": return ("Quest: Bot", "任务：下路")
        case "크라켄": return ("Kraken Slayer", "海妖杀手")
        case "크라켄학살자": return ("Kraken Slayer", "海妖杀手")
        case "키르히아이스의파편": return ("Kircheis Shard", "吉尔菲艾斯碎片")
        case "킨코우십수": return ("Kinkou Jitte", "均衡十手")
        case "타곤산의방벽": return ("Bulwark of the Mountain", "山脉壁垒")
        case "타곤산의방패": return ("Targon's Buckler", "巨神峰圆盾")
        case "타오르는단궁": return ("Searing Shortbow", "炽烈短弓")
        case "탐식의망치": return ("Phage", "净蚀")
        case "탐욕의검": return ("Avarice Blade", "贪婪之刃")
        case "탐욕의군화": return ("Gluttonous Greaves", "暴食胫甲")
        case "탐욕의영약": return ("Elixir of Avarice", "贪财合剂")
        case "탐험가의와드": return ("Explorer's Ward", "探索者守卫")
        case "태양불꽃망토": return ("Sunfire Cape", "日炎斗篷")
        case "태양불꽃망토무더기": return ("Stack of Sunfire Capes", "日炎斗篷之堆叠")
        case "태양불꽃방패": return ("Sunfire Aegis", "日炎圣盾")
        case "태양의썰매": return ("Solstice Sleigh", "摩天雪橇")
        case "터보화공탱크": return ("Turbo Chemtank", "涡轮炼金罐")
        case "토끼뜀": return ("Bunny Hop", "兔子跳")
        case "토끼초강력폭발": return ("Bunny Mega-Blast", "战兔巨爆")
        case "토끼프라임거대석궁": return ("Bunny Prime Ballista", "战兔至尊弩炮")
        case "톱날단검": return ("Serrated Dirk", "锯齿短匕")
        case "투명감지와드": return ("Vision Ward", "真视守卫")
        case "투명와드": return ("Stealth Ward", "侦察守卫")
        case "트포": return ("Trinity Force", "三相之力")
        case "특이체질": return ("Phreakish Gusto", "弗瑞克风格的嗜好")
        case "티.버": return ("T.I.B.B.E.R.S", "提伯斯标准版")
        case "티.버(특.대.형에디션)": return ("T.I.B.B.E.R.S (B.E.E.G Edition)", "提伯斯（顶配版）")
        case "티백": return ("Bag of Tea", "茶袋")
        case "티버": return ("T.I.B.B.E.R.S", "提伯斯标准版")
        case "티버(특대형에디션)": return ("T.I.B.B.E.R.S (B.E.E.G Edition)", "提伯斯（顶配版）")
        case "티아맷": return ("Tiamat", "提亚马特")
        case "파멸의식고서": return ("Rite Of Ruin", "毁坏仪式")
        case "파수꾼의갑옷": return ("Warden's Mail", "守望者铠甲")
        case "파수꾼의눈": return ("Warden's Eye", "典狱官之眼")
        case "파티선물": return ("Party Favor", "派对礼品")
        case "파편검": return ("Shardblade", "碎片之刃")
        case "판금장화": return ("Plated Steelcaps", "铁板靴")
        case "포로간식": return ("Poro-Snax", "魄罗佳肴")
        case "포악한베기": return ("Savage Slice", "无情砍削")
        case "포탑강화": return ("Tower Power-Up", "防御塔威力升温")
        case "포탑방패": return ("Turret Plating", "防御塔镀层")
        case "폭발의구": return ("Detonation Orb", "爆炸之球")
        case "폭발의포옹": return ("Explosive Embrace", "爆破之拥")
        case "폭풍갈퀴": return ("Stormrazor", "岚切")
        case "폭풍쇄도": return ("Stormsurge", "风暴狂涌")
        case "폭풍의건틀릿": return ("Tempest's Gauntlet", "风暴护手")
        case "프로토타입마공학핵": return ("Prototype Hex Core", "海克斯核心原型")
        case "프룸비스의전기도축칼": return ("Prumbis's Electrocarver", "普朗比斯电雕机")
        case "프리즘능력치모루교환권": return ("Prismatic Stat Voucher", "棱彩阶属性锻造器兑换券")
        case "프리즘아이템": return ("Prismatic Item", "棱彩装备")
        case "피바라기": return ("Bloodthirster", "饮血剑")
        case "피의노래": return ("Bloodsong", "血鸣")
        case "필멸자": return ("Mortal Reminder", "凡性的提醒")
        case "필멸자의운명": return ("Mortal Reminder", "凡性的提醒")
        case "핏빛명석함": return ("Crimson Lucidity", "猩红明朗")
        case "핏빛선물": return ("Sanguine Gift", "血色赠礼")
        case "핏빛저주": return ("Bloodletter's Curse", "放血者的诅咒")
        case "핏빛칼날": return ("Sanguine Blade", "血色之刃")
        case "하나된영혼": return ("Synchronized Souls", "灵犀众魂")
        case "하단공격로퀘스트": return ("Bot Lane Quest", "下路任务")
        case "하단공격로퀘스트보상": return ("Bot Lane Quest Reward", "下路任务奖励")
        case "해로윙초승달낫": return ("Harrowing Crescent", "鬼影新月")
        case "해신작쇼": return ("Jak'Sho, The Protean", "千变者贾修")
        case "행운의주사위": return ("Lucky Dice", "幸运骰子")
        case "행운피크": return ("Lucky Pick", "幸运手")
        case "향상된행운의주사위": return ("Enhanced Lucky Dice", "增强版幸运骰子")
        case "허수아비": return ("Scarecrow Effigy", "草间人")
        case "헤르메스의발걸음": return ("Mercury's Treads", "水银之靴")
        case "헤르메스의시미터": return ("Mercurial Scimitar", "水银弯刀")
        case "헬리아의메아리": return ("Echoes of Helia", "海力亚的回响")
        case "현실균열": return ("Reality Fracture", "实界裂缝")
        case "현자의돌": return ("Philosopher's Stone", "贤者之石")
        case "혈마법사의투구": return ("Hemomancer's Helm", "血术师之盔")
        case "혹한의손길": return ("Winter's Approach", "凛冬之临")
        case "화공펑크사슬검": return ("Chempunk Chainsword", "炼金朋克链锯剑")
        case "화염술사의망토": return ("Pyromancer's Cloak", "炎术师的披风")
        case "화이트록의갑옷": return ("Pauldrons of Whiterock", "白岩肩铠")
        case "화학공학부패기": return ("Chemtech Putrifier", "炼金科技纯化器")
        case "활력의밴들주스": return ("Bandle Juice of Vitality", "班德尔活力饮品")
        case "활력의주스": return ("Juice of Vitality", "活力饮品")
        case "활력증진의펜던트": return ("Innervating Locket", "激发之匣")
        case "황금뒤집개": return ("The Golden Spatula", "金铲铲")
        case "황금의심장": return ("Heart of Gold", "黄金之心")
        case "황혼과새벽": return ("Dusk and Dawn", "黄昏与黎明")
        case "황혼의끝자락": return ("Twilight's Edge", "暮色之锋")
        case "회오리칼날": return ("Cyclonic Slicers", "旋风切割器")
        case "휘감는빛": return ("Enveloping Light", "包覆之光")
        case "흐르는물의지팡이": return ("Staff of Flowing Water", "流水法杖")
        case "흑강철발톱": return ("Darksteel Talons", "暗钢利爪")
        case "흑요석검": return ("Obsidian Edge", "黑曜石锋刃")
        case "흑요석양날도끼": return ("Obsidian Cleaver", "黑曜切割者")
        case "흡수의시선": return ("Leeching Leer", "榨血睥睨")
        case "흡혈의낫": return ("Vampiric Scepter", "吸血鬼节杖")
        case "힘의밴들주스": return ("Bandle Juice of Power", "班德尔威能饮品")
        case "힘의영약": return ("Elixir of Force", "原力合剂")
        case "힘의주스": return ("Juice of Power", "威能饮品")
        default: return nil
        }
    }

    static func rune(_ koName: String, lang: AppLanguage = .current) -> String {
        guard lang != .ko else { return koName }
        let key = koName.trimmingCharacters(in: .whitespacesAndNewlines)
        if let hit = runeTranslationPairs.first(where: { $0.0 == key }) {
            return lang == .en ? hit.1 : hit.2
        }
        return runeTree(koName, lang: lang)
    }

    private static func runePair(_ key: String) -> (String, String)? {
        switch key {
        case "감전": return ("Electrocute", "电刑")
        case "과잉성장": return ("Overgrowth", "过度生长")
        case "궁극의사냥꾼": return ("Ultimate Hunter", "终极猎人")
        case "기민한발놀림": return ("Fleet Footwork", "迅捷步法")
        case "기민함": return ("Celerity", "迅捷")
        case "기발": return ("Fleet Footwork", "迅捷步法")
        case "깊은와드": return ("Deep Ward", "深入守卫")
        case "깨달음": return ("Transcendence", "超然")
        case "끈질긴사냥꾼": return ("Relentless Hunter", "无情猎手")
        case "다재다능": return ("Jack Of All Trades", "多面手")
        case "돌발일격": return ("Sudden Impact", "猛然冲击")
        case "마나순환팔찌": return ("Manaflow Band", "法力流系带")
        case "마법공학점멸기": return ("Hextech Flashtraption", "海克斯科技闪现罗网")
        case "마법의신발": return ("Magical Footwear", "神奇之鞋")
        case "물위를걷는자": return ("Waterwalking", "水上行走")
        case "보물사냥꾼": return ("Treasure Hunter", "寻宝猎人")
        case "보호막강타": return ("Shield Bash", "护盾猛击")
        case "봉인풀린주문서": return ("Unsealed Spellbook", "启封的秘籍")
        case "봉풀주": return ("Unsealed Spellbook", "启封的秘籍")
        case "불굴의의지": return ("Unflinching", "坚定")
        case "비스킷배달": return ("Biscuit Delivery", "饼干配送")
        case "비열한한방": return ("Cheap Shot", "恶意中伤")
        case "빙결": return ("Glacial Augment", "冰川增幅")
        case "빙결강화": return ("Glacial Augment", "冰川增幅")
        case "빛의망토": return ("Nimbus Cloak", "灵光披风")
        case "뼈방패": return ("Bone Plating", "骸骨镀层")
        case "사전준비": return ("Conditioning", "调节")
        case "삼중물약": return ("Triple Tonic", "三重补药")
        case "생명의샘": return ("Font of Life", "生命源泉")
        case "생명흡수": return ("Absorb Life", "吸收生命力")
        case "선공": return ("First Strike", "先攻")
        case "선제공격": return ("First Strike", "先攻")
        case "섬뜩한기념품": return ("Grisly Mementos", "可怖纪念品")
        case "소생": return ("Revitalize", "复苏")
        case "수호자": return ("Guardian", "守护者")
        case "승전보": return ("Triumph", "凯旋")
        case "시간왜곡물약": return ("Time Warp Tonic", "时间扭曲补药")
        case "신비로운유성": return ("Arcane Comet", "奥术彗星")
        case "액시옴비전마법사": return ("Axiom Arcanist", "公理秘术")
        case "어둠의수확": return ("Dark Harvest", "黑暗收割")
        case "어수": return ("Dark Harvest", "黑暗收割")
        case "여진": return ("Aftershock", "余震")
        case "우주적통찰력": return ("Cosmic Insight", "星界洞悉")
        case "유성": return ("Arcane Comet", "奥术彗星")
        case "육감": return ("Sixth Sense", "第六感")
        case "재생의바람": return ("Second Wind", "复苏之风")
        case "전설:가속": return ("Legend: Haste", "传说：急速")
        case "전설:민첩함": return ("Legend: Alacrity", "传说：欢欣")
        case "전설:핏빛길": return ("Legend: Bloodline", "传说：血统")
        case "절대집중": return ("Absolute Focus", "绝对专注")
        case "정복자": return ("Conqueror", "征服者")
        case "주문작열": return ("Scorch", "焦灼")
        case "죽음불꽃손길": return ("Deathfire Touch", "冥火之触")
        case "집공": return ("Press the Attack", "强攻")
        case "집중공격": return ("Press the Attack", "强攻")
        case "착취": return ("Grasp of the Undying", "不灭之握")
        case "착취의손아귀": return ("Grasp of the Undying", "不灭之握")
        case "철거": return ("Demolish", "爆破")
        case "체력차극복": return ("Cut Down", "砍倒")
        case "최후의일격": return ("Coup de Grace", "恩赐解脱")
        case "최후의저항": return ("Last Stand", "坚毅不倒")
        case "치명적속도": return ("Lethal Tempo", "致命节奏")
        case "치속": return ("Lethal Tempo", "致命节奏")
        case "침착": return ("Presence of Mind", "气定神闲")
        case "칼날비": return ("Hail of Blades", "丛刃")
        case "콩콩이": return ("Summon Aery", "召唤：艾黎")
        case "콩콩이소환": return ("Summon Aery", "召唤：艾黎")
        case "쾌속접근": return ("Approach Velocity", "行近速率")
        case "폭풍의결집": return ("Gathering Storm", "风暴聚集")
        case "폭풍전사의포효": return ("Stormraider's Surge", "风暴掠袭者的狂涌")
        case "피의맛": return ("Taste of Blood", "血之滋味")
        case "환급": return ("Cash Back", "返现")
        default: return nil
        }
    }

    private static let runeTranslationPairs: [(String, String, String)] = [
            ("액시옴 비전 마법사", "Axiom Arcanist", "公理秘术"),
            ("물 위를 걷는 자", "Waterwalking", "水上行走"),
            ("봉인 풀린 주문서", "Unsealed Spellbook", "启封的秘籍"),
            ("마법공학 점멸기", "Hextech Flashtraption", "海克斯科技闪现罗网"),
            ("시간 왜곡 물약", "Time Warp Tonic", "时间扭曲补药"),
            ("전설: 핏빛 길", "Legend: Bloodline", "传说：血统"),
            ("폭풍전사의 포효", "Stormraider's Surge", "风暴掠袭者的狂涌"),
            ("궁극의 사냥꾼", "Ultimate Hunter", "终极猎人"),
            ("기민한 발놀림", "Fleet Footwork", "迅捷步法"),
            ("끈질긴 사냥꾼", "Relentless Hunter", "无情猎手"),
            ("마나순환 팔찌", "Manaflow Band", "法力流系带"),
            ("비열한 한 방", "Cheap Shot", "恶意中伤"),
            ("섬뜩한 기념품", "Grisly Mementos", "可怖纪念品"),
            ("신비로운 유성", "Arcane Comet", "奥术彗星"),
            ("우주적 통찰력", "Cosmic Insight", "星界洞悉"),
            ("전설: 민첩함", "Legend: Alacrity", "传说：欢欣"),
            ("죽음불꽃 손길", "Deathfire Touch", "冥火之触"),
            ("착취의 손아귀", "Grasp of the Undying", "不灭之握"),
            ("마법의 신발", "Magical Footwear", "神奇之鞋"),
            ("보물 사냥꾼", "Treasure Hunter", "寻宝猎人"),
            ("보호막 강타", "Shield Bash", "护盾猛击"),
            ("불굴의 의지", "Unflinching", "坚定"),
            ("비스킷 배달", "Biscuit Delivery", "饼干配送"),
            ("어둠의 수확", "Dark Harvest", "黑暗收割"),
            ("재생의 바람", "Second Wind", "复苏之风"),
            ("전설: 가속", "Legend: Haste", "传说：急速"),
            ("체력차 극복", "Cut Down", "砍倒"),
            ("최후의 일격", "Coup de Grace", "恩赐解脱"),
            ("최후의 저항", "Last Stand", "坚毅不倒"),
            ("치명적 속도", "Lethal Tempo", "致命节奏"),
            ("콩콩이 소환", "Summon Aery", "召唤：艾黎"),
            ("폭풍의 결집", "Gathering Storm", "风暴聚集"),
            ("깊은 와드", "Deep Ward", "深入守卫"),
            ("돌발 일격", "Sudden Impact", "猛然冲击"),
            ("빙결 강화", "Glacial Augment", "冰川增幅"),
            ("빛의 망토", "Nimbus Cloak", "灵光披风"),
            ("사전 준비", "Conditioning", "调节"),
            ("삼중 물약", "Triple Tonic", "三重补药"),
            ("생명 흡수", "Absorb Life", "吸收生命力"),
            ("생명의 샘", "Font of Life", "生命源泉"),
            ("절대 집중", "Absolute Focus", "绝对专注"),
            ("주문 작열", "Scorch", "焦灼"),
            ("집중 공격", "Press the Attack", "强攻"),
            ("쾌속 접근", "Approach Velocity", "行近速率"),
            ("핵심 빌드", "Primary Tree", "主系符文"),
            ("과잉성장", "Overgrowth", "过度生长"),
            ("다재다능", "Jack Of All Trades", "多面手"),
            ("뼈 방패", "Bone Plating", "骸骨镀层"),
            ("선제공격", "First Strike", "先攻"),
            ("피의 맛", "Taste of Blood", "血之滋味"),
            ("기민함", "Celerity", "迅捷"),
            ("깨달음", "Transcendence", "超然"),
            ("수호자", "Guardian", "守护者"),
            ("승전보", "Triumph", "凯旋"),
            ("정복자", "Conqueror", "征服者"),
            ("칼날비", "Hail of Blades", "丛刃"),
            ("감전", "Electrocute", "电刑"),
            ("결의", "Resolve", "坚决"),
            ("마법", "Sorcery", "巫术"),
            ("소생", "Revitalize", "复苏"),
            ("여진", "Aftershock", "余震"),
            ("영감", "Inspiration", "启迪"),
            ("육감", "Sixth Sense", "第六感"),
            ("정밀", "Precision", "精密"),
            ("지배", "Domination", "主宰"),
            ("철거", "Demolish", "爆破"),
            ("침착", "Presence of Mind", "气定神闲"),
            ("환급", "Cash Back", "返现"),
    ]

    static func runeTree(_ koTree: String, lang: AppLanguage = .current) -> String {
        guard lang != .ko else { return koTree }
        var out = koTree
        for (ko, en, zh) in runeTranslationPairs {
            if out.contains(ko) {
                out = out.replacingOccurrences(of: ko, with: lang == .en ? en : zh)
            }
        }
        return out
    }

    static func spell(_ koName: String, lang: AppLanguage = .current) -> String {
        guard lang != .ko else { return koName }
        if let pair = spellPair(norm(koName)) { return lang == .en ? pair.0 : pair.1 }
        return koName
    }

    private static func spellPair(_ key: String) -> (String, String)? {
        switch key {
        case "tbd및공격강타": return ("Placeholder and Attack-Smite", "占位和攻击惩戒")
        case "강타": return ("Smite", "惩戒")
        case "게임시작후결정": return ("Placeholder", "占位")
        case "결집": return ("Rally", "战争图腾")
        case "고양": return ("Surge", "战意激增")
        case "구축": return ("Fortify", "强化要塞")
        case "도주": return ("Flee", "闪人")
        case "방어막": return ("Barrier", "屏障")
        case "부활": return ("Revive", "重生")
        case "순간이동": return ("Teleport", "传送")
        case "왕을향해!": return ("To the King!", "护驾！")
        case "유체화": return ("Ghost", "幽灵疾步")
        case "점멸": return ("Flash", "闪现")
        case "점화": return ("Ignite", "引燃")
        case "정화": return ("Cleanse", "净化")
        case "진급": return ("Promote", "晋升")
        case "천리안": return ("Clairvoyance", "洞察")
        case "총명": return ("Clarity", "清晰术")
        case "탈진": return ("Exhaust", "虚弱")
        case "텔레포트": return ("Teleport", "传送")
        case "텔포": return ("Teleport", "传送")
        case "포로던지기": return ("Poro Toss", "魄罗投掷")
        case "표식": return ("Mark", "标记")
        case "회복": return ("Heal", "治疗术")
        default: return nil
        }
    }
}

extension Champion {
    func localizedName(_ lang: AppLanguage = .current) -> String {
        GameDataL10n.championName(id: id, ko: name, en: englishName, lang: lang)
    }
}

// MARK: - GameDataL10n General Tips
extension GameDataL10n {
    static func generalTips(championID: String, koFallback: [String], lang: AppLanguage = .current) -> [String] {
        if let triple = generalTipsTriple(championID) {
            switch lang {
            case .ko: return triple.0
            case .en: return triple.1
            case .zhHans: return triple.2
            }
        }
        return koFallback
    }

    private static func generalTipsTriple(_ id: String) -> ([String], [String], [String])? {
        switch id {
        case "aatrox": return (["Q 세 번의 범위를 달리 활용해 스위트스팟을 모두 맞추세요.", "W로 끌어당긴 후 E 대시로 평타 연계해 딜교하세요.", "R로 AD와 치유량을 늘려 한타에서 장시간 생존하세요."], ["Hit all three Q swings on sweet spots for max damage and healing.", "Follow W pull with E dash to chain strong lane trades.", "Pop R for AD and healing to dominate extended teamfights."], ["三次Q挥击都命中甜蜜点以最大化伤害与治疗。", "W拉回后接E突进连招进行换血。", "开启R获得AD与治疗量主导团战。"])
        case "ahri": return (["Q를 앞뒤로 보내 진실 피해를 모두 적용하세요.", "E 매혹 후 W 여우불로 즉시 딜을 집중하세요.", "R 세 번의 대시로 적 후방을 공략해 킬을 확보하세요."], ["Send Q out and back to land true damage on return.", "Charm with E then immediately unload W fox-fires.", "Use all three R dashes to flank and secure kills."], ["Q往返飞行确保真伤全部命中。", "E魅惑后立刻W狐火集火输出。", "用三次R突进绕后收割敌方后排。"])
        case "akali": return (["P 에너지 링을 벗어나 평타를 강화해 추가 피해를 주세요.", "W 장막 안에서 Q로 슬로우를 걸며 안전하게 딜하세요.", "E 표창으로 표식 후 재사용으로 돌진해 암살하세요."], ["Exit P ring to empower auto for bonus damage.", "Q from inside W shroud to slow safely in trades.", "Mark with E shuriken then recast to dash and execute."], ["离开P能量环强化普攻打出额外伤害。", "在W烟幕内Q减速安全换血。", "E飞镖标记后二段突进完成斩杀。"])
        case "akshan": return (["P 세 번째 공격으로 보호막을 얻어 생존하세요.", "Q 부메랑을 왕복시켜 추가 피해를 주세요.", "R로 체력이 낮은 적을 집중 사격해 마무리하세요."], ["Land third P hit on champions for shield in fights.", "Throw Q boomerang to hit going and returning.", "Channel R to execute low-health targets from range."], ["P第三次命中英雄获得护盾提升生存。", "Q回旋镖往返两次打出额外伤害。", "R锁定残血目标集火收割。"])
        case "alistar": return (["Q로 띄운 후 W로 밀어 적을 분리하세요.", "E 스택을 쌓아 평타 기절로 강한 교전을 유도하세요.", "R로 CC를 해제하고 피해를 줄여 탱커 역할을 하세요."], ["Q knock up then immediately W to displace targets.", "Stack E then auto to stun for strong engage trades.", "R to cleanse CC and reduce damage in teamfights."], ["Q击飞后接W推开敌人打断连招。", "叠满E后普攻眩晕发起强势换血。", "R解除控制并减伤在团战中站前排。"])
        case "ambessa": return (["Q 적중 후 Q2 파멸의 일격으로 추가 피해를 주세요.", "W 피해 막은 후 강화 W로 라인전 딜교를 유리하게 가져가세요.", "R로 적 챔피언 억제 후 E 대시로 진입해 한타를 주도하세요."], ["Hit Q then follow with Q2 slam for bonus damage.", "Block damage with W then use empowered W to win trades.", "R suppress the target then E dash in to lead teamfights."], ["Q命中后接Q2造成额外伤害。", "用W格挡伤害后强化W换血占优。", "R压制目标后E突进主导团战。"])
        case "amumu": return (["Q로 적을 끌어당긴 후 W로 저주 피해를 지속하세요.", "E 쿨타임이 짧아지니 평타 맞으며 딜교를 자주 하세요.", "R로 주변 적을 묶은 후 W로 광역 피해를 극대화하세요."], ["Q pull then keep W ticking for percent health damage.", "Trade often since E cooldown drops every time you get hit.", "R entangle the group then W to amplify AoE damage."], ["Q拉人后开W持续百分比伤害。", "E冷却因被攻击缩短，多换血。", "R缠绕后W最大化范围伤害。"])
        case "anivia": return (["Q를 던진 후 폭발로 스턴을 맞춰 E 피해를 두 배로 주세요.", "W로 벽을 세워 적의 이동을 막고 라인전을 제어하세요.", "R을 오래 유지해 지속 피해를 주며 포지셔닝을 유지하세요."], ["Throw Q then detonate for stun to double E damage.", "Place W wall to block paths and control lane.", "Keep R active for sustained damage and safe positioning."], ["Q投掷后引爆晕眩再E双倍伤害。", "W立墙阻挡敌人走位控制对线。", "R持续开启打出稳定伤害并站位。"])
        case "annie": return (["P 4스택 쌓은 후 Q나 W로 기절을 걸어 킬각을 잡으세요.", "E로 보호막과 이동 속도를 얻어 안전하게 라인전을 하세요.", "R로 티버 소환 후 즉시 W로 광역 기절을 유도하세요."], ["Stack P to 4 then stun with Q or W for kill pressure.", "Use E shield and speed to safely farm and trade.", "R summon Tibbers then immediately W for AoE stun."], ["P叠4层后Q或W晕眩抓杀。", "E开盾加速安全对线。", "R召唤提伯斯后立刻W范围晕。"])
        case "aphelios": return (["주 무기 Q를 상황에 맞게 사용하고 W로 무기를 교체하세요.", "세베룸으로 빠르게 이동하며 평타와 Q를 동시에 활용하세요.", "R로 적 챔피언에게 집중 포격 후 주 무기 효과를 적용하세요."], ["Use main-hand Q then W swap weapons as needed.", "Severum lets you move fast while autoing and using Q.", "R blast champions then apply current main-hand effect."], ["主武器Q按需使用，W切换武器。", "用Severum快速移动平A接Q。", "R集火后触发主武器特效。"])
        case "ashe": return (["Q 최대 집중 상태에서 활성화해 공격 속도를 급상승시키고 평타를 연속 공격으로 전환하세요.", "W로 라인에서 견제하며 서리 화살 둔화를 걸어 안전한 딜교를 유도하세요.", "R를 장거리에서 발사해 핵심 적을 기절시키고 한타 진입이나 픽을 만들어내세요."], ["Activate Q at max Focus to spike attack speed and convert autos into flurry attacks.", "Poke with W in lane to apply Frost Shot slows and enable safe trades.", "Fire R from long range to stun priority targets and set up picks or teamfight engages."], ["Q叠满专注后开启，提升攻速并将普攻转为连射模式。", "用W在对线中消耗并附加霜冻箭减速，安全换血。", "远距离R命中关键目标造成眩晕，为团战开团或抓人创造机会。"])
        case "aurelionsol": return (["Q를 적에게 직격 채널링해 보너스 피해를 극대화하고 별가루를 쌓으세요.", "W로 지형을 넘으며 Q를 무쿨로 강화해 정글링과 스킴미시를 빠르게 돌리세요.", "E 블랙홀 중심에 적을 끌어들인 후 R로 광역 기절과 별가루를 확보해 한타를 주도하세요."], ["Channel Q directly on targets to stack bonus damage and collect Stardust.", "Use W to fly over terrain and cast Q with no cooldown for fast clear and skirmishes.", "Pull enemies into E center then drop R for AoE stun and Stardust to win teamfights."], ["Q直击敌人持续引导叠加额外伤害并收集星尘。", "W飞越地形后Q无CD强化，清野和打架节奏更快。", "E黑洞吸住敌人后R砸下造成群体眩晕，积累星尘主导团战。"])
        case "aurora": return (["Q 미사일로 저주를 건 뒤 재시전으로 저주를 끌어와 피해를 집중시키세요.", "W로 은신 진입 후 E로 슬로우를 걸며 평타와 Q를 연계해 교전하세요.", "R로 진입해 광역 슬로우를 건 뒤 영역 내 텔레포트로 위치를 바꿔 후퇴하거나 재진입하세요."], ["Hit Q to curse targets then recast to pull curses back and deal heavy damage.", "Leap in with W for invisibility then follow up with E slow and Q for trades.", "Engage with R to apply AoE slow, then teleport inside the zone to reposition or disengage."], ["Q命中施加诅咒后再次释放拉回诅咒造成高额伤害。", "W跳跃隐身后接E减速，配合Q进行换血拉扯。", "R进场释放群体减速，利用领域传送调整位置或反手脱离。"])
        case "azir": return (["W로 병사를 소환한 뒤 Q로 병사를 이동시켜 광역 피해와 둔화를 적용하세요.", "E로 병사 쪽으로 돌진하며 보호막을 얻고 즉시 새 병사를 준비해 라인전을 유지하세요.", "R 병사 벽을 전진시켜 적을 밀어내고 한타에서 후방을 보호하거나 진형을 붕괴시키세요."], ["Summon soldiers with W then send them with Q to deal AoE damage and slow.", "Dash to a soldier with E to gain shield and instantly ready another for lane sustain.", "Push R soldier wall forward to knock back enemies and peel or disrupt teamfights."], ["W召唤沙兵后Q指挥沙兵移动打出AOE伤害和减速。", "E冲向沙兵获得护盾并立即刷新沙兵，维持对线压制。", "R沙兵墙前冲击退敌人，团战中保护后排或打乱敌方阵型。"])
        case "bard": return (["Q 미사일로 적을 둔화시킨 뒤 벽에 맞춰 기절을 유도해 킬각을 잡으세요.", "W 성소를 미리 설치해 체력 회복과 이동 속도를 확보하며 라인 복귀를 빠르게 하세요.", "R로 핵심 챔피언을 정지시켜 아군이 진입하거나 적의 궁극기를 차단하는 매크로 플레이를 하세요."], ["Fire Q to slow then hit a wall to stun and create kill angles on targets.", "Pre-place W shrines to heal and speed up for faster lane returns and sustain.", "Cast R on key champions to stasis them and enable engages or block enemy ultimates."], ["Q先减速再撞墙触发双人眩晕，创造击杀机会。", "提前放W圣所回血加速，快速回线和维持血量。", "R定住关键目标，为己方进场或打断敌方大招创造条件。"])
        case "belveth": return (["Q로 대시한 뒤 W로 띄우고 E를 채널링해 최저 체력 적을 집중 공략하세요.", "정글에서 대형 몬스터 처치 후 P 중첩을 활용해 빠른 클리어와 이동을 유지하세요.", "R 변신 후 사이드에서 진입해 후방을 공략하고 에픽 몬스터 잔해를 소모하세요."], ["Dash with Q then follow with W knockup into E channel on the lowest-health target.", "Clear jungle camps quickly with P stacks from large monsters to maintain tempo between ganks.", "Transform with R after consuming epic Void coral then flank to dive the backline in fights."], ["用Q突进接W击飞，再用E锁定最低血量敌人进行输出。", "打野时利用P层数快速清野，保持打野节奏和游走频率。", "R变身前优先吞噬史诗虚空珊瑚，团战中侧翼切入后排。"])
        case "blitzcrank": return (["Q로 적을 끌어온 뒤 E로 띄워 W로 평타를 연계하세요.", "라인전에서 Q를 아껴뒀다가 적이 사거리 안에 들어올 때 정확히 던지세요.", "한타에서 R로 보호막을 제거하고 적을 침묵시켜 아군의 진입을 돕습니다."], ["Hook with Q then immediately E to knock up and follow with W for empowered autos.", "Hold Q in lane and only throw when the enemy steps into exact range for a guaranteed grab.", "Pop R in teamfights to strip shields and silence so your team can follow up safely."], ["Q钩中敌人后立刻E击飞，接W加速平A打出爆发。", "对线时保留Q，等敌人进入精准距离再出手保证命中。", "团战中开启R破盾沉默，为队友创造跟进机会。"])
        case "brand": return (["Q를 던져 적을 불태운 뒤 W로 추가 피해를 주고 E로 확산시키세요.", "라인전에서 P 중첩을 3까지 쌓아 킬각을 노리며 마나 회복을 활용하세요.", "한타에서 R을 여러 명에게 튕겨 P를 최대로 쌓아 광역 피해를 극대화하세요."], ["Land Q to apply Blaze then W for bonus damage and spread with E.", "Stack Blaze to 3 in lane for kill pressure while regaining mana on kills.", "Bounce R across multiple targets in fights to max Blaze stacks for AoE burst."], ["Q点燃敌人后接W增伤，再用E扩散火势。", "对线时叠满P三层寻找斩杀线，利用击杀回蓝。", "团战中R多目标弹跳，优先叠满P打出AOE爆发。"])
        case "braum": return (["Q로 적을 둔화시키고 P 중첩을 쌓아 기절을 유도하세요.", "라인전에서 W로 아군에게 이동해 보호막을 제공하며 교전을 유리하게 만드세요.", "한타에서 E로 투사체를 막고 R로 적을 띄워 아군의 진입을 지원하세요."], ["Apply Q slow to stack P Concussive Blows toward a stun.", "Jump with W to an ally in lane to grant resists and win trades.", "Raise E to block projectiles in fights then R to knock up for engages."], ["Q减速叠P层数，争取触发眩晕控制。", "对线用W跳到队友身边提供双抗，占据换血优势。", "团战E举盾挡弹，R开团击飞创造跟进时机。"])
        case "briar": return (["W로 광분 상태에 진입해 Q로 적을 기절시키고 E로 피해를 줄이세요.", "정글에서 P 출혈을 활용해 체력 회복을 극대화하며 빠른 클리어를 유지하세요.", "R로 적을 지정한 뒤 진입해 공포를 걸고 E로 반격을 막으세요."], ["Enter W frenzy then Q stun the target and use E to reduce incoming damage.", "Use P bleed healing in jungle to stay healthy and maintain clear speed.", "Mark with R to fear enemies on arrival then channel E to safely disengage or counter."], ["W进入狂暴后Q眩晕目标，E减伤回血保命。", "打野时靠P流血回血保持血量，维持清野速度。", "R锁定目标后进场恐惧敌人，E蓄力反手或撤退。"])
        case "caitlyn": return (["W로 적을 속박한 뒤 Q나 평타로 헤드샷 피해를 극대화하세요.", "라인에서 W를 부시나 경로에 설치해 이동을 제한하며 Q로 안전 견제하세요.", "한타에서 후방 포지셔닝을 유지하고 R로 장거리 처형을 노리세요."], ["Trap with W then follow up with Q or autos to trigger Headshot damage.", "Place W in bushes or paths to limit movement and poke safely with Q.", "Stay safe in backline and use R for long-range picks during teamfights."], ["用W设陷阱后接Q或平A触发爆头伤害。", "对线时将W放在草丛或路径限制敌人，用Q安全消耗。", "团战中保持后排站位，用R进行远程收割。"])
        case "camille": return (["Q 첫 타 후 지연해 강화 피해를 최대한 주세요.", "E로 벽을 타고 진입한 뒤 W 외곽으로 둔화와 회복을 노리세요.", "R로 적을 고립시켜 사이드에서 1대1 우위를 점하세요."], ["Delay second Q hit to maximize bonus damage from Precision Protocol.", "Hook with E to wall then land W outer cone for slow and heal.", "Use R to isolate targets in sidelanes for 1v1 advantage."], ["延迟第二次Q以最大化额外伤害。", "用E钩墙进入后W外圈造成减速和治疗。", "用R隔离敌人进行侧路单挑优势。"])
        case "cassiopeia": return (["Q로 독을 건 뒤 E로 강화 피해와 체력 회복을 하세요.", "W로 그라운드해 이동기를 차단하며 Q 명중으로 속도를 유지하세요.", "R로 적이 바라보는 방향을 고려해 스턴을 맞춰 한타를 시작하세요."], ["Hit Q to poison then use E for bonus damage and healing.", "Ground enemies with W to block dashes while gaining MS from Q.", "Face enemies with R to stun those looking at you for engages."], ["先Q下毒再E造成额外伤害并回血。", "用W禁锢敌人无法位移，同时Q命中获得移速。", "用R面对敌人石化正对你的目标来开启团战。"])
        case "chogath": return (["Q로 적을 띄운 후 W로 침묵을 걸어 도망을 막으세요.", "E 평타로 가시 피해를 주며 P로 미니언 처치 시 체력을 회복하세요.", "R로 체력이 낮은 적을 처형해 성장하며 탱커로 키우세요."], ["Knock up with Q then silence with W to lock down targets.", "Use E spikes on autos and heal with P from minion kills.", "Execute low HP targets with R to stack health and grow tanky."], ["用Q击飞后W沉默限制逃跑。", "E平A造成尖刺伤害并用P击杀小兵回血。", "用R在血量低时处决并叠加血量成长。"])
        case "corki": return (["R를 세 발마다 큰 미사일로 사용하여 추가 피해를 주세요.", "E로 저항을 깎으며 Q로 시야를 밝혀 라인 견제하세요.", "W로 진입이나 후퇴를 하며 R로 원거리 견제를 유지하세요."], ["Fire every third R as Big One for extra damage.", "Shred resists with E and poke with Q to reveal in lane.", "Use W to reposition and maintain long-range poke with R."], ["每三发R使用大导弹造成额外伤害。", "用E降低抗性并Q消耗并揭示视野。", "用W进场撤退调整位置，用R远程消耗。"])
        case "darius": return (["Q 날 부분을 맞춰 최대 피해와 체력 회복을 확보하세요.", "E로 끌어당긴 후 W 평타로 둔화와 출혈을 쌓아 킬각을 잡으세요.", "R은 과다출혈 5중첩 대상에게 사용해 진짜 피해 처형과 쿨 초기화를 노리세요."], ["Hit Q blade edge for max damage and healing on champions.", "E pull then W auto to slow and stack Hemorrhage for R setup.", "R at 5 Hemorrhage stacks for true damage execute and reset."], ["用Q刃部命中以造成最高伤害并回复生命。", "E钩拉后接W普攻减速叠加出血为R做准备。", "R在5层出血时释放造成真实伤害并刷新冷却。"])
        case "diana": return (["Q로 달빛을 부여한 후 E를 무쿨로 돌진해 피해를 주세요.", "W 구체 세 번째 폭발로 보호막을 강화하며 라인 유지하세요.", "R로 적을 끌어들인 후 중앙에서 광역 피해를 터뜨리세요."], ["Mark with Q then E dash for cooldown-free damage.", "Detonate third W sphere to strengthen shield in trades.", "R pulls enemies then detonates for AoE damage."], ["先Q标记月光再E无CD突进输出。", "W第三球爆炸强化护盾维持对线。", "R拉人后中心爆发范围伤害。"])
        case "draven": return (["Q 도끼를 계속 받아 평타 피해를 유지하며 CS를 쌓으세요.", "W로 이동 속도와 공격 속도를 얻어 라인전 교전을 주도하세요.", "R로 후퇴하는 적을 추적해 원거리 처형을 노리세요."], ["Catch Q axes repeatedly to keep bonus damage and farm gold.", "W for movespeed and attackspeed to win trades.", "R tracks fleeing targets for long-range kills."], ["持续接住Q斧头保持额外伤害补刀。", "W提升移速攻速主导换血。", "R追踪逃跑敌人进行远程收割。"])
        case "drmundo": return (["Q로 현재 체력 비례 피해와 둔화를 걸어 견제하세요.", "W로 주변 피해를 저장했다가 폭발로 체력 회복하세요.", "R로 잃은 체력을 즉시 회복하고 이동 속도를 얻으세요."], ["Q deals percent HP damage and slow for poke.", "W stores damage then bursts to heal yourself.", "R instantly heals missing HP and grants movespeed."], ["Q造成当前生命比例伤害并减速。", "W储存伤害后爆发回血。", "R立即回复已损生命并获得移速。"])
        case "ekko": return (["Q를 던져 둔화시킨 후 E로 돌진해 추가 피해를 주세요.", "W 이상 지점에 들어가 보호막과 기절을 확보하세요.", "R로 과거 위치로 돌아가 피해를 회복하고 적을 처치하세요."], ["Q slow then E dash for bonus damage on marked target.", "Enter W anomaly for shield and stun in fights.", "R rewinds to heal and deal massive arrival damage."], ["Q减速后E突进打标记目标。", "进入W异常区获得护盾和晕眩。", "R回溯过去回血并造成落点伤害。"])
        case "elise": return (["인간 폼 Q로 체력 높은 적 견제 후 R 변신해 거미 Q로 낮은 체력 처형하세요.", "정글 초반 W 거미 소환으로 갱킹 각 잡고 E 고치로 CC 연계하세요.", "한타 시 R 변신 후 W 공속으로 거미들과 함께 후방 어그로 핑퐁하세요."], ["Human Q pokes high-HP targets; transform with R then finish low-HP foes with spider Q.", "Early jungle W summons spiders to set up ganks; chain E cocoon into follow-up damage.", "In fights transform with R and use W attack speed to draw aggro with your spiderlings."], ["人形态Q打高血量目标，R变身后用蜘蛛Q收割低血量敌人。", "打野前期用W召唤小蜘蛛创造gank机会，E茧子接后续伤害。", "团战R变身后开W攻速，让小蜘蛛一起拉扯仇恨。"])
        case "evelynn": return (["P 악의 장막으로 은신 후 W 매혹으로 MR 감소시킨 다음 Q 스파이크 연사하세요.", "정글 W 저주 후 E 채찍으로 빠른 교환 후 P로 체력 회복하며 빠지세요.", "한타 R로 광역 피해 후 후퇴하며 Q로 남은 적 마무리하세요."], ["Stealth with P then W charm to shred MR before spamming Q spikes.", "Jungle W curse then E lash for quick trades; heal and reset with P.", "R for AoE burst in fights then back off and clean up with Q."], ["P隐身接近后W魅惑降低魔抗，再连Q多发尖刺。", "打野W诅咒后E鞭打快速换血，用P回血脱离。", "团战R范围收割后撤退，用Q清理残血。"])
        case "ezreal": return (["Q 신비한 화살 명중으로 쿨감 챙기고 W 정수 흐름 폭발 연계하세요.", "라인전 E 비전 이동으로 Q 피하며 평타 후 Q로 딜교 이득 보세요.", "한타 R 정조준 일격으로 후방에서 광역 피해 주고 E로 안전 포지셔닝하세요."], ["Land Q to reduce cooldowns then detonate W orb for burst.", "Lane with E dodge then auto-Q for favorable trades.", "R from backline for AoE poke; use E to reposition safely in fights."], ["Q命中减CD后引爆W造成爆发伤害。", "对线E躲技能后平A接Q打出换血优势。", "团战后排R打范围伤害，用E保持安全位置。"])
        case "fiddlesticks": return (["Q 공포로 적 겁먹게 한 후 W 수확으로 체력 흡수하고 E 수확으로 침묵하세요.", "정글 P 허수아비로 시야 속여 R 까마귀 폭풍으로 기습 진입하세요.", "한타 R로 중앙 진입 후 W로 광역 흡혈하며 E로 중심 적 침묵하세요."], ["Fear with Q then drain with W and silence center with E.", "Jungle fake vision with P then R Crowstorm for surprise engage.", "R into the middle then W drain and E silence priority targets."], ["Q恐惧敌人后W吸血，E中心斩击沉默。", "打野用P假眼迷惑，R乌鸦风暴突袭进场。", "团战R进场后W范围吸血，E沉默关键目标。"])
        case "fiora": return (["P 치명적인 검무 바이탈 4개 모두 맞춰 R 대결투 체력 회복하세요.", "탑 라인 Q 찌르기로 바이탈 노리며 W 응수로 CC 막고 반격하세요.", "한타 E 대가의 검술로 평타 두 번 치명타 내고 R로 팀 힐 유도하세요."], ["Hit all four vitals with R active to heal yourself and allies.", "Top Q lunges for vitals; W parry CC then counter-stab.", "Teamfights use E for two empowered autos then R to enable team healing."], ["R大招激活后打4个弱点回血给全队。", "上路Q突刺打弱点，W格挡控制后反刺。", "团战E两次攻速平A打暴击，R触发团队治疗。"])
        case "fizz": return (["Q로 관통 후 W 강화 평타를 즉시 연결해 출혈 피해를 극대화하세요.", "E 무적 타이밍에 R을 선빵으로 던져 킬각을 선점하세요.", "한타에서 R을 적 후방에 붙여 어그로 핑퐁을 유도하며 진입하세요."], ["Dash with Q then immediately follow with W-empowered auto to maximize bleed.", "Throw R first during E untargetable window to secure kill angle.", "Position R on backline in teamfights to draw aggro while diving."], ["用Q穿透后立刻接W强化普攻最大化流血伤害。", "在E无敌期间先扔R抢杀戮线。", "团战中把R扔到敌方后排吸引仇恨后切入。"])
        case "galio": return (["Q로 토네이도를 모아 지속 피해를 주며 W로 도발 진입하세요.", "E로 적 챔피언을 띄운 후 Q를 연계해 교환 우위를 점하세요.", "R로 아군에게 실드를 주며 착지 후 적을 띄워 한타를 시작하세요."], ["Converge Q tornado for DoT then charge W to taunt engage.", "Knock up with E then chain Q to win the trade.", "Drop R on ally for shield then smash down to start the fight."], ["用Q汇聚龙卷风造成持续伤害再W冲锋嘲讽进场。", "E击飞敌方英雄后接Q换血占优。", "R落点给队友护盾后砸地开团。"])
        case "gangplank": return (["Q로 골드를 획득하며 E 통을 터뜨려 광역 슬로우를 주세요.", "W로 CC를 해제한 후 즉시 E를 재설치해 라인 유지하세요.", "R로 사이드 라인을 압박하며 한타 때 적 후방을 포격하세요."], ["Farm gold with Q and detonate E barrels for AoE slow.", "Cleanse CC with W then immediately reset E to hold lane.", "Bombard with R to pressure sidelane and hit backline in fights."], ["用Q刷钱并引爆E桶造成范围减速。", "W解除控制后立刻重新放置E维持对线。", "R轰炸压制边路并在团战中炮击后排。"])
        case "garen": return (["Q로 이동 속도를 얻어 E를 돌며 침묵 평타를 연결하세요.", "W로 저항을 쌓은 후 E 스핀으로 라인 교환을 주도하세요.", "R로 체력이 낮은 적을 처형하며 사이드에서 압박하세요."], ["Gain MS with Q then spin E and land silenced auto.", "Stack W resistances then use E spin to win lane trades.", "Execute low HP targets with R and pressure sidelane."], ["Q获得移速后接E旋转并打出沉默普攻。", "W叠加抗性后用E旋转主导换血。", "用R斩杀残血敌人并单带压制。"])
        case "gnar": return (["Q를 던진 후 캐치해 쿨타임을 줄이며 W로 이동 속도를 얻으세요.", "E로 유닛을 밟아 도약하며 Q를 연계해 딜교를 하세요.", "메가 폼 R로 적을 벽에 박아 기절시키며 한타를 마무리하세요."], ["Throw Q and catch it to reduce cooldown while gaining MS from W.", "Hop with E off units then chain Q to win trades.", "Mega R smash enemies into walls to stun and close fights."], ["扔Q接住减少冷却并靠W获得移速。", "E踩单位弹跳后接Q换血。", "大形态R把敌人砸墙击晕收割团战。"])
        case "gragas": return (["Q를 최대 사거리로 굴린 뒤 E로 돌진해 폭발과 기절을 동시에 유발하세요.", "W를 먼저 사용해 평타 시 피해 감소를 받고 라인전 교환을 유리하게 하세요.", "R로 후방 적을 아군 쪽으로 밀어내 한타 진입을 도우세요."], ["Q at max range then E to detonate and stun in one motion.", "W first to gain damage reduction before trading autos in lane.", "R to knock backline enemies toward your team in fights."], ["Q拉到最远距离后接E引爆并晕眩敌人。", "先开W再平A换血以减少受到的伤害。", "R将后排敌人击退到己方阵型中。"])
        case "graves": return (["Q로 벽을 맞춰 폭발 피해를 극대화한 후 평타를 연결하세요.", "E로 적 챔피언에게 돌진해 저항력 스택을 쌓고 교전하세요.", "R로 첫 타격 후 폭발로 주변 적을 추가로 처리하세요."], ["Q into wall for max explosion then follow with autos.", "E dash onto enemy champions to stack resists before trading.", "R first target then cone explosion to finish nearby foes."], ["Q打墙引爆最大伤害后接平A。", "E突进敌方英雄叠加抗性再换血。", "R先命中目标再用锥形爆炸收割。"])
        case "gwen": return (["Q 중앙에 적을 위치시켜 매 스닙마다 진 피해를 주세요.", "W 안개 안에서만 적이 타겟팅 가능하니 포지셔닝을 유지하세요.", "E로 돌진 후 평타를 적중시켜 쿨타임을 일부 환급받으세요."], ["Position enemies in Q center for true damage on every snip.", "Stay inside W mist so only enemies who enter can target you.", "E dash then hit to partially refund cooldown on autos."], ["让敌人站在Q中心每次剪切都打真伤。", "待在W迷雾内只有进入的敌人能选中你。", "E突进命中后平A可返还部分冷却。"])
        case "hecarim": return (["Q를 연속으로 사용해 피해와 쿨타임 감소를 누적하세요.", "E로 거리를 벌린 후 평타로 적을 밀쳐 추가 피해를 주세요.", "R로 돌진해 적을 공포시키고 한타 진입 타이밍을 잡으세요."], ["Spam Q to stack damage and lower cooldown each cast.", "E charge then auto to knock back for bonus damage.", "R charge to fear enemies and set up teamfight engages."], ["连续Q叠加伤害并降低冷却。", "E冲锋后平A击退造成额外伤害。", "R冲锋恐惧敌人并开启团战。"])
        case "heimerdinger": return (["Q 포탑을 설치해 지속 피해와 빔 공격을 활용하세요.", "W 로켓을 커서 방향으로 발사해 원거리 견제를 하세요.", "E 수류탄으로 적을 기절시킨 후 R 업그레이드로 강화하세요."], ["Drop Q turrets for constant damage and beam poke.", "W rockets toward cursor for long-range lane pressure.", "E grenade to stun then R upgrade for empowered follow-up."], ["放置Q炮塔持续输出并触发穿透光束。", "W火箭朝光标方向远程消耗对线。", "E手雷晕眩后R升级强化技能效果。"])
        case "hwei": return (["Q로 피해 주제를 선택한 뒤 E로 CC를 연결해 P 시그니처를 완성하세요.", "라인전에서 W의 유틸기로 체력을 유지하며 Q로 견제하세요.", "한타에서 R을 적 핵심에 맞춰 광역 둔화와 폭발 피해를 주세요."], ["Select damaging Q then chain E CC to complete P signature on targets.", "Use W utility to sustain while poking with Q in lane.", "Land R on key enemy to slow and explode for teamfight damage."], ["先Q选伤害主题再接E控制完成P签名标记。", "对线用W回复血量并用Q持续消耗。", "团战R命中核心目标造成范围减速爆炸。"])
        case "illaoi": return (["E로 영혼을 뽑은 후 W로 접근해 촉수를 유발하세요.", "라인에서 Q로 촉수 피해를 증폭시키며 교전하세요.", "한타에서 R로 다수 적을 맞춰 촉수를 대량 생성하세요."], ["Pull spirit with E then W in to trigger multiple tentacles.", "Q to boost tentacle damage during lane trades.", "R multiple champions in fights to spawn extra tentacles."], ["E抽灵魂后W靠近触发多根触手。", "对线Q强化触手伤害进行换血。", "团战R命中多人召唤大量触手。"])
        case "irelia": return (["Q로 표식 적을 처치해 쿨타임을 초기화하세요.", "E로 적을 기절시킨 후 Q로 평캔하며 교전하세요.", "한타에서 R로 벽을 만들어 적 진입을 차단하세요."], ["Q reset on marked or dying targets to chain engages.", "Stun with E then Q reset for quick trades.", "R to create wall blocking enemy frontline in fights."], ["Q击杀标记目标刷新冷却连招。", "E晕眩后Q平A取消快速换血。", "团战R形成刀墙阻挡敌方进场。"])
        case "ivern": return (["Q로 적을 속박한 후 아군이 돌진할 수 있게 하세요.", "정글에서 P로 몬스터를 해방해 빠른 템포를 유지하세요.", "한타에서 E 보호막으로 아군을 보호하고 R 데이지로 진입하세요."], ["Root with Q so allies can dash onto the target.", "Free camps with P to maintain fast jungle tempo.", "Shield allies with E and use R Daisy to engage fights."], ["Q定身后让队友突进跟进。", "用P解放野怪保持打野节奏。", "团战E护盾保护队友并R召唤雏菊进场。"])
        case "janna": return (["Q를 충전해 더 큰 돌풍으로 적을 밀어내세요.", "라인에서 W로 적 이동 속도를 낮춰 견제하세요.", "한타에서 R로 적을 밀쳐내고 아군을 회복하세요."], ["Charge Q longer for stronger knockback in skirmishes.", "Slow enemies with W to win trades in lane.", "R to displace enemies then heal allies in teamfights."], ["Q多蓄力释放更强吹飞效果。", "对线W减速敌人打出优势换血。", "团战R吹散敌人并持续治疗队友。"])
        case "jarvaniv": return (["Q를 E에 연결해 경로상 적을 띄우며 돌진하세요.", "정글링 시 E를 먼저 박아 공속 버프를 받고 Q로 방어력을 깎으세요.", "R로 적 캐리를 가두고 Q-E 콤보로 진입하세요."], ["Link Q to E to knock up enemies along the path.", "Place E first on camps to gain AS then Q for armor shred.", "R to trap carries then follow with Q-E engage."], ["用Q接E击飞路径上的敌人。", "打野时先放E获得攻速再用Q降低护甲。", "用R困住后排再接Q-E进场。"])
        case "jax": return (["W를 평타에 연계해 추가 피해를 주세요.", "라인전에서 E로 공격을 회피한 후 반격으로 기절시키세요.", "R 세 번째 평타를 적 챔피언에게 맞춰 마법 피해를 주세요."], ["Combo W into auto for bonus damage.", "Dodge with E then stun in trades.", "Land R third hit on champions for magic damage."], ["W接平A打出额外伤害。", "用E躲避攻击后反击晕眩。", "第三次平A触发R的魔法伤害。"])
        case "jayce": return (["망치 Q-E로 적을 밀어낸 후 대포 폼으로 전환하세요.", "라인전에서 대포 Q를 게이트에 통과시켜 사거리를 늘리세요.", "사이드에서 망치 R로 저항을 깎고 한타를 유리하게 만드세요."], ["Hammer Q-E knockback then swap to cannon.", "Fire cannon Q through gate for extended range.", "Use hammer R to shred resists on sidelane."], ["锤Q-E击退后切换炮形态。", "炮Q穿门增加射程对线。", "侧边用锤R降低双抗打架。"])
        case "jhin": return (["네 번째 탄환으로 치명타를 노려 킬각을 잡으세요.", "W로 아군이 선타한 적을 속박해 추가 피해를 주세요.", "R로 원거리에서 적을 저격하며 체력이 낮은 적을 마무리하세요."], ["Save fourth shot for crit execute.", "Root targets already hit by allies with W.", "Snipe low HP targets from range with R."], ["第四发子弹打暴击收割。", "W定住被队友打过的目标。", "R远距离狙击残血敌人。"])
        case "jinx": return (["적을 처치하면 P로 이동 속도와 공격 속도를 폭발적으로 올리세요.", "Q로 미니건을 사용해 빠르게 평타를 날리며 견제하세요.", "R로 맵 반대편 적을 맞춰 체력 비례 피해를 주세요."], ["Trigger P movespeed and AS after assists.", "Use Q minigun for fast poke trades.", "R across map for %HP execute."], ["助攻后P获得移速攻速爆发。", "Q切机枪快速平A消耗。", "R打对面残血打百分比伤害。"])
        case "kaisa": return (["Q 미사일로 Plasma를 빠르게 쌓은 뒤 평타로 폭발시키세요.", "W로 원거리 표식 찍어 Plasma 유도 후 E로 평타 속도 활용하세요.", "R로 아군 CC 후 백라인에 진입해 업그레이드 Q로 광역 딜하세요."], ["Q missiles stack Plasma fast then auto to trigger bonus damage.", "W poke applies marks for easy Plasma procs during trades.", "R dash onto backline after ally CC for upgraded Q burst."], ["Q导弹快速叠加等离子后平A触发额外伤害。", "W远程标记敌人便于对线换血叠加等离子。", "R在队友控制后切入后排用升级Q收割。"])
        case "kalista": return (["Q 창 던지기로 관통 후 E로 창 뽑아 슬로우와 피해 주세요.", "P로 평타 중 이동하며 Q로 지속 견제하세요.", "R로 소환사 끌어와 적 밀쳐내 한타 이니시에이팅하세요."], ["Q pierce then E rend to slow and deal ramping damage.", "P lunge during windup to keep Q harass safe.", "R pull Oathsworn to knock back for team engage."], ["Q穿透后E拔矛造成减速和递增伤害。", "P在平A前摇中位移持续用Q消耗。", "R拉扯誓约者击退敌人发起团战。"])
        case "karma": return (["Q 폭발 후 W 속박으로 딜교환 우위 잡으세요.", "P로 Mantra 쿨 줄이며 W로 라인 유지하세요.", "R Mantra E로 아군 전체 보호막과 속도 부여하세요."], ["Q explosion into W tether for strong trade wins.", "P reduces Mantra CD to keep W pressure up.", "R Mantra E shields and speeds whole team in fights."], ["Q爆炸后接W束缚打出换血优势。", "P减少曼陀罗CD维持W对线压制。", "R曼陀罗E给全队护盾加速团战。"])
        case "karthus": return (["Q로 고립된 적에 더 큰 피해 주며 정글링하세요.", "E로 주변 피해 주며 W로 이동속도 감소시키세요.", "P 사망 후 R로 전장 전체에 피해 주세요."], ["Q isolated targets for max damage while jungling.", "E aura plus W slow to win skirmish trades.", "P keep casting R after death for global damage."], ["Q打孤立目标最大化打野清野伤害。", "E光环配合W减速打赢小规模团战。", "P死亡后继续R对全场造成伤害。"])
        case "kassadin": return (["Q로 채널링 차단 후 W로 마나 회복하며 평타하세요.", "E 주변 스킬로 충전 후 원뿔 슬로우 주세요.", "R로 위치 이동하며 추가 마나 소모로 피해 극대화하세요."], ["Q interrupt channels then W empowered auto for mana.", "E charge from nearby spells then cone slow.", "R blink in with extra stacks for burst damage."], ["Q打断引导后W强化平A回蓝。", "E吸收附近技能充能后扇形减速。", "R多次位移叠加额外伤害切入收割。"])
        case "katarina": return (["Q로 표식 남긴 후 W 단검을 공중에 띄우고 E로 순보해 즉시 평타를 캔슬하세요.", "라인전에서 Q-W-E 콤보로 빠르게 교환한 뒤 P로 쿨타임을 줄여 재진입하세요.", "한타에서 R을 가장 가까운 적 셋에게 걸고 E로 단검을 연쇄 수집해 어그로를 핑퐁하세요."], ["Throw Q then W to drop a dagger and immediately E onto it to cancel the animation.", "In lane, trade with Q-W-E then use P resets to re-engage before the opponent can respond.", "In teamfights, channel R on the three closest targets and E between daggers to dodge focus."], ["先扔Q再W丢出匕首，立即E过去取消后摇。", "对线用Q-W-E快速换血，靠P刷新冷却再次切入。", "团战R锁三名最近敌人，E在匕首间跳跃躲避火力。"])
        case "kayle": return (["E를 활성화한 후 Q로 관통 슬로우를 걸어 저항 감소를 적용하세요.", "탑 라인에서 W로 자가 치유하며 E 평타로 미니언을 빠르게 처리해 CS를 챙기세요.", "한타에서 R을 아군 캐리에게 걸어 무적을 부여한 뒤 사이드에서 스플릿하세요."], ["Activate E then land Q to apply the resistance shred through the piercing sword.", "On top, use W self-heal and E-empowered autos to push waves and secure CS safely.", "In fights, R your carry for invulnerability then split-push sidelanes with your range advantage."], ["先开E再Q穿透减抗，最大化抗性削弱效果。", "上路用W自疗配合E平A快速清线吃兵。", "团战R给核心输出无敌后切边带线推进。"])
        case "kayn": return (["Q로 돌진 후 W로 라인 슬로우를 걸어 도망치는 적을 붙드세요.", "정글에서 E로 지형을 넘나들며 빠른 갱킹 템포를 유지하세요.", "R로 적 몸에 숨었다가 폭발 타이밍에 Q로 추가 피해를 터뜨리세요."], ["Dash with Q then follow up with W line slow to stick to fleeing targets.", "Use E terrain walk to maintain fast clear and gank tempo across the map.", "R into a priority target and burst out with Q for maximum execute damage."], ["Q突进接W直线减速黏住逃敌。", "野区E穿墙保持清野和Gank高速节奏。", "R钻进目标体内，出来瞬间Q收割爆发。"])
        case "kennen": return (["Q로 표식을 쌓은 후 W를 활성화해 세 번째 표식을 완성하세요.", "라인에서 E로 유닛을 통과하며 표식을 쌓아 스턴 기회를 노리세요.", "한타에서 R을 적 다수에게 걸어 P 스턴을 유발한 뒤 E로 빠져나오세요."], ["Land Q marks then activate W to complete the third stack for the stun.", "In lane, E through minions to apply marks and fish for the P stun.", "In teamfights, drop R on clustered enemies to proc P stuns then E out safely."], ["Q叠标记后开W补第三层触发眩晕。", "线上E穿兵叠标记寻找P晕眩机会。", "团战R覆盖多名敌人触发P晕后E脱离。"])
        case "khazix": return (["고립된 적에게 Q를 사용해 추가 피해를 입히고 쿨타임을 환급하세요.", "정글에서 W 폭발 반경 안에 들어가 체력을 회복하며 유지하세요.", "R로 은신한 뒤 E 도약으로 고립된 캐리를 암살하세요."], ["Q isolated targets to deal bonus damage and refund cooldown via evolved claws.", "Stay inside W explosion radius during jungle clears to heal and sustain.", "R for invisibility then E leap onto an isolated carry for the execute."], ["对孤立目标Q打额外伤并回CD。", "野区W爆炸范围内站位回血维持状态。", "R隐身后E跳孤立后排完成收割。"])
        case "kindred": return (["P 표식 사냥 후 Q로 재배치하며 W 늑대 공격을 극대화하세요.", "E 감속 후 평타 두 번으로 세 번째 늑대 돌진을 유도해 교전하세요.", "R로 한타 진입 타이밍에 아군 생존을 보장하며 사이드 압박하세요."], ["Mark with P then Q reposition to maximize W Wolf attacks on targets.", "E slow then two autos to trigger Wolf pounce execute in trades.", "R in teamfights to prevent deaths and enable safe sidelane pressure."], ["用P标记后接Q重置位置，最大化W狼群输出。", "E减速后平A两次触发狼扑斩杀换血。", "R团战救命保队友，顺便推边带线。"])
        case "kled": return (["Q 덫으로 끌어당긴 후 W 네 번째 평타로 폭딜을 넣으세요.", "스칼 타고 E로 돌진하며 Q로 적을 끌어 한타를 시작하세요.", "R 돌격으로 적 챔피언에게 돌진해 사이드 압박을 주도하세요."], ["Hook with Q then W fourth hit for burst damage in trades.", "Mounted E dash into Q yank to start skirmishes aggressively.", "R charge onto enemy carry to force fights and split pressure."], ["Q钩后W第四下爆发换血。", "骑乘E冲Q拉人开团。", "R冲后排切入带线。"])
        case "kogmaw": return (["W를 켜고 Q로 방어력을 깎아 평타 딜을 극대화하세요.", "E 진흙으로 라인 밀며 W 온힛 체력 비례로 교전하세요.", "R 포격으로 체력 낮은 적을 저격해 한타 마무리를 하세요."], ["Q shred then W on to amplify percent health on-hit damage.", "E trail to zone while trading with W max health damage.", "R snipe low health targets from afar to close out fights."], ["Q破甲后开W打百分比血量。", "E拉线W换血打百分比。", "R远程收割残血收团。"])
        case "ksante": return (["Q 두 번 쌓아 충격파로 끌어당긴 후 W로 기절시키세요.", "E로 아군에게 돌진하며 보호막을 주고 Q로 라인 유지하세요.", "R로 적을 벽에 박은 후 All Out 변신해 한타를 주도하세요."], ["Stack Q twice for pull then W stun to lock down in lane.", "E to ally for shields and sustain while holding wave with Q.", "R through wall then All Out to dive and carry teamfights."], ["Q叠两层拉后W晕控对线。", "E助队友给盾Q控线。", "R撞墙后All Out切入团战。"])
        case "leblanc": return (["Q 표식 후 W로 돌진해 표식 터뜨리며 폭딜을 주세요.", "E 사슬로 속박 후 QW 콤보로 킬각을 잡으세요.", "R로 Q나 W를 복제해 포지셔닝을 바꾸며 어그로를 피하세요."], ["Q mark then W dash to detonate for burst in skirmishes.", "E chain root followed by QW combo to secure kills.", "R mimic Q or W to reposition and dodge focus in fights."], ["Q标记后W突进引爆爆发。", "E锁链后QW连招收人。", "R复制Q或W变位躲火力。"])
        case "leesin": return (["Q 명중 후 Q2로 돌진하며 E로 슬로우를 걸고 P 평타 두 번으로 에너지를 회복하세요.", "정글에서 W로 캠프를 공략하며 Iron Will로 체력을 유지하고 빠른 클리어를 유지하세요.", "한타에서 R로 캐리를 팀 쪽으로 차내고 Q로 재진입해 어그로를 분산하세요."], ["Hit Q then Q2 dash in, follow with E slow and proc P on two autos to restore energy.", "Use W on jungle camps for shield and Iron Will sustain to maintain clear tempo.", "R kick the carry into your team then Q back in to maintain pressure."], ["先Q命中再Q2突进，接E减速并用P普攻两次回能量。", "打野时用W打野怪并触发Iron Will回血保持清野节奏。", "团战R将C位踢向己方，再用Q二次进场输出。"])
        case "leona": return (["Q로 기절을 건 후 E로 돌진해 W로 피해 감소를 활성화하세요.", "라인전에서 E로 견제하며 P를 터뜨려 추가 피해를 유도하세요.", "한타에서 R 중앙 적중으로 기절을 넣고 W로 탱킹하며 진형을 유지하세요."], ["Q stun then E dash in and immediately W for damage reduction.", "Laning: poke with E to apply P and let allies proc extra damage.", "Teamfight: land R center stun, then W to tank and hold frontline."], ["Q晕眩后E突进，立即开W减伤。", "对线用E消耗并触发P让队友打额外伤害。", "团战R命中中心晕眩，W坦住并站前排。"])
        case "lillia": return (["Q 가장자리로 true 피해를 주고 W 중앙으로 폭딜을 넣으세요.", "정글에서 P 중첩을 쌓아 이동 속도를 유지하며 빠른 갱킹을 준비하세요.", "한타에서 R로 수면을 유도한 후 Q 가장자리로 적을 마무리하세요."], ["Hit Q edge for true damage and W center for burst.", "Stack P in jungle for movespeed to enable fast ganks.", "Teamfight: R sleep targets then Q edge to finish."], ["Q边缘打真实伤害，W中心打爆发。", "打野叠P移速以便快速gank。", "团战R让敌人入睡后Q边缘收割。"])
        case "lissandra": return (["E로 위치를 이동하며 W로 적을 속박하고 Q로 슬로우를 중첩하세요.", "라인전에서 Q로 견제하며 P를 활용해 적 처치 시 미니언을 소환하세요.", "한타에서 R로 적을 얼리고 E로 재진입해 후방을 견제하세요."], ["E reposition then W root and layer Q slows.", "Laning: poke with Q and use P to spawn thralls on kills.", "Teamfight: R freeze priority then E in to zone backline."], ["E位移后W禁锢再Q叠减速。", "对线用Q消耗，P击杀后召唤冰魂。", "团战R冻结优先目标后E切后排。"])
        case "locke": return (["Q로 표식을 남기고 평타로 표식을 소모해 추가 피해를 주세요.", "W로 공속과 이동 속도를 얻어 짧은 교전에 유리하게 싸우세요.", "R로 적을 처형하고 봉인 효과로 추가 힘을 얻어 사이드를 공략하세요."], ["Mark with Q then consume marks on autos for bonus damage.", "W for attack and move speed to win short trades.", "R execute to gain power and split push sidelanes."], ["Q标记后普攻消耗打额外伤害。", "W获攻速移速打赢短换血。", "R处决获力量并单带边路。"])
        case "lucian": return (["Q 후 E로 P 더블샷을 빠르게 발동하세요.", "W 표식 후 평타로 이동 속도를 얻어 라인전 교환하세요.", "R은 측면에서 진입해 적을 가두는 용도로 사용하세요."], ["Q then E to trigger P double-shots instantly.", "W mark then auto-attack to gain MS for lane trades.", "R from the flank to zone enemies in fights."], ["先Q再E快速触发P双发攻击。", "W标记后普攻获取移速进行换血。", "R从侧面切入限制敌方走位。"])
        case "lulu": return (["E로 픽스를 적에게 보내 시야를 확보하세요.", "W를 적에게 써서 CC를 걸고 아군을 보호하세요.", "R로 아군을 키워 한타에서 이니시를 막으세요."], ["E Pix onto enemies to grant vision and damage.", "W enemy to polymorph during skirmish trades.", "R ally to knock up and peel in teamfights."], ["E将Pix派到敌人身上获取视野。", "W敌方变羊打断换血连招。", "R放大队友打断敌方进场。"])
        case "lux": return (["Q로 두 명을 맞춘 후 E를 터뜨려 피해를 주세요.", "P를 활용해 평타로 추가 피해를 입히세요.", "R은 E로 슬로우 건 후 긴 사거리에서 쏘세요."], ["Q bind two targets then detonate E for burst.", "Use P to proc extra damage on autos after spells.", "R after E slow from max range in fights."], ["Q束缚两人后引爆E造成爆发。", "技能命中后用P触发普攻额外伤。", "E减速后超远距离释放R收割。"])
        case "malphite": return (["R로 적진 중앙에 착지해 광역 CC를 주세요.", "Q로 이동 속도를 훔쳐 도망가는 적을 쫓으세요.", "E로 공격 속도를 낮춰 근접 챔피언을 약화하세요."], ["R into the middle of enemies for AoE knockup.", "Q to steal MS and stick to fleeing targets.", "E to reduce enemy attack speed in skirmishes."], ["R砸进敌方人群造成群体击飞。", "Q偷移速追击逃跑目标。", "E降低敌方攻速打团战拉扯。"])
        case "malzahar": return (["E를 걸고 Q로 침묵시켜 피해를 증폭하세요.", "W 소환수를 이용해 라인 푸시를 빠르게 하세요.", "R로 적을 억제한 후 아군과 함께 집중하세요."], ["E then Q to silence and amplify damage.", "W voidlings to push waves quickly in lane.", "R suppress priority target for team follow-up."], ["先E再Q沉默刷新持续伤害。", "W召唤物快速清线推进。", "R压制关键目标等待队友集火。"])
        case "maokai": return (["W로 돌진한 후 Q를 사용해 적을 밀쳐내고 둔화시키세요.", "정글에서 E를 덤불에 심어 시야 확보와 함께 갱킹 각을 잡으세요.", "한타에서 R을 적진 중앙에 천천히 전진시켜 광역 속박을 유도하세요."], ["After dashing with W, follow up with Q to knock back and slow.", "In jungle, plant E in brush to secure vision and set up ganks.", "In teamfights, send R through the enemy frontline for massive AoE roots."], ["用W突进后接Q击退敌人并减速。", "打野时将E种在草丛中获取视野并创造gank机会。", "团战中将R从敌方前排中央缓慢推进以造成大范围控制。"])
        case "masteryi": return (["Q로 몬스터를 처치하며 체력을 회복하고 더블 스트라이크를 쌓으세요.", "W를 채널링해 더블 스트라이크 스택을 쌓으며 피해를 줄이세요.", "R을 켜고 적을 처치해 지속시간을 연장하며 사이드 라인을 밀으세요."], ["Use Q on monsters to heal and stack Double Strike.", "Channel W to build Double Strike stacks while mitigating damage.", "Activate R, secure kills to extend duration, and push sidelanes."], ["用Q打野怪回血并叠加2连击。", "开启W叠加2连击层数同时减少伤害。", "开启R击杀敌人延长持续时间并推边路。"])
        case "mel": return (["Q를 사용해 오버웰름을 쌓은 후 R로 원거리에서 처치하세요.", "W로 적 투사체를 막고 아군에게 보호막과 이동 속도를 주세요.", "E로 중앙을 속박하고 주변을 둔화시켜 적을 묶으세요."], ["Stack Overwhelm with Q then execute from range with R.", "Use W to destroy projectiles and grant allies shield plus MS.", "Root with E center and slow the surrounding area to lock down foes."], ["用Q叠加超量后用R远程收割。", "用W摧毁敌方投射物并给友军护盾加移速。", "用E中心定身并减速周围敌人进行控制。"])
        case "milio": return (["E로 아군에게 보호막과 이동 속도를 주고 Q로 적을 밀어내세요.", "W를 아군 근처에 배치해 치유와 사거리 증가를 유지하세요.", "R로 아군의 CC를 제거하고 광역 치유를 제공하세요."], ["Shield and speed up allies with E then kick enemies away with Q.", "Place W near allies to sustain healing and attack range buffs.", "Cast R to cleanse CC and heal your team in a wide wave."], ["用E给友军护盾加移速再用Q踢飞敌人。", "将W放在友军附近维持治疗和攻击距离加成。", "用R清除队友控制并提供范围治疗。"])
        case "missfortune": return (["Q로 두 대상을 맞춰 러브 탭을 적용하고 W로 공격 속도를 올리세요.", "E로 적을 둔화시키며 시야를 밝히고 평타를 새 대상에 맞추세요.", "R을 적진에 채널링해 치명타 파도를 쏟아붓고 사이드를 압박하세요."], ["Hit Q on two targets to apply Love Tap then activate W for AS.", "Slow and reveal with E while switching targets for Love Tap procs.", "Channel R into the enemy team for crit waves and sidelane pressure."], ["用Q打两名敌人叠加爱之触再开W提升攻速。", "用E减速并显露敌人同时切换目标触发爱之触。", "将R对准敌方阵型释放暴击弹雨并压制边路。"])
        case "mordekaiser": return (["P 3중첩 후 Q를 단일 대상에게 맞춰 피해를 극대화하세요.", "W로 받은 피해를 저장한 뒤 짧은 교환에서 즉시 소모해 체력을 회복하세요.", "R로 적 원거리 딜러를 끌고 가 1대1로 만들어 스탯을 빼앗으세요."], ["Land 3 P hits then hit isolated targets with empowered Q for max damage.", "Store damage with W then consume it mid-trade to heal and win short exchanges.", "R the enemy carry to isolate them and steal stats for the 1v1."], ["叠满P后用Q打单体目标最大化伤害。", "用W储存伤害后立即消耗回血打短换。", "R敌方C位拉入异次元偷属性打1v1。"])
        case "morgana": return (["Q로 적을 속박한 뒤 W를 중앙에 배치해 지속 피해를 주세요.", "E로 아군에게 마법 보호막을 걸어 CC를 막고 교전을 유리하게 이끄세요.", "R로 적 챔피언들을 묶은 후 Q로 추가 속박을 걸어 한타를 시작하세요."], ["Root with Q then place W in the center for maximum DoT on the target.", "Shield allies with E to block CC and enable aggressive trades.", "Chain R on multiple champions then follow up with Q to lock them down."], ["Q命中后把W放在敌人脚下打持续伤害。", "E给队友加魔免盾挡控制打主动换血。", "R勾住多人后接Q再控一次打团战。"])
        case "naafiri": return (["Q를 두 번 던져 출혈을 중첩시킨 후 E로 돌진해 패킷을 회수하세요.", "W로 무적 상태가 된 후 빠르게 라인을 밀고 정글 캠프를 돌며 템포를 잡으세요.", "R로 적 원거리 딜러를 추적해 처치한 뒤 두 번째 R로 도주하거나 마무리하세요."], ["Throw both Q daggers to stack bleed then E to recall and heal packmates.", "Activate W to become untargetable and push waves fast for tempo.", "R the enemy carry for the execute then recast R for shield or escape."], ["扔两把Q叠出血再E回收狗群回血。", "W无敌推线后快速刷野抢节奏。", "R切C位拿人头后二段R开盾或逃跑。"])
        case "nami": return (["Q로 적을 기절시킨 후 W를 적과 아군 사이에 튕겨 회복과 피해를 동시에 주세요.", "E를 아군 원거리 딜러에게 걸어 평타에 슬로우를 붙여 킬각을 잡으세요.", "R로 적을 띄운 뒤 P 효과를 두 배로 받아 아군 이동 속도를 크게 증가시키세요."], ["Stun with Q then bounce W between allies and enemies for heal and damage.", "E an ally ADC to add slow on autos and create kill windows.", "R to knock up then double P speed on allies for follow-up engages."], ["Q晕人后W在敌我间弹跳打伤害回血。", "E给AD加慢速打出击杀线。", "R把人打飞后触发双倍P加速打团。"])
        case "nasus": return (["Q로 미니언을 처치해 스택을 쌓은 뒤 W로 적 이동 속도를 줄여 붙잡으세요.", "E로 방어력을 깎은 후 Q를 연속으로 사용해 라인에서 강한 교환을 하세요.", "R을 켜고 W로 적을 둔화시킨 뒤 사이드 라인에서 포탑을 철거하세요."], ["Stack Q on minions then W to slow and stick to targets for kills.", "E to shred armor then chain Q autos for strong lane trades.", "R up then W to slow and split push towers safely."], ["用Q叠Q栈再W减速追人打死。", "E破甲后连Q平A打强力换血。", "R开大后W减速推边拆塔。"])
        case "nautilus": return (["Q로 적이나 지형을 맞힌 후 E로 광역 슬로우를 걸어 딜교 우위를 점하세요.", "라인전에서 W 실드를 유지하며 평타로 지속 피해를 주고 Q로 킬각을 잡으세요.", "한타에서 R을 우선순위 대상에게 맞춰 진입하고 E로 주변 적을 슬로우하세요."], ["Land Q on enemy or terrain then immediately E to slow the area and win trades.", "Keep W shield up in lane to add DoT on autos while looking for Q kill angles.", "R the priority target in fights then E to slow everyone around your engage."], ["用Q命中敌人或地形后接E造成范围减速并占据换血优势。", "对线时保持W护盾，用平A打出持续伤害并寻找Q的斩杀机会。", "团战中先R关键目标，落地后E减速附近所有敌人。"])
        case "neeko": return (["Q를 챔피언에 맞혀 두 번 폭발시키고 E로 긴 속박을 연결하세요.", "W 클론을 보내 적을 유인한 후 진짜 몸으로 Q-E 콤보를 넣으세요.", "R 준비 중 변장으로 진입 타이밍을 숨기고 광역 기절을 터뜨리세요."], ["Hit Q on champions for double bloom then chain into longer E root.", "Send W clone to bait enemies then land real Q-E combo from safety.", "Hide R wind-up with disguise to surprise the enemy team with AoE stun."], ["Q打中英雄触发两次爆炸，再接E造成更长束缚。", "用W分身诱骗敌人，再用本体打出Q-E连招。", "R蓄力时用伪装隐藏进场时机，打出范围眩晕。"])
        case "nidalee": return (["인간 폼 Q를 멀리서 던져 추가 피해를 극대화한 후 쿠거로 전환하세요.", "덤불에서 P 이동 속도를 활용해 정글링 템포를 빠르게 가져가세요.", "인간 폼 E로 아군을 강화하고 쿠거 W로 적에게 급습해 마무리하세요."], ["Max range human Q for bonus damage then switch to cougar form.", "Use P movespeed in brush to maintain fast jungle clear tempo.", "Human E to buff allies then cougar W pounce to finish low targets."], ["人形态远距离Q打出额外伤害后切换豹形态。", "利用草丛P移速加快打野节奏。", "人形态E强化队友，豹形态W突袭收割残血。"])
        case "nilah": return (["Q로 직선 피해를 주고 사거리 연장을 활용해 평타를 안전하게 넣으세요.", "W로 모든 공격을 회피하며 E로 적에게 접근해 지속 딜을 넣으세요.", "R로 주변 적을 끌어당긴 후 Q와 평타로 집중 화력을 집중하세요."], ["Use Q line damage then extended range to safely auto-attack.", "W dodge all attacks while E dashing in to keep dealing damage.", "R pulls enemies together then unload Q and autos on the grouped targets."], ["Q直线伤害后利用延长射程安全平A。", "W躲避所有攻击并E突进持续输出。", "R将敌人拉近后用Q和平A集中火力。"])
        case "nocturne": return (["Q로 그림자 길을 만들고 그 위에서 이동 속도와 공격력을 높여 추격하세요.", "W로 적 스킬을 막아 패시브 공격 속도를 두 배로 올리세요.", "R로 시야를 차단하고 적 AD에게 돌진해 E 공포로 묶어 두세요."], ["Throw Q to create Dusk Trail then gain movespeed and AD while chasing.", "Block a key ability with W to double passive attack speed.", "R to cut vision and dive the enemy ADC then fear with E."], ["Q制造黄昏之路后在路径上提升移速和攻击力追击。", "W格挡关键技能后被动攻速翻倍。", "R切断视野突进敌AD，再用E恐惧控制。"])
        case "nunu": return (["W를 최대 크기로 굴린 뒤 E를 맞춰 루트 후 R을 시전하세요.", "정글 캠프에서 Q로 체력 회복하며 W로 빠른 갱킹 템포를 유지하세요.", "한타에서 R을 적 중앙에 배치해 슬로우와 광역 피해를 극대화하세요."], ["Charge W snowball fully then land E root before channeling R.", "Use Q on camps to sustain while maintaining fast gank tempo with W.", "Position R in the middle of enemy team for max slow and AoE damage."], ["W雪球滚到最大后接E定身再开R收割。", "打野时用Q回血保持W快速gank节奏。", "团战把R放在敌方中间打出减速和AOE。"])
        case "olaf": return (["Q를 던진 후 도끼를 주워 쿨타임을 초기화하며 딜교하세요.", "체력이 낮을수록 P로 공격 속도와 흡혈이 증가하니 적극적으로 싸우세요.", "R을 켜고 E로 진짜 피해를 주며 적을 끝까지 추적하세요."], ["Throw Q then pick up axe to reset cooldown during trades.", "Fight aggressively when low HP to maximize P attack speed and lifesteal.", "Activate R then spam E true damage to run down and finish targets."], ["扔Q后捡斧子重置CD继续换血。", "血越低P攻速吸血越高要主动打。", "开R后用E真伤追杀到底。"])
        case "orianna": return (["Q를 이용해 볼을 이동시키며 W로 슬로우와 가속을 동시에 주세요.", "E로 아군에게 볼을 붙여 보호막을 주고 Q로 딜을 넣으세요.", "R로 볼 위치를 이용해 적을 중앙으로 끌어당겨 한타를 유리하게 만드세요."], ["Move ball with Q then pulse W for simultaneous slow and speed boost.", "Attach ball with E to shield ally while dealing damage through Q.", "Use R to pull enemies toward ball position for favorable teamfight."], ["用Q移球再W同时打出减速和加速。", "E把球挂到队友身上给盾同时Q打伤害。", "R把敌人拉向球的位置打团优势。"])
        case "ornn": return (["Q로 균열을 보내 슬로우 후 W로 취약을 걸어 E로 돌진하세요.", "탑 라인에서 Q와 W를 이용해 안전하게 CS를 챙기며 포탑 압박하세요.", "R을 소환해 적을 브리틀 상태로 만든 후 E로 충격파를 터뜨리세요."], ["Send Q fissure then apply Brittle with W before E charging in.", "Farm safely with Q and W on top while pressuring turret.", "Summon R to Brittle enemies then E into terrain for knockup."], ["Q裂缝减速后W脆化再E冲锋。", "上路用Q和W安全补刀压塔。", "R召唤脆化敌人后E撞地击飞。"])
        case "pantheon": return (["P를 활용해 강화된 Q로 치명적인 창을 던지세요.", "W로 적에게 접근해 기절시킨 후 E로 정면 피해를 막으며 반격하세요.", "R로 맵 어디든 빠르게 합류해 사이드나 한타를 유리하게 만드세요."], ["Empower Q with P stacks for lethal spear throws.", "W stun then E block frontal damage while countering.", "Use R to join any lane or fight instantly for macro advantage."], ["P叠满后强化Q投出致命矛。", "W突进眩晕后E挡正面反打。", "R随时支援边路或团战占优。"])
        case "poppy": return (["E로 적을 벽에 밀어붙인 뒤 Q를 즉시 사용해 폭발 피해를 극대화하세요.", "정글 갱킹 시 W로 대시를 차단하고 E-Q 연계로 킬각을 잡으세요.", "한타에서 R을 후방 적에게 맞춰 사이드 압박을 유리하게 만드세요."], ["E into wall then immediately Q to maximize the explosion damage.", "Use W to stop dashes during jungle ganks then chain E-Q for kill pressure.", "Time R on backline enemies in teamfights to enable sidelane pressure."], ["用E将敌人撞墙后立即接Q引爆范围伤害。", "打野gank时用W打断突进再E-Q连招抓人。", "团战中R打后排敌人以利边路推进。"])
        case "pyke": return (["Q를 당겨서 적을 끌어온 후 E로 스턴을 걸어 연계하세요.", "W로 은신한 상태에서 P 체력 회복을 활용해 라인 유지하세요.", "R로 체력 낮은 적을 처형한 뒤 재시전으로 추가 골드를 획득하세요."], ["Pull with Q then follow up with E stun for full combo.", "Stay hidden with W to trigger P health regen and sustain lane.", "Execute low HP targets with R then recast for extra gold."], ["Q拉人后接E眩晕连招。", "W隐身后用P回血维持对线。", "R处决残血后再次释放拿额外金币。"])
        case "qiyana": return (["W로 원소를 획득한 후 Q를 사용해 속성 효과를 극대화하세요.", "E로 접근해 P 추가 피해를 입히며 평타를 섞어 딜교하세요.", "R로 여러 원소에 충격파를 맞춰 광역 스턴을 유도하세요."], ["Grab element with W then Q to apply the empowered effect.", "E in to proc P bonus damage and weave autos for trades.", "Hit multiple elements with R to create a large AoE stun."], ["W获取元素后Q打出强化效果。", "E突进触发P额外伤害混普换血。", "R命中多元素制造大范围眩晕。"])
        case "quinn": return (["P 표식이 있는 적에게 E로 접근해 평타 후 도망치며 피해를 주세요.", "W를 활성화해 시야를 밝히고 Q로 실명 후 딜교를 시작하세요.", "R로 빠르게 사이드를 돌며 Skystrike로 한타 합류하세요."], ["E onto a Harrier target then auto and Vault away for safe damage.", "Activate W to reveal then Q to blind and start a trade.", "Use R to roam sidelanes fast and join fights with Skystrike."], ["E突进P标记目标普攻后翻滚脱离。", "W开启视野后Q致盲开打。", "R快速游走边路用Skystrike参团。"])
        case "rakan": return (["W로 적을 띄운 후 E로 아군에게 날아가 보호막을 주세요.", "Q로 깃털을 맞춰 체력이 낮은 아군을 치유하세요.", "R로 빠르게 진입해 매혹을 걸고 후속 CC를 유도하세요."], ["W knock up then E to an ally to grant shields.", "Hit Q on champions to enable healing for low HP allies.", "R in fast to charm enemies and set up follow-up CC."], ["W击飞后E飞向队友给盾。", "Q命中英雄为残血队友回血。", "R快速进场魅惑敌人接后续控制。"])
        case "rammus": return (["Q로 돌진한 직후 R을 중앙에 적중시켜 적들을 띄우고 광역 둔화시키세요.", "정글에서 W를 켜고 가시 반사 피해로 몬스터를 빠르게 정리하며 갱킹 각을 보세요.", "한타에서 E로 원거리 딜러를 도발한 후 W로 반사 피해를 주며 중앙을 장악하세요."], ["Roll in with Q then immediately R in the center to knock up and AoE slow.", "Clear camps with W active to reflect damage and maintain tempo for ganks.", "Taunt the ADC with E then W to reflect damage and hold frontline in fights."], ["用Q滚过去后立刻在中心R砸起敌人并范围减速。", "W开启状态下用反伤快速清野并寻找gank时机。", "E嘲讽射手后W反伤并在中路团战中站位控场。"])
        case "reksai": return (["최대 분노 상태에서 E로 적을 물어 진짜 피해를 주고 터널로 도망치세요.", "매복 W로 진입해 Q로 적을 드러낸 후 Unburrow로 띄우며 교전하세요.", "R로 체력 비례 피해를 주며 사이드에서 적을 처치하고 맵을 장악하세요."], ["Bite with max Fury E for true damage then escape through your tunnel.", "Burrow with W, reveal with Q, then Unburrow to knock up and trade.", "R execute low-health targets on sidelane to snowball and control map."], ["满怒E咬出真伤后用隧道逃跑。", "W潜地Q标记敌人再Unburrow击飞换血。", "R斩杀侧路残血目标并控制地图。"])
        case "rell": return (["W로 착지해 적을 띄운 후 E로 아군과 함께 돌진해 폭발 피해를 주세요.", "Q로 방어막을 부수고 기절시킨 뒤 R로 적들을 끌어당겨 한타를 유리하게 만드세요.", "E로 아군과 함께 이동 속도를 높여 적을 추격하며 포지셔닝하세요."], ["Crash with W to knock up then E to rush in with ally and explode.", "Q to break shields and stun, follow with R to pull enemies together.", "E to speed up with ally and chase while positioning for picks."], ["W落地击飞后E带队友冲入爆炸。", "Q破盾击晕接R拉人打团。", "E加速带队友追击并站位切入。"])
        case "renata": return (["Q로 적을 속박한 후 재시전으로 적을 아군 쪽으로 던져 처치하세요.", "W로 아군에게 버프를 걸어 죽기 직전까지 싸우게 하고 킬을 노리세요.", "R로 적들을 광기로 만들어 아군이 역공할 수 있게 한타를 시작하세요."], ["Root with Q then recast to throw the enemy toward your team for kills.", "W an ally to delay death and enable a turnaround takedown.", "R to berserk enemies and start a fight your team can counter."], ["Q定身后再扔向队友收割。", "W给队友延迟死亡打反击。", "R让敌人狂暴开启可反打的团战。"])
        case "renekton": return (["50분노 이상에서 W를 세 번 베어 보호막을 제거하고 기절 시간을 늘리세요.", "E로 돌진해 피해를 준 후 Q로 광역 피해와 체력을 회복하며 라인을 유지하세요.", "R로 변신한 후 사이드에서 적을 압박하고 한타 때 궁극기로 진입하세요."], ["Empower W at 50+ Fury to break shields and extend stun duration.", "Dash with E then Q to heal and waveclear while sustaining lane.", "Transform with R then pressure sidelane and ult into teamfights."], ["50怒以上W三连斩破盾延长眩晕。", "E突进接Q回血清线维持对线。", "R变身后侧路压制并大招进团。"])
        case "rengar": return (["최대 흉포 상태에서 Q를 사용해 추가 피해와 공속을 확보하세요.", "정글에서 E로 슬로우를 걸며 W로 체력 회복과 CC 해제를 활용해 교전하세요.", "R로 적을 추적한 뒤 E로 속박해 즉시 진입하고 사이드에서 스플릿하세요."], ["At max Ferocity, cast Q to deal bonus damage and gain attack speed.", "In jungle, use E to slow then W to heal and cleanse CC during trades.", "With R active, root with E to engage instantly and split push sidelanes."], ["满凶猛时使用Q造成额外伤害并获得攻速。", "打野时用E减速再用W回血解控进行换血。", "R追踪敌人后用E定身进场并在边路单带。"])
        case "riven": return (["Q 세 번 연속 사용 후 W로 기절시키고 E로 피해를 막으세요.", "탑 라인에서 Q 평캔으로 빠른 교환을 반복해 우위를 점하세요.", "한타에서 R을 켜고 Q3로 적을 밀어내며 후방을 공략하세요."], ["Chain three Qs then stun with W and block damage with E.", "Top lane, fast Q-auto cancels to win short trades repeatedly.", "In fights, activate R then Q3 knockback to dive the backline."], ["连用三次Q后用W晕眩再E格挡伤害。", "上路用Q平A取消快速换血建立优势。", "团战开R后Q3击退切入后排。"])
        case "rumble": return (["50% 열기에서 Q를 사용해 강화된 피해를 주세요.", "라인에서 E를 두 개 던져 마방을 깎으며 W로 이동 속도를 확보하세요.", "한타에서 R을 적진 중앙에 깔아 둔화와 피해를 지속하세요."], ["At 50% Heat, cast Q for Danger Zone bonus damage.", "Lane, throw both E harpoons to shred MR then W for speed.", "Teamfights, drop R in the enemy center for constant slow and damage."], ["50%热量时用Q打出危险区加成伤害。", "对线扔两发E降低魔抗再W加速拉扯。", "团战把R放在敌方中间持续减速伤害。"])
        case "ryze": return (["E로 플럭스를 걸고 Q를 연계해 추가 피해를 주세요.", "미드에서 W로 속박 후 E-Q 콤보로 빠른 교환을 하세요.", "R로 아군을 순간 이동시켜 사이드 오브젝트를 공략하세요."], ["Apply E Flux then follow with Q for bonus damage.", "Mid, root with W then E-Q combo to win quick trades.", "Use R to teleport allies and contest side objectives."], ["先E挂通量再接Q打额外伤害。", "中路W禁锢后E-Q连招快速换血。", "用R传送队友去打边路资源。"])
        case "samira": return (["E로 돌진한 후 Q로 추가 피해를 주고 콤보를 쌓으세요.", "라인에서 W로 미사일을 막으며 E로 적을 추적해 교전하세요.", "한타에서 R을 적 무리에 사용해 광역 피해를 최대화하세요."], ["Dash with E then Q to stack combo and deal extra damage.", "Lane, block missiles with W and chase with E to win trades.", "Teamfights, cast R into grouped enemies for max AoE damage."], ["E突进后接Q叠加连击造成额外伤害。", "对线用W挡弹用E追击换血。", "团战R对准敌方 clustered 敌人打出最大AOE。"])
        case "sejuani": return (["Q로 돌진해 적을 띄운 뒤 W로 Frost를 쌓아 E로 기절시키세요.", "정글에서 W 두 번 타격으로 몹을 빠르게 정리하며 템포를 유지하세요.", "R로 캐리어를 먼저 얼린 후 Q로 연계해 한타 진입을 주도하세요."], ["Charge with Q then follow with W to stack Frost before landing E stun.", "Clear jungle camps efficiently with W's double swing to maintain tempo.", "Land R on carries from fog then chain Q for reliable teamfight engage."], ["用Q冲锋击飞敌人后接W叠霜再E眩晕目标。", "用W两次挥击快速清野保持打野节奏。", "R先命中后排再接Q连锁控制团战切入。"])
        case "senna": return (["Q로 적에게 피해를 주며 아군을 치유하는 빔을 활용하세요.", "W로 적을 뿌리박은 뒤 평타로 Mist를 쌓아 E로 은신하세요.", "R로 글로벌 보호막을 걸어 아군을 지키며 중앙 피해를 주세요."], ["Fire Q beam to damage enemies while healing allies in lane trades.", "Root with W then stack Mist with autos before activating E camouflage.", "Cast global R to shield allies and damage enemies caught in the center."], ["Q光影射线在对线中打伤害同时治疗队友。", "W根须命中后平A叠雾再开E隐身拉扯。", "R全球射线为队友挂盾同时收割中间敌人。"])
        case "seraphine": return (["세 번째 스킬마다 두 번 발동되는 P를 활용해 Q를 두 번 맞히세요.", "W로 아군에게 보호막을 주며 E로 이동을 방해하는 라인을 던지세요.", "R로 적을 매혹시킨 후 아군과 함께 연계해 한타를 승리하세요."], ["Use P to double-cast Q every third spell for extra poke damage.", "Shield allies with W then follow with E to impair enemy movement.", "Charm multiple targets with R and chain follow-up damage in fights."], ["利用P每三技能双发效果多打一次Q范围伤害。", "W给队友挂盾后E直线减速敌人。", "R魅惑多目标后配合队友收割团战。"])
        case "sett": return (["Q로 두 번의 기본 공격을 강화해 적 최대 체력 피해를 주세요.", "W로 받은 피해를 Grit으로 저장했다가 진정한 피해로 반격하세요.", "R로 적 챔피언을 들어 던져 주변 적을 둔화시키며 사이드를 공략하세요."], ["Empower two autos with Q to deal max-health damage in trades.", "Store damage as Grit then expend with W for true damage punch.", "R slam an enemy into the ground to slow nearby foes and win sidelane."], ["Q强化两次普攻打出最大生命值伤害换血。", "W把受到伤害转为真伤拳头反打。", "R将敌人砸地后减速附近目标打单带。"])
        case "shaco": return (["Q로 은신한 뒤 뒤에서 평타로 치명타를 터뜨리세요.", "W 상자를 설치해 적을 공포에 빠뜨리며 정글 템포를 잡으세요.", "R로 분신을 보내 적을 유인한 후 폭발 피해로 마무리하세요."], ["Q into invisibility then backstab with empowered auto for crit damage.", "Place W boxes to fear enemies and control jungle tempo.", "Send R clone to distract then explode it for area damage."], ["Q隐身后从背后平A触发暴击伤害。", "W放盒子恐惧敌人控制打野节奏。", "R分身诱敌后爆炸造成范围伤害收割。"])
        case "shen": return (["E로 돌진해 적을 도발한 뒤 Q를 사용해 영혼검을 불러오며 강화 피해를 주세요.", "라인전에서 Q로 적 챔피언과 충돌시켜 둔화와 피해를 주며 W로 평타를 막아 교환하세요.", "R로 아군에게 보호막을 주고 순간이동해 한타에서 도발로 진입하거나 사이드를 압박하세요."], ["Dash with E to taunt then immediately Q to pull the blade through them for empowered damage.", "Trade in lane by hitting the enemy with Q's return while blocking autos with W near the blade.", "Use R to shield and teleport onto your carry when they are engaged, following up with E taunt."], ["用E冲撞嘲讽敌人后立即Q拉回剑刃造成强化伤害。", "对线时用Q击中敌方英雄触发减速和伤害，同时用W在剑刃附近格挡普攻换血。", "用R给队友加盾并传送，进场E嘲讽切入或带线压制。"])
        case "shyvana": return (["Q를 평타 후 재시전해 주변 피해를 주고 용 형태에서 추가 타격을 활용하세요.", "정글에서 P 중첩을 쌓으며 W로 이동 속도를 얻어 빠른 갱킹 템포를 유지하세요.", "R로 용 형태 변신 후 진입해 E로 둔화와 화염 지대를 깔아 한타를 장악하세요."], ["Q after an auto then recast for AoE damage, using the extra recast in dragon form for single target burst.", "Stack P from camps and use W shield plus MS to maintain fast clear and gank tempo.", "R leap into dragon form then E to slow and leave fire trail, controlling the fight with empowered abilities."], ["平A后Q再释放造成范围伤害，龙形态下额外再释放单体爆发。", "通过打野叠P层数，用W获得移速和护盾保持清野和gank节奏。", "R变龙突进后E减速并留下火迹，用强化技能掌控团战。"])
        case "singed": return (["Q로 독을 깔아 지속 피해를 주며 E로 적을 뒤로 던져 W에 착지시키세요.", "라인에서 P로 이동 속도를 얻어 Q 독길을 따라 적과 부딪히며 교환 우위를 점하세요.", "W로 적을 속박한 뒤 E로 던져 한타에서 어그로를 끌며 R로 생존하세요."], ["Trail Q poison then E fling enemies backward so they land in W for root and extra damage.", "Use P MS to run through enemies while leaving Q poison trail to win extended trades.", "W to ground enemies then E fling them into it during fights, using R for stats and grievous wounds."], ["Q留下毒迹后E把敌人甩到W粘胶上造成禁锢和额外伤害。", "用P获得移速冲过敌人同时留下Q毒迹，在拉扯中占优。", "W粘住敌人后E甩进粘胶，团战中用R增加属性并施加 grievous wounds。"])
        case "sion": return (["Q를 충분히 충전해 적을 공중에 띄우며 W 보호막으로 피해를 흡수하세요.", "라인에서 E로 미니언을 밀쳐 적 방어력을 낮추고 Q로 강력한 타격을 주세요.", "R로 긴 거리 돌진해 적을 띄우고 P로 죽은 뒤에도 지속 피해를 주며 사이드를 공략하세요."], ["Fully charge Q to knock up enemies while using W shield to absorb damage in trades.", "E through minions to reduce enemy armor then follow with charged Q for big damage.", "R long distance to knock up priority targets, then use P zombie form to keep pressuring sidelanes."], ["充分蓄力Q击飞敌人，同时用W护盾吸收伤害。", "E击飞小兵降低敌方护甲后接蓄力Q打出高额伤害。", "R长距离冲撞击飞优先目标，P死亡后继续用僵尸形态带线收割。"])
        case "sivir": return (["Q를 던져 부메랑 피해를 주고 W로 평타를 튕겨 추가 피해를 주세요.", "적 챔피언 공격 시 P로 이동 속도를 얻어 E 주문 방어막과 함께 안전한 교환을 하세요.", "R로 아군 전체 이동 속도를 높여 한타 진입을 도우며 Q로 쿨타임을 줄이세요."], ["Throw Q boomerang for double damage then W to bounce autos onto multiple targets.", "Attack champions to proc P MS and use E to block key spells for safe trades.", "R to give your team MS for engages, reducing your cooldowns with autos during the fight."], ["扔Q回旋刃双程伤害后W弹射普攻打多目标。", "攻击英雄触发P移速，用E挡技能安全换血。", "R给全队移速助攻进场，团战中普攻降低技能冷却。"])
        case "skarner": return (["Q로 평타 강화 후 던져서 폭딜을 넣으세요.", "정글에서 E로 벽 넘어가 갱킹 타이밍을 노리세요.", "한타에서 R로 적 캐리 끌어 팀에 넘기세요."], ["Empower autos with Q then throw boulder for burst.", "Use E through walls for surprise jungle ganks.", "R drag enemy carry into your team during fights."], ["用Q强化普攻再投掷巨石打爆发。", "用E穿墙打野抓人把握时机。", "团战R拖后排进己方火力范围。"])
        case "smolder": return (["Q 스택 쌓아 기본기 강화 후 평타를 넣으세요.", "라인전에서 W로 적 챔프 맞춰 폭발 피해를 주세요.", "한타에서 E로 가장 약한 적을 집중 포격하세요."], ["Stack P then use empowered Q for strong trades.", "Hit W on champions to trigger explosion damage.", "E targets lowest HP enemy for focus fire in fights."], ["叠P后用强化Q换血。", "W命中英雄触发爆炸伤害。", "E锁定最低血量敌人集火。"])
        case "sona": return (["Q로 두 명 타격 후 아군 평타 강화 오라를 주세요.", "라인에서 W로 체력 회복하며 견제 피해를 줄이세요.", "한타에서 R로 적들을 스턴 걸어 진입을 막으세요."], ["Q hits two targets then grant ally damage aura.", "W heal to sustain while trading poke in lane.", "R stun multiple enemies to stop their engage."], ["Q打两名敌人后给友军伤害光环。", "W回血同时降低换血损失。", "R晕多个敌人阻止对方进场。"])
        case "soraka": return (["Q로 별 떨어트려 피해 주고 체력 회복하세요.", "W로 체력 희생하며 아군을 지속 치유하세요.", "한타에서 R로 아군 전체 체력을 한 번에 채우세요."], ["Q to damage and heal yourself on champion hit.", "Sacrifice HP with W to keep allies topped up.", "R global heal to save team in big fights."], ["Q命中英雄回血并造成伤害。", "W牺牲自身血量持续奶队友。", "R全图回血救团。"])
        case "swain": return (["Q 여러 발 맞춰 피해 증폭 후 W로 영혼 조각을 얻으세요.", "라인에서 E로 속박 후 끌어당겨 교환 우위를 점하세요.", "한타에서 R로 주변 적 체력 흡수하며 유지하세요."], ["Land multiple Q bolts then W for soul fragments.", "E root then pull for winning skirmish trades.", "R drain nearby enemies to sustain in fights."], ["多发Q叠伤后W拿灵魂碎片。", "E定身后拉人打赢换血。", "R吸血维持团战续航。"])
        case "sylas": return (["Q로 교차 지점 둔화 후 E2로 끌어당겨 W로 체력 회복하세요.", "라인에서 Q 평타 콤보로 딜교 후 W로 체력 유지하며 R로 핵심 궁극기 훔치세요.", "한타에서 E로 측면 진입해 적 R 강탈 후 포지셔닝으로 연계 CC를 유도하세요."], ["Q to slow at intersection then E2 pull into W for burst heal.", "Laning Q poke then W trade to sustain while using R to steal key ults.", "Flank with E in teamfights to hijack enemy R then chain CC from good position."], ["用Q在交点处减速，再E2拉扯敌人接W回血。", "对线用Q消耗后W换血回血，并用R偷取关键大招。", "团战用E侧面切入偷取敌方R，站位连控收割。"])
        case "syndra": return (["Q로 구체를 소환한 뒤 W로 집어 E로 밀어 기절을 유도하세요.", "라인에서 Q를 여러 개 배치해 W로 구체를 던지며 지속 압박하세요.", "한타에서 R로 구체를 모두 쏟아부어 적 챔피언을 집중 포격하세요."], ["Spawn Q spheres then W throw and E knock for stun setup.", "Laning place multiple Qs then W throw them to pressure continuously.", "Teamfight R to bombard the target with all stored spheres for burst."], ["先Q生成黑球，再W扔球接E推击晕。", "对线多放Q球后W扔球持续消耗。", "团战R将所有黑球轰向目标收割。"])
        case "tahmkench": return (["Q로 3중첩 쌓은 후 W로 다이브해 적을 기절시키세요.", "라인에서 Q 혀로 견제하며 E로 피해 저장 후 실드 전환하세요.", "한타에서 R로 아군 보호하거나 적을 삼켜서 사이드 압박하세요."], ["Stack Q to 3 then W dive to stun the target.", "Laning Q poke and build E stacks to convert into shield.", "Teamfight R to devour ally for safety or enemy to enable side pressure."], ["Q叠三层后W潜水击晕目标。", "对线Q舌鞭消耗并用E存伤转盾。", "团战R吞队友保护或吞敌人打单带。"])
        case "taliyah": return (["Q를 Worked Ground에서 강화해 둔화와 피해를 극대화하세요.", "정글에서 P로 벽 근처 이동 속도를 활용해 갱킹 템포를 맞추세요.", "한타에서 R로 긴 벽을 생성해 적 진형을 차단하고 E로 기절 유도하세요."], ["Cast Q on Worked Ground for empowered slow and damage.", "Use P wall speed in jungle to set up gank tempo.", "Teamfight R long wall to split enemy formation then E for stuns."], ["在已耕地上Q扔强化石块减速伤害。", "打野用P墙边移速优势抓人。", "团战R造长墙分割敌方再E引爆晕眩。"])
        case "talon": return (["Q로 근접 치명타를 넣은 후 W로 돌아오는 칼날 둔화를 활용하세요.", "라인에서 E로 지형을 넘어 W-Q 콤보로 빠른 교전을 시도하세요.", "한타에서 R로 은신 진입해 P 출혈을 쌓고 후퇴하며 피해를 주세요."], ["Q melee crit then W return blades for slow and bleed.", "Laning E over terrain into W-Q combo for quick trades.", "Teamfight R stealth flank to stack P bleed then disengage."], ["Q近身暴击后W回旋刀刃减速叠伤。", "对线E翻墙W-Q连招快速换血。", "团战R隐身切入叠P流血后撤退。"])
        case "taric": return (["W로 아군과 연결 후 E와 R을 아군 위치에서 시전하세요.", "P 강화 평타로 Q 충전을 쌓아 라인에서 지속 치유를 유지하세요.", "R를 한타 직전에 미리 사용하여 아군 무적 타이밍을 맞추세요."], ["Link an ally with W then cast E and R from their position.", "Stack Q charges with P-empowered autos to sustain heals in lane.", "Cast R right before teamfights to time ally invulnerability."], ["用W连接盟友后，从盟友位置释放E和R。", "用P强化的普攻叠加Q充能，在线上维持治疗。", "在团战前使用R，让盟友获得无敌效果。"])
        case "teemo": return (["Q를 사용해 적을 실명시킨 후 E 독으로 지속 피해를 주세요.", "W로 이동 속도를 유지하며 풀숲에서 P 은신을 활용하세요.", "R 버섯을 주요 동선에 미리 설치해 적 이동을 차단하세요."], ["Q to blind then apply E poison for sustained damage.", "Use W speed to maintain P stealth in brush for map control.", "Pre-place R mushrooms on key paths to zone enemies."], ["先Q致盲再用E毒持续输出。", "用W加速在草丛维持P隐身控图。", "提前在关键路径放置R蘑菇限制敌方走位。"])
        case "thresh": return (["Q로 적을 끌어온 후 E로 밀어 위치를 제어하세요.", "W 랜턴을 던져 아군을 구출하며 P 영혼을 수집하세요.", "R 박스로 적을 가둔 뒤 Q로 확정 타격하세요."], ["Q pull then E to reposition and control enemies.", "Throw W lantern to save allies while collecting P souls.", "R box to trap then follow up with Q for picks."], ["Q勾人后E推控制位置。", "扔W灯笼救队友同时收集P灵魂。", "R关人后接Q打出击杀。"])
        case "tristana": return (["E 폭발물 장착 후 Q로 공속을 올려 빠르게 폭발시키세요.", "W 점프로 라인에서 킬각을 잡고 E로 견제하세요.", "R로 적을 밀어내며 E 폭발 반경을 두 배로 늘리세요."], ["E bomb then Q attack speed to detonate faster.", "W jump for kill angles in lane while poking with E.", "R knockback to double E explosion radius on targets."], ["E放炸弹后Q提升攻速快速引爆。", "W跳跃线上找杀机并用E消耗。", "R击退敌人使E爆炸范围翻倍。"])
        case "trundle": return (["Q로 AD를 흡수한 후 W 영역에서 평타 딜을 극대화하세요.", "E 기둥으로 적 이동을 막고 R로 방어력을 빼앗으세요.", "R로 적 탱커의 체력과 방어력을 빼앗아 사이드에서 우위를 점하세요."], ["Q to steal AD then maximize autos inside W domain.", "E pillar to block paths then R to steal defenses.", "R steal tank stats to win sidelane duels."], ["Q偷取AD后在W领域内打出最高输出。", "E冰柱阻挡走位再R偷取防御属性。", "R偷坦克属性后在边路取得优势。"])
        case "tryndamere": return (["Q로 격노를 소모해 체력 50% 이하일 때 최대 치유를 받으세요.", "W를 먼저 사용해 적이 등을 돌릴 때 E로 추격하며 딜교하세요.", "R를 체력이 낮을 때 켜서 적을 유인한 뒤 E로 반격하세요."], ["Consume Fury with Q below 50% HP to maximize the heal.", "Lead with W to slow turning enemies then follow up with E.", "Pop R at low HP to bait overcommit then counter with E spins."], ["泰达米尔在血量低于50%时用Q消耗怒气最大化回血。", "先用W减速转身敌人再接E追击换血。", "血量低时开R引诱敌人过分跟进而用E反打。"])
        case "twistedfate": return (["W로 레드 카드를 선택해 미니언 웨이브를 빠르게 정리하세요.", "Q를 미니언에 맞춰 적에게 피해를 주며 라인 유지하세요.", "R로 적 위치를 확인한 뒤 게이트로 사이드에서 진입하세요."], ["Select red card with W to quickly clear minion waves.", "Throw Q through minions to poke while maintaining lane control.", "Use R to reveal then Gate from the side for a flank."], ["崔斯特用W选红牌快速清兵线。", "用Q穿兵打消耗并保持对线。", "用R确认位置后从侧面用门传送切入。"])
        case "twitch": return (["평타로 맹독을 쌓은 뒤 E로 폭발시켜 폭딜을 넣으세요.", "Q로 은신 후 평타 속도 버프를 받아 선공하세요.", "R를 안개 속에서 사용해 원거리에서 적 캐리 저격하세요."], ["Stack Deadly Venom with autos then detonate with E for burst.", "Activate Q to gain camouflage and attack speed for engages.", "Fire R from fog of war to snipe enemy carries at range."], ["图奇用普攻叠毒后用E引爆造成爆发。", "开Q隐身获得攻速后发起进攻。", "从战争迷雾中用R远距离狙击敌方C位。"])
        case "udyr": return (["Q를 먼저 켜고 평타 두 번 후 재시전으로 번개 피해를 주세요.", "W로 보호막을 얻은 뒤 E로 기동성을 확보하며 교전하세요.", "R를 주변 적에게 걸고 재시전으로 추적 피해를 극대화하세요."], ["Start with Q then recast after two attacks for lightning damage.", "Gain W shield then use E for mobility during skirmishes.", "Apply R to nearby enemies then recast to track and amplify damage."], ["乌迪尔先开Q打两下后重施放召唤闪电。", "用W获得护盾再用E提升机动性拉扯。", "用R覆盖附近敌人后重施放追踪收割。"])
        case "urgot": return (["Q로 적을 둔화시킨 뒤 W로 지속 피해를 주세요.", "E로 적 챔피언을 밀어내며 Q를 맞춰 딜교 우위를 점하세요.", "R로 체력이 낮은 적을 처형해 한타를 마무리하세요."], ["Slow with Q then unload W for sustained damage.", "Use E to displace champions and follow up with Q for favorable trades.", "Execute low-HP targets with R to close out teamfights."], ["厄加特先用Q减速再开W持续输出。", "用E撞飞敌人接Q打出换血优势。", "用R对低血量敌人处决结束团战。"])
        case "varus": return (["Q를 최대한 충전한 뒤 W 활성화로 역병을 폭발시켜 최대 피해를 주세요.", "E로 적 원딜을 둔화시키며 치유 감소를 적용해 유리한 딜교를 하세요.", "R을 후열에 맞춰 연쇄 CC를 유발하고 한타에서 적을 고립시키세요."], ["Charge Q fully then activate W to detonate Blight for maximum damage.", "Drop E on the enemy ADC during trades to slow and cut their healing.", "Land R on backline targets to chain immobilizes and create picks."], ["韦鲁斯长按Q蓄力后开启W引爆枯萎箭矢造成最大伤害。", "对线时用E减速敌方ADC并降低其治疗效果以利换血。", "R命中敌方后排触发连锁定身，为团战创造切入点。"])
        case "vayne": return (["Q로 위치를 조정해 W 3중첩을 빠르게 쌓고 E로 벽꽂이를 노리세요.", "Q 평타 후 W 은화살 피해를 입히며 E로 밀쳐내는 패턴으로 교전하세요.", "R로 은신 진입해 후열을 공략하고 사이드에서 스플릿을 유도하세요."], ["Tumble with Q to proc W third hit then E into terrain for stun.", "Q-auto-W proc then E knockback pattern wins short trades.", "R for invis flank, burst the backline and split push sidelanes."], ["薇恩用Q调整位置快速触发W第三次攻击，再用E撞墙眩晕。", "对线用Q普攻叠W真伤后E推开敌人进行换血。", "R开启无敌翻滚切入后排，单带时利用隐身优势收割。"])
        case "veigar": return (["Q로 미니언을 처치해 AP를 영구적으로 쌓고 W로 광역 피해를 주세요.", "E로 적을 가두고 W를 맞춰 킬각을 만들며 라인전을 주도하세요.", "R을 체력이 낮은 적에게 사용해 한타에서 즉시 제거하세요."], ["Farm with Q to stack permanent AP then drop W for poke.", "Trap with E then land W to create kill angles in lane.", "R execute low-HP targets during teamfights for picks."], ["维迦用Q清兵叠加永久法强，再用W打出范围伤害。", "用E禁锢敌人后接W造成伤害，线上制造击杀机会。", "团战中对残血目标释放R直接收割，终结敌方C位。"])
        case "velkoz": return (["Q를 분열시켜 P 3중첩을 쌓고 진성 피해를 터뜨리세요.", "W와 Q로 원거리에서 견제하며 E로 적을 띄워 추가 피해를 주세요.", "R을 적 챔피언에게 연결해 연구를 완료하고 진성 피해로 마무리하세요."], ["Split Q to apply three P stacks then trigger true damage burst.", "Poke with W and Q from range, follow up with E knockup.", "Channel R on champions to research and finish with true damage."], ["维克兹用Q分裂叠满P三层后触发真实伤害爆发。", "线上用W和Q远程消耗，再用E击飞敌人打出连招。", "R锁定敌方英雄完成研究，用真实伤害收割团战。"])
        case "vex": return (["P 공포를 활용해 대시하는 적을 차단하고 Q로 피해를 주세요.", "Q로 견제한 뒤 W로 실드를 얻으며 근접 적을 밀쳐내세요.", "R로 적을 표식하고 재시전으로 돌진해 후열을 제거하세요."], ["Use P fear to interrupt dashes then hit with Q missile.", "Q poke then W for shield and push away nearby enemies.", "Mark with R then recast to dash and delete backline."], ["薇古丝用P恐惧打断敌方冲锋后接Q导弹输出。", "对线用Q消耗再开W获得护盾并击退近身敌人。", "R标记敌方后排后二段冲刺切入，直接收割C位。"])
        case "vi": return (["Q 충전 후 돌진으로 적 밀어내고 W 평타로 방어력 감소와 공격 속도를 챙기세요.", "정글 갱킹 시 Q로 진입하며 E로 후방 피해를 주고 W로 지속 딜교하세요.", "R로 캐리 공중제한 후 사이드에서 스플릿하며 한타 승기를 잡으세요."], ["Charge Q then punch to knock back and apply Denting Blows before W autos for AS and armor shred.", "Use Q to gapclose in ganks then E cleave and W to win extended trades.", "R dive the carry knocking others aside then split sidelane for macro pressure."], ["蓄力Q突进击退敌人后接W普攻破甲提速。", "打野Gank用Q接近后E穿透伤害并W持续换血。", "R切后排击飞目标后单带推进拿下优势。"])
        case "viego": return (["W로 기절시킨 후 Q 평타 두 번으로 체력 흡수하며 P로 시체 장악하세요.", "E 안개 속 은신 후 W 돌진으로 스턴을 걸고 Q로 체력 회복하세요.", "R로 적 챔피언 처형 후 주변 적 밀어내며 한타를 마무리하세요."], ["W stun then double Q on-hit to steal health and possess with P.", "Hide in E mist then W dash stun and Q heal to win skirmishes.", "R execute the carry then knock away allies to close the fight."], ["W晕眩后Q双刀吸血并用P夺取尸体。", "E雾中隐身后W突进晕人接Q回血拉扯。", "R斩杀后排并击退附近敌人收割团战。"])
        case "viktor": return (["Q로 실드와 이동 속도를 얻은 후 E 증강 광선으로 광역 피해를 주세요.", "W 중력장으로 적을 느리게 하며 Q W 콤보로 딜교 우위를 점하세요.", "R 폭풍을 적진 중앙에 배치하고 E 증강 폭발로 광역 피해를 극대화하세요."], ["Q shield and MS then E augmented ray for AoE poke.", "W slow field then QW trade pattern to win lane.", "Place R storm in the middle then E explosion to zone and damage."], ["Q吸取护盾移速后E强化射线打AOE消耗。", "W重力场减速接QW连招换血占优。", "R风暴放中间E爆炸打范围伤害控场。"])
        case "vladimir": return (["Q 체력이 가득 찼을 때 강화 피해와 치유를 활용해 딜교하세요.", "W 무적 상태로 적 둔화시키며 E 체력 소모로 광역 피해를 주세요.", "R 전염병으로 피해 증폭 후 E 폭발로 광역 피해와 치유를 받으세요."], ["Q when full resource for massive damage and heal in trades.", "W pool to dodge and slow then E charged AoE damage.", "R plague to amp damage then E burst for teamfight heal."], ["Q满血时强化吸血打出高额换血。", "W血池无敌减速敌人后E充能AOE伤害。", "R血疫提升伤害后E爆发收割并回血。"])
        case "volibear": return (["Q 돌진 후 평타로 기절시키고 W 두 번째 타격으로 체력 회복하세요.", "E 번개로 둔화와 보호막을 얻으며 Q로 진입해 교전하세요.", "R 착지로 타워 무력화하고 W로 체력 회복하며 탱커 역할을 하세요."], ["Q rush then auto stun followed by second W to heal and mark.", "E lightning slow and shield then Q engage to win trades.", "R leap disable tower then W heal to frontline and split push."], ["Q冲锋普攻晕眩后W二段回血打标记。", "E雷击减速获盾接Q进场打架。", "R跳跃禁塔后W回血当前排推进。"])
        case "warwick": return (["25% 이하일 때 P 회복 3배이므로 Q로 물어 체력 유지하며 싸우세요.", "W로 50% 이하 적 추적해 이동 속도와 공격 속도 활용한 딜교를 하세요.", "R로 제압 후 E 피해 감소와 공포로 한타 어그로를 조절하세요."], ["Bite with Q below 25% HP to triple P healing during trades.", "Press W to hunt sub-50% targets and stack attack speed for extended trades.", "R suppress then E fear to peel and control enemy positioning in fights."], ["血量低于25%时用Q咬击三倍触发P治疗效果。", "按W锁定50%以下敌人获取移速攻速进行换血。", "R压制后接E恐惧控制敌方走位参与团战。"])
        case "wukong": return (["Q 평타로 방어력 감소 후 E로 근두운 급습해 추가 피해를 주세요.", "W 분신으로 어그로 핑퐁하며 P 방어력 중첩을 쌓아 싸우세요.", "R 회전격으로 적을 띄우고 사이드에서 스플릿을 유도하세요."], ["Q armor shred then E dash to spread damage across multiple targets.", "W clone to dodge aggro while stacking P armor during extended fights.", "R spin to knock up and force sidelane split pressure after picks."], ["Q破甲后E突进对多名敌人造成伤害。", "W分身拉扯仇恨同时叠加P护甲参与战斗。", "R大招击飞后在边路单带施压。"])
        case "xayah": return (["Q로 깃털을 깔고 E로 불러들여 광역 속박을 걸어주세요.", "W 공격 속도 버프로 평타 후 P 깃털을 최대한 쌓아 딜을 증폭하세요.", "R로 무적 상태에서 깃털을 추가로 깔아 한타에서 생존하며 딜하세요."], ["Q daggers then E recall for reliable AoE root on grouped enemies.", "W attack speed to generate more P feathers for increased DPS.", "R untargetable to safely drop extra feathers during teamfights."], ["Q投出匕首后E回收造成范围控制。", "W提升攻速叠加P羽毛提高输出。", "R无敌状态下额外投放羽毛参与团战。"])
        case "xerath": return (["Q를 길게 충전해 원거리 견제 후 W 중앙으로 추가 피해를 주세요.", "E 스턴 후 Q로 마나 회복하며 포킹을 유지하세요.", "R로 원거리 포격해 적을 저격하며 사이드 압박을 주세요."], ["Charge Q fully then center W for max poke damage on carries.", "E stun to set up safe Q poke while restoring mana via P.", "R long-range snipes to zone and enable sidelane pressure."], ["蓄力Q后W中心命中造成额外伤害。", "E晕眩后Q远程消耗并通过P回蓝。", "R远程炮击收割并压制边路。"])
        case "xinzhao": return (["Q 세 번째 타격으로 공중에 띄운 후 E로 돌진해 추가 피해를 주세요.", "W로 마크 후 E 돌진 범위를 늘려 킬각을 잡으세요.", "R로 주변 적을 밀어내고 챌린지 대상만 남겨 한타를 정리하세요."], ["Q third hit knockup into E charge for burst on marked targets.", "W mark then E extended range to secure kills on low HP.", "R knock back non-challenged enemies to isolate and clean fights."], ["Q第三下击飞后E突进打出爆发。", "W标记后E增加距离打出斩杀。", "R击退非挑战目标清理团战。"])
        case "yasuo": return (["Q 2스택 쌓은 후 E 대시 중 원형 Q로 광역 피해를 주세요.", "W 바람장막으로 적 원거리 스킬 막으며 Q 평타로 딜교하세요.", "R로 공중 적에게 진입해 한타 어그로를 끌어주세요."], ["Stack Q twice then cast it during E dash for circular AoE damage.", "Use W Wind Wall to block ranged abilities while trading with Q autos.", "R onto airborne targets to engage and draw aggro in teamfights."], ["Q叠2层后E突进中释放圆形Q打出范围伤害。", "用W风墙挡住远程技能，同时用Q普攻换血。", "R突进浮空目标，吸引团队战火力。"])
        case "yone": return (["Q 2스택 후 돌진으로 적을 띄우고 W 원뿔 피해를 주세요.", "E 영혼해방으로 이동 속도 얻으며 Q로 견제하세요.", "R로 후방 적을 끌어당겨 한타 진입을 주도하세요."], ["Stack Q twice then dash forward to knock up and follow with W cone.", "Use E Soul Unbound for movespeed and poke with Q during the duration.", "R behind the backline to pull enemies and start the fight."], ["Q叠2层后突进击飞敌人并接W扇形伤害。", "E灵魂解放获得移速，用Q进行消耗。", "R从后排切入拉扯敌人，主导团战。"])
        case "yorick": return (["Q 다음 평타로 피해와 체력 회복을 동시에 하세요.", "E 안개로 적 방어력 낮추고 미스트 워커를 보내세요.", "R 메이든 소환 후 사이드 라인에서 압박하세요."], ["Use Q empowered auto to deal bonus damage and heal yourself.", "E Mourning Mist to shred armor then send Mist Walkers forward.", "Summon R Maiden and pressure sidelanes for split-push wins."], ["Q强化普攻打出额外伤害并回血。", "E哀悼迷雾降低护甲后派小兵推进。", "R召唤女妖后在边路单带施压。"])
        case "yunara": return (["Q로 공격 속도와 광역 피해를 얻어 라인 클리어하세요.", "W 투사체로 적을 둔화시키며 E 이동 속도로 추격하세요.", "R 초월 상태에서 W 레이저로 한타 피해를 극대화하세요."], ["Q grants attack speed and splash damage for fast wave clear.", "W projectile to slow targets then E movespeed to chase.", "R Transcendent state turns W into laser for massive teamfight damage."], ["Q获得攻速和溅射伤害快速清线。", "W投射物减速敌人后E移速追击。", "R超凡状态下W激光在团战中打出高伤。"])
        case "yuumi": return (["Q 투사체를 1.35초 이상 충전해 강화 둔화를 주세요.", "W로 최애 아군에게 붙어 보호막과 치유를 제공하세요.", "R 채널링 중 E로 이동하며 아군을 치유하세요."], ["Charge Q at least 1.35s for empowered slow on the target.", "W attach to your Best Friend to grant extra heal and shield power.", "Channel R while using E to move and keep healing allies."], ["Q至少蓄力1.35秒打出强化减速。", "W附着挚友提供额外治疗护盾强度。", "R引导期间用E移动并持续治疗队友。"])
        case "zaahen": return (["Q 평타로 P 결의를 빠르게 쌓은 뒤 W로 끌어당겨 E로 진입하세요.", "정글 갱킹 시 Q2로 띄운 후 W로 끌어당겨 평타를 연계하세요.", "한타에서 R로 중앙 진입 후 Q와 W로 광역 피해와 회복을 노리세요."], ["Build P stacks with Q double hits before using W pull into E dash.", "Jungle ganks: land Q recast knockup then W pull for follow-up autos.", "Teamfights: drop R into the center to heal off W and Q damage."], ["用Q叠P的决心再接W拉扯进E突进。", "打野gank先Q2击飞再W拉近打输出。", "团战R落入人群用W和Q吸血收割。"])
        case "zac": return (["E로 착지한 뒤 Q로 적을 붙잡아 W 폭발 피해를 극대화하세요.", "정글링 시 P 세포를 회수하며 W로 몬스터 체력 비례 피해를 주세요.", "한타에서 R 네 번 바운스로 적을 띄우고 Q로 아군에게 던지세요."], ["E into Q grab then W for max %HP damage on the pulled target.", "While jungling, pick up P blobs to stay healthy and spam W clears.", "Teamfights: R bounce chain into Q throws to disrupt backline."], ["E落地后Q抓人再W打百分比伤害。", "打野时回收P的血块保持血量用W清野。", "团战R四次弹跳后Q把人扔向队友。"])
        case "zed": return (["W 그림자를 미리 배치한 뒤 Q와 E로 그림자 평행 피해를 주세요.", "라인전에서 P 약자 멸시를 노려 W 그림자 교환 후 E로 슬로우 주세요.", "한타에서 R 표식 후 Q와 E 그림자로 광역 피해를 극대화하세요."], ["Pre-place W shadow then Q and E for parallel shadow damage.", "Lane: proc P on low HP with W shadow trade then E slow.", "Teamfights: R mark then use Q and E shadows for AoE burst."], ["先W放影子再Q和E打影子平行伤害。", "对线用W影子换血触发P再E减速。", "团战R标记后Q和E影子打AOE爆发。"])
        case "zeri": return (["Q 집중 사격으로 P 배터리를 충전한 뒤 E로 벽을 타고 진입하세요.", "라인전에서 W 레이저로 견제 후 Q로 평타 피해를 누적하세요.", "한타에서 R 과충전 후 Q 삼연사를 이용해 이동 속도를 유지하세요."], ["Charge P with Q then E dash over terrain for flank engages.", "Lane: poke with W laser then stack Q damage on the target.", "Teamfights: R overcharge and maintain MS with chained Q hits."], ["Q充P的电池再E翻墙切入。", "对线W激光消耗后Q叠伤害。", "团战R过载后Q三连发保持移速。"])
        case "ziggs": return (["Q 반동 폭탄으로 P 도화선을 줄이며 W로 라인 푸시를 하세요.", "라인전에서 E 지뢰로 견제 후 W로 적을 밀어내 킬각을 보세요.", "한타에서 R로 후방에서 광역 피해를 주며 사이드 압박을 유지하세요."], ["Spam Q to reduce P cooldown then W to push waves fast.", "Lane: E mine poke then W knockback for kill pressure.", "Teamfights: R from afar for AoE while splitting sidelanes."], ["Q减P冷却再W快速清线。", "对线E地雷消耗后W击退找斩杀。", "团战R从后方打AOE同时带线。"])
        case "zilean": return (["Q를 던진 후 W로 쿨타임을 줄여 Q를 재사용해 폭발로 기절을 유발하세요.", "라인에서 Q를 적에게 붙인 뒤 E로 이동 속도를 낮춰 폭탄 피해를 극대화하세요.", "한타에서 R을 핵심 아군에게 미리 걸어 치명적 피해를 되돌리세요."], ["Throw Q then W to reset Q cooldown and detonate for a stun.", "Land Q on enemy then E to slow while the bomb ticks for max damage.", "Pre-cast R on key allies before lethal damage in teamfights."], ["先扔Q再用W重置Q冷却，再次Q引爆造成晕眩。", "对线Q命中敌人后接E减速，让炸弹最大化伤害。", "团战前把R挂在核心队友身上防止致命伤害。"])
        case "zoe": return (["Q를 길게 직선으로 날려 최대 피해를 주세요.", "W로 적 서머너 스펠을 훔쳐 추가 미사일로 딜교하세요.", "E로 적을 재운 뒤 Q로 배율 피해를 입히세요."], ["Launch Q in a long straight line for maximum damage.", "Steal enemy summoner spells with W to fire extra missiles in trades.", "Sleep with E then hit with empowered Q for doubled damage."], ["让Q直线飞行更久以造成最高伤害。", "用W偷取敌方召唤师技能打出额外飞弹换血。", "先E让敌人入睡再接Q打出双倍伤害。"])
        case "zyra": return (["씨앗 근처에서 Q를 사용해 가시 식물을 생성하세요.", "라인에서 W로 씨앗을 심은 뒤 E로 뿌리를 휘감아 속박하세요.", "한타에서 R을 적 무리에 맞춰 식물을 강화하고 에어본을 유발하세요."], ["Cast Q near seeds to grow Thorn Spitters for extra damage.", "Plant W seeds then E to root and spawn Vine Lashers in lane.", "Drop R on grouped enemies to empower plants and knock up."], ["在种子附近放Q生成尖刺花提供额外输出。", "对线先W种下种子再E缠绕生成藤蔓鞭笞者。", "团战R砸在敌人堆里强化植物并击飞。"])
        default: return nil
        }
    }
}

extension Champion {
    func localizedGeneralTips(_ lang: AppLanguage = .current) -> [String] {
        GameDataL10n.generalTips(championID: id, koFallback: tips, lang: lang)
    }
}

extension Champion {
    func localizedTier(_ lang: AppLanguage = .current) -> String {
        switch lang {
        case .ko:
            return tier
        case .en:
            return tier.replacingOccurrences(of: "티어", with: "").trimmingCharacters(in: .whitespaces).isEmpty
                ? tier
                : "Tier \(tier.replacingOccurrences(of: "티어", with: ""))"
        case .zhHans:
            return tier.replacingOccurrences(of: "티어", with: "").trimmingCharacters(in: .whitespaces).isEmpty
                ? tier
                : "T\(tier.replacingOccurrences(of: "티어", with: ""))"
        }
    }
}

extension GameDataL10n {
    static func tier(_ koTier: String, lang: AppLanguage = .current) -> String {
        let num = koTier.replacingOccurrences(of: "티어", with: "").trimmingCharacters(in: .whitespacesAndNewlines)
        guard !num.isEmpty else { return koTier }
        switch lang {
        case .ko: return "\(num)티어"
        case .en: return "Tier \(num)"
        case .zhHans: return "T\(num)"
        }
    }
}
