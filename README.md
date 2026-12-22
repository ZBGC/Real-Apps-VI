# Real Apps VI (VISE Edition)

**Rebrands 100% of GTA VI's in-game smartphone — all 18 home-screen apps (36 full-bleed `128x128` / `64x64` icons), in-app splash/header branding (Cash App, Coinbase, AAA), AND custom Miami Vice Sunset / Brickell Skyline wallpapers — cleanly via VISE 0.9.5+ (zero ViceHook, zero `.rpf` edits).**

Part of the **Real Miami Suite**:
- [Real-South-Florida](https://github.com/ZBGC/Real-South-Florida) *(154 real South Florida places, parks, stadiums & highways + 10 custom Miami map blips)*
- [Real-Miami-Signage](https://github.com/ZBGC/Real-Miami-Signage) *(88 3D world signs, Florida plates, police/EMS & Metrorail)*
- **Real-Apps-VI** *(this repo — 100% smartphone home screen, in-app branding & Miami wallpapers)*
- [Real-Brands-VI](https://github.com/ZBGC/Real-Brands-VI) *(45 car makes, 46 models, 41 firearms + 99 `.dgtex`: 82 badges, Chevy gauge, 8 ammo boxes & 8 Miami sports jerseys)*
- [Real-Florida-Overhaul](https://github.com/ZBGC/Real-Florida-Overhaul) *(All-in-One bundle of all 4 mods)*

![Real Apps VI Icons Preview](docs/icons_preview.png)

---

## Included Phone App Rebrands (18 Apps · 36 Home/Small Icons + In-App Branding + 8 Miami Wallpapers)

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
| **Contacts / Phone** | **Phone** | — | `app_icon_contacts` · `app_icon_contacts_small` | `phone` |
| **Settings** | **Settings** | — | `app_icon_settings` · `app_icon_settings_small` | `settings` |

### New in `v1.3.0` (0 Extra Text Slots!)
- **100% Unified Home Screen:** Added matching glossy iOS-style **Phone** (`app_icon_contacts`) and **Settings** (`app_icon_settings`) icons so every single tile on the phone matches seamlessly.
- **In-App Branding (`inapp_assets`):** Replaces the **Cash App** tiled background (`0x402CF0E3091E8C12`) & mini HUD `$` emblem (`0x2EF3AC1CFEFF1484`), **Coinbase** full-screen launch splash (`0x326332501E829C22`), and **AAA Roadside** in-app avatar (`0xB4D73C63634DC0F8`).
- **Custom Miami Phone Wallpapers (`Config.wallpapers_enabled = true`):** Replaces all 8 stock phone lock/home wallpapers with crisp **Miami Vice Sunset** & **Brickell Neon Skyline** wallpapers.

*(Note: GTA VI's in-game phone does not ship a stock Eyefind/Browser app icon in `ttdb_ui.ttpf`; every stock home-screen app that exists in build `1.0.2.1` is covered above.)*

---

## Features
- **100% Home-Screen, In-App & Wallpaper Overhaul (`v1.3.0`):** Replaces all **18** stock phone apps (**36** icons), **4** in-app splash/header textures, and **8** phone wallpapers via VISE 0.9.5's `vise.gameui.picture_load` + `vise.gameui.picture_bind` using **zero extra text slots**.
- **Zero crashes & zero `.rpf` edits:** Cleanly reverts all text, icon, in-app, and wallpaper bindings on unload.
- **Compatible with the full Real Miami Suite:** Defaults to `Config.compact_labels = true` (**54** core app title slots + all **48** visual bindings; set `false` for all 79 labels incl. extended stats/tutorials), freeing headroom so **Real South Florida v1.3.0** (302) + **Real Brands VI v1.3.0** (149 incl. 46 iconic car models!) + **Real Apps VI v1.3.0** (54) all run simultaneously under VISE's 512 global cap (`505 / 512`)!
- **Per-app, icon & wallpaper toggles:** Edit `scripts\lib\real_apps_vi_config.luau` to toggle individual apps, `Config.icons_enabled`, or `Config.wallpapers_enabled`.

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
   [RealAppsVI] v1.3.0 loaded: 54 app label(s) overridden (0 failed)
   [RealAppsVI] v1.3.0 visuals bound: 36 icons + 4 in-app + 8 wallpapers (0 failed)
   ```

---

## Uninstall
Double-click **`Uninstall.bat`**, or delete `scripts\real_apps_vi.luau`, `scripts\lib\real_apps_vi_config.luau`, and `scripts\real_apps_vi_icons\`.

---

## License
MIT License — see [LICENSE](LICENSE). All code and custom icon artwork in this repository are 100% original. All brand names and trademarks belong to their respective owners; for non-commercial offline single-player immersion only.
