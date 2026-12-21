# Real Apps VI (VISE Edition)

**Rebrands GTA VI's in-game smartphone apps to their real-world counterparts — crash-free and 100% standalone via VISE 0.9.5.**

Part of the **Real Miami Suite**:
- [Real-South-Florida](https://github.com/ZBGC/Real-South-Florida) *(crash-free map & HUD place names)*
- [Real-Miami-Signage](https://github.com/ZBGC/Real-Miami-Signage) *(3D exterior signage `.dgtex` overrides: Kaseya Center, Hard Rock Stadium, E11EVEN, Shell, Chase, Citibank, Wells Fargo, Bank of America, TD Bank)*
- **Real-Apps-VI** *(this repo — in-game phone app rebrands)*

---

## Included Phone App Rebrands (60 Verified Text Labels)

| In-Game App | Real-World App | Labels Overridden | Toggle Key |
|---|---|---:|---|
| **RydeMe** | **Uber** | 9 | `uber` |
| **BuckMe** | **Cash App** | 21 | `cashapp` |
| **WhatUp** | **WhatsApp** | 17 | `whatsapp` |
| **Snapmatic** | **Instagram** | 5 | `instagram` |
| **WAiNK** | **ChatGPT** | 8 | `chatgpt` |

---

## Features
- **Zero crashes & zero `.rpf` edits** — uses VISE 0.9.5's native `vise.gameui.text_override` API (`60` verified global text hashes).
- **Standalone & compatible** — works cleanly alongside phone-app mods like Homestead, VICEHUSTLING, Bank Heist Mod, and Leonida Exchange.
- **Per-app toggles & custom names** — edit `scripts\lib\real_apps_vi_config.luau` in Notepad to disable any app or customize any string (e.g., switch `Uber` to `Lyft`, `Cash App` to `Zelle`, or `ChatGPT` to `Claude`).

---

## Requirements
- GTA VI build **1.0.2.1** (story mode / offline only)
- **VISE 0.9.5 or newer** (`vise_core.dll` + `plugins\vise-luau.asi`) on **VODKA**, **larp**, or **VIctory**

---

## Installation
1. Close the game.
2. Extract the release `.zip` anywhere.
3. Double-click **`Install.bat`** (auto-detects VODKA, or prompts for your runner folder).
   - *Manual install:* copy `bin\scripts\real_apps_vi.luau` and `bin\scripts\lib\real_apps_vi_config.luau` into your VISE `scripts\` folder.
4. Launch GTA VI and check `vise.log` for:
   ```text
   [RealAppsVI] v1.0.0 loaded: 60 text label(s) overridden (0 failed)
   ```

---

## Uninstall
Double-click **`Uninstall.bat`**, or delete `scripts\real_apps_vi.luau` and `scripts\lib\real_apps_vi_config.luau`.

---

## License
MIT License — see [LICENSE](LICENSE). All brand names and trademarks belong to their respective owners; this is a non-commercial fan immersion mod for offline single-player use.
