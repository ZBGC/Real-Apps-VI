# Real Apps VI (VISE Edition)

**Rebrands GTA VI's in-game smartphone apps — BOTH app names AND home-screen / header icons — cleanly via VISE 0.9.5+.**

Part of the **Real Miami Suite**:
- [Real-South-Florida](https://github.com/ZBGC/Real-South-Florida) *(crash-free map & HUD place names)*
- [Real-Miami-Signage](https://github.com/ZBGC/Real-Miami-Signage) *(3D exterior signage `.dgtex` overrides: Kaseya Center, Hard Rock Stadium, E11EVEN, Shell, Chase, Citibank, Wells Fargo, Bank of America, TD Bank)*
- **Real-Apps-VI** *(this repo — in-game phone app names + custom home-screen icons)*

![Real Apps VI Icons Preview](docs/icons_preview.png)

---

## Included Phone App Rebrands (60 Labels + 10 Home & Small Icons)

| In-Game App | Real-World App | Labels | Home Tile & Small Icon Keys (`ttdb_ui.ttpf`) | Toggle Key |
|---|---|---:|---|---|
| **RydeMe** | **Uber** | 9 | `app_icon_taxi` (`0xDA894B11C537CEA3`) · `_small` (`0x5258A6679AD39175`) | `uber` |
| **BuckMe** | **Cash App** | 21 | `app_icon_payment` (`0x156F0D13148B5B28`) · `_small` (`0xB0D6B9AC7C0A906E`) | `cashapp` |
| **WhatUp** | **WhatsApp** | 17 | `app_icon_text_messenger` (`0xCD6D915AFE40B53A`) · `_small` (`0x3656CF6A2E116706`) | `whatsapp` |
| **Snapmatic** | **Instagram** | 5 | `app_icon_social_media` (`0x2F76EE0DE2C140A5`) · `_small` (`0x7F9823C73700F193`) | `instagram` |
| **WAiNK** | **ChatGPT** | 8 | `app_icon_ai_assistant` (`0xF697BDD61881D527`) · `_small` (`0x6F2F359F5D2F6DF1`) | `chatgpt` |

---

## Features
- **Custom Phone Home-Screen Icons (v1.1.0+):** Replaces both the `128x128` home-screen circular icons and `64x64` small header/notification icons at runtime using VISE 0.9.5's `vise.gameui.picture_load` + `vise.gameui.picture_bind`.
- **Zero crashes & zero `.rpf` edits:** Uses VISE's native `text_override` and `picture_bind` hooks; cleanly reverts everything on unload.
- **Standalone & compatible:** Works alongside Homestead, VICEHUSTLING, Bank Heist Mod, and Leonida Exchange.
- **Per-app & icon toggles:** Edit `scripts\lib\real_apps_vi_config.luau` to toggle individual apps or set `Config.icons_enabled = false` for text-only mode.

---

## Requirements
- GTA VI build **1.0.2.1** (story mode / offline only)
- **VISE 0.9.5 or newer** (`vise_core.dll` + `plugins\vise-luau.asi`) on **VODKA**, **larp**, or **VIctory**

---

## Installation
1. Close the game.
2. Extract the release `.zip` anywhere.
3. Double-click **`Install.bat`** (auto-detects VODKA, or prompts for your runner folder).
   - *Manual install:* copy `bin\scripts\real_apps_vi.luau`, `bin\scripts\lib\real_apps_vi_config.luau`, and `bin\scripts\real_apps_vi_icons\` into your VISE `scripts\` folder.
4. Launch GTA VI and check `vise.log` for:
   ```text
   [RealAppsVI] v1.1.0 loaded: 60 app label(s) overridden (0 failed)
   [RealAppsVI] v1.1.0 icons bound: 10 phone icon(s) overridden (0 failed)
   ```

---

## Uninstall
Double-click **`Uninstall.bat`**, or delete `scripts\real_apps_vi.luau`, `scripts\lib\real_apps_vi_config.luau`, and `scripts\real_apps_vi_icons\`.

---

## License
MIT License — see [LICENSE](LICENSE). All code and custom icon artwork in this repository are 100% original. All brand names and trademarks belong to their respective owners; for non-commercial offline single-player immersion only.
