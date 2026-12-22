# Real Apps VI (VISE Edition)

**Rebrands GTA VI's entire in-game smartphone home screen — 16 real-world apps with BOTH app names AND crisp full-bleed `128x128` / `64x64` icons — cleanly via VISE 0.9.5+ (zero ViceHook, zero `.rpf` edits).**

Part of the **Real Miami Suite**:
- [Real-South-Florida](https://github.com/ZBGC/Real-South-Florida) *(154 real South Florida places, parks, stadiums & highways)*
- [Real-Miami-Signage](https://github.com/ZBGC/Real-Miami-Signage) *(69 3D world signs, 15 live Florida license plates & Miami-Dade Metrorail)*
- **Real-Apps-VI** *(this repo — complete smartphone home-screen apps & icons)*
- [Real-Brands-VI](https://github.com/ZBGC/Real-Brands-VI) *(45 real car makes + 55 real firearm brands/models)*
- [Real-Florida-Overhaul](https://github.com/ZBGC/Real-Florida-Overhaul) *(All-in-One bundle of all 4 mods)*

![Real Apps VI Icons Preview](docs/icons_preview.png)

---

## Included Phone App Rebrands (79 Labels + 32 Home & Small Icons)

| In-Game App | Real-World App | Labels | Home Tile (`128x128`) & Small (`64x64`) Icon Keys | Toggle Key |
|---|---|---:|---|---|
| **RydeMe** | **Uber** | 9 | `app_icon_taxi` · `app_icon_taxi_small` | `uber` |
| **BuckMe** | **Cash App** | 21 | `app_icon_payment` · `app_icon_payment_small` | `cashapp` |
| **WhatUp** | **WhatsApp** | 17 | `app_icon_text_messenger` · `app_icon_text_messenger_small` | `whatsapp` |
| **Snapmatic** | **Instagram** | 5 | `app_icon_social_media` · `app_icon_social_media_small` | `instagram` |
| **WAiNK** | **ChatGPT** | 8 | `app_icon_ai_assistant` · `app_icon_ai_assistant_small` | `chatgpt` |
| **Weather** | **The Weather Channel** | 2 | `app_icon_weather` · `app_icon_weather_small` | `weather` |
| **News / Weazel News** | **Miami Herald** | 3 | `app_icon_news` · `app_icon_news_small` | `news` |
| **Map** | **Google Maps** | — | `app_icon_map` · `app_icon_map_small` | `maps` |
| **Gallery** | **Photos** | 5 | `app_icon_gallery` · `app_icon_gallery_small` | `photos` |
| **Camera** | **Pro Camera** | — | `app_icon_camera` · `app_icon_camera_small` | `camera` |
| **Fitness** | **Apple Fitness** | — | `app_icon_fitness` · `app_icon_fitness_small` | `fitness` |
| **Dating** | **Tinder** | — | `app_icon_dating` · `app_icon_dating_small` | `tinder` |
| **DacityCoin** | **Coinbase** | 2 | `app_icon_crypto` · `app_icon_crypto_small` | `coinbase` |
| **Vice City Real Estate** | **Zillow** | 3 | `app_icon_property` · `app_icon_property_small` | `zillow` |
| **Scooter Bros** | **AAA Roadside** | 4 | `app_icon_vehicle_management` · `_small` | `aaa` |
| **Reminders** | **iOS Reminders** | — | `app_icon_reminder` · `app_icon_reminder_small` | `reminders` |

*(Note: GTA VI's in-game phone does not ship a stock Eyefind/Browser app icon in `ttdb_ui.ttpf`; every stock home-screen app that exists in build `1.0.2.1` is covered above.)*

---

## Features
- **Complete Home-Screen Visual Overhaul (v1.2.0):** Replaces both the `128x128` circular home-screen icons and `64x64` small header/notification icons for all **16** stock phone apps via VISE 0.9.5's `vise.gameui.picture_load` + `vise.gameui.picture_bind`.
- **Zero crashes & zero `.rpf` edits:** Cleanly reverts all text and icon bindings on unload.
- **Compatible with the full Real Miami Suite:** Defaults to `Config.compact_labels = true` (**54** core app title slots + all **32** icons; set `false` for all 79 labels incl. extended stats/tutorials), freeing headroom so **Real South Florida v1.2.0** (302) + **Real Brands VI v1.1.0** (149 incl. 46 iconic car models!) + **Real Apps VI v1.2.1** (54) all run simultaneously under VISE's 512 global cap (`505 / 512`)!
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
   [RealAppsVI] v1.2.1 loaded: 54 app label(s) overridden (0 failed)
   [RealAppsVI] v1.2.1 icons bound: 32 phone icon(s) overridden (0 failed)
   ```

---

## Uninstall
Double-click **`Uninstall.bat`**, or delete `scripts\real_apps_vi.luau`, `scripts\lib\real_apps_vi_config.luau`, and `scripts\real_apps_vi_icons\`.

---

## License
MIT License — see [LICENSE](LICENSE). All code and custom icon artwork in this repository are 100% original. All brand names and trademarks belong to their respective owners; for non-commercial offline single-player immersion only.
