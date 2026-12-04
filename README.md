# Vantage

**Vantage** is a native macOS SwiftUI League of Legends draft assistant designed for fast, practical champion select decisions — combining 1v1 lane counter matchups, adaptive builds, 5v5 team composition analysis, and on-demand AI tactical briefings.

> **Supported Languages:** 한국어 (Korean) · English · 简体中文 (Simplified Chinese)

![Downloads](https://img.shields.io/github/downloads/hanghae1/Vantage/total)
---

## Screenshots

<!-- docs/screenshots/ 폴더에 캡처 이미지를 넣으면 자동으로 표시됩니다 -->
| 1v1 Lane Counter & Adaptive Build | 5v5 Team Matchup & "ME" AI Briefing |
| :---: | :---: |
| ![1v1 Counter](docs/screenshots/1v1_counter.png) | ![5v5 Analysis](docs/screenshots/5v5_analysis.png) |

---

## Key Features

- **173-Champion Database & Bayesian Counter Matrix**
  - Dynamic Tier 1–5 rankings and Bayesian-adjusted matchup scores across all 5 roles.
  - Instant search with **Korean initial-consonant (초성) matching** (e.g., `ㅇㄹㅇㄴ` → 오리아나), English, and Chinese names.
- **828 Custom 1v1 Counter Guides (100% Top 3 Coverage)**
  - Every top-3 counter recommendation includes tailored runes, core items, boots, summoner spells, optional early counter components, and 3-language matchup tips.
- **Official Riot Data Dragon Sync (Patch 16.23.1)**
  - Synced official champion portraits, splash arts, item/rune/spell icons, and localized nomenclature with local caching and remote JSON patch updates.
- **5v5 Team Matchup Analyzer & 1st-Person AI Briefing**
  - Visual 5v5 loading showcase, early/mid/late power curve breakdown, and synergy checks.
  - Select your own champion (**`ME` badge**) to generate a tailored 1st-person tactical game plan via **OpenRouter** (on-demand only; API key stored locally).

---

## Installation (macOS)

1. Download **`Vantage_v1.0.dmg`** from the [Releases](../../releases) page.
2. Open the `.dmg` and drag **Vantage.app** into your **Applications** folder.
3. Since this personal build is not notarized with a paid Apple Developer certificate, macOS Gatekeeper may block the first launch. Run this once in Terminal to allow it:

```bash
xattr -cr /Applications/Vantage.app
```

Or open **System Settings → Privacy & Security → Open Anyway**.

---

## Tech Stack

- **UI & Architecture:** SwiftUI (Native macOS), Combine
- **Data Pipeline:** Riot Data Dragon CDN + local JSON caching (`matchups.json`) + remote patch sync
- **AI Integration:** OpenRouter Chat Completions API (user-supplied key via `@AppStorage`)

---

## Disclaimer

Vantage isn't endorsed by Riot Games and doesn't reflect the views or opinions of Riot Games or anyone officially involved in producing or managing Riot Games properties.
