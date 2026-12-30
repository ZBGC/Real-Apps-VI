# Changelog

## [1.8.4] - 2026-12-30
- **Installer in Chinese:** the installer window has a language menu now (English and Simplified Chinese). Made by [Coalmeow](https://github.com/Coalmeow), thank you!

## [1.8.3] - 2026-12-29
- **The installer** tells you when your VISE is older than 1.2.1.

## [1.8.2] - 2026-12-28
- **App icons are square again.** They were drawn a little too flat since version 1.8.0.
- **The installer** tells you when your VISE is older than 1.1.0, which can leave far buildings black and signs white, and when your launcher also has a Native version, where VISE cannot load signs, badges and pictures yet.

## [1.8.1] - 2026-12-27
- **The installer** tells you when LARP 0.9 cannot see VISE, and when the launcher is on drive G:, where car badges, signs and shoes cannot load.

## [1.8.0] - 2026-12-26
- **Cleaned Square App Icons, Cash App Bank Swap & Wallpapers (Credit: [JustBlan1984](https://github.com/JustBlan1984)):**
  - Cleaned outer edges on **36 square app icons** so they sit flush inside the square selection ring with zero rounded-mask border artifacts.
  - Added **2 new Cash App icons** (`real_apps_vi_cashapp_premium.dgtex` & `_small.dgtex`) turning the purple bank icon into Cash App.
  - Updated all **8 app wallpapers** to align cleanly with the tighter Dynamic Island top status bar (pairs directly with Real iPhone v1.3.0).
- **Synced Script Headers:** updated header comments, `VERSION` string, and `vise.mod.json` to `1.8.0`.

## [1.7.2] - 2026-12-26
- **Synced v3.1.0 Release Alignment:** updated script version headers, `vise.mod.json`, and `Install.bat` to `1.7.2`.

## [1.7.1] - 2026-12-26
- **Synced Script Headers & Persistent User Config:** updated header comments and `VERSION` strings to `1.7.1`, added optional `scripts/lib/user_real_apps_vi.luau` override loading (preserved across updates), and refreshed `Install.bat`.

## [1.7.0] - 2026-12-26
- **VISE v1.0.0 ready:** updated installer to set `text_label_max_overrides = 4096` and `text_label_store_kib = 2048` in `vise.ini`, added schema-valid `vise.mod.json` (`vise.mod.v1`) for VISE Manager installs, and synced version metadata with Real Florida Overhaul v3.0.0.

## [1.6.3] - 2026-12-25
- **Maintenance bump:** refreshed installer metadata and checksums to stay in sync with Real Florida Overhaul v2.9.7.

## [1.6.2] - 2026-12-25
- **Maintenance bump:** refreshed installer metadata and checksums to stay in sync with Real Florida Overhaul v2.9.6.

## [1.6.1] - 2026-12-24
- **New installer.** It finds Tequila as well as VODKA, and the folder it is started from.

## [1.6.0] - 2026-12-24
- **Official icons for all 18 apps:** WhatsApp, ChatGPT with its white background, Instagram, Uber, Cash App, Coinbase, Tinder, Zillow, Google Maps, The Weather Channel, Miami Herald, AAA and Apple's own apps, as rounded squares like on a real iPhone.
- **Inside the apps:** real start screens for Tinder, Zillow, Uber, Cash App, Coinbase and AAA, the WhatsApp chat background, a green Cash App from the card to the savings page, and the iPhone's green and red call buttons.
- **Profile pictures** of real brands on Instagram: Nike, 7-Eleven, Popeyes, Arby's, Checkers, Sprite, Budweiser, Corona, Beck's, Cheetos, TMZ, Topgolf, Miami International Airport, Miami Police and Miami Beach Police.

## [1.5.3] - 2026-12-24
- **New installer:** one window with Install, Update and Uninstall.

## [1.5.2] - 2026-12-23
- **New phone icon:** the green iPhone look, large, small and on the call screen.
- **Chase** picture for the bank contact, and a sharper Apple mark.

## [1.5.1] - 2026-12-22
- **Fix:** the Cash App background and the eight wallpapers had small broken blocks in them. They have been made again.

## [1.5.0] - 2026-12-22
- **Auto 10-Language Localization (`LOCALIZATION::GET_CURRENT_LANGUAGE`):**
  - Automatically detects GTA VI's active language at startup (**EN / FR / ES / DE / PT / IT / PL / RU / JA / KO / ZH-CN / ZH-TW**) via `scripts/lib/real_apps_vi_i18n.luau`.
  - Translates smartphone action prompts & labels (*Book an Uber*, *Open WhatsApp*, *WhatsApp message sent.*, *Weather*, *Photos*, *Uber Trips*, etc.) while keeping global app brands (*Uber, WhatsApp, Instagram, Cash App, ChatGPT, Coinbase, Zillow, Miami Herald*) authentic.
  - Set `Config.language = "auto"` (default) or force any language code in `scripts/lib/real_apps_vi_config.luau`.

## [1.4.0] - 2026-12-21
- **Zero-Overflow Dual-Store Architecture + Native `.dgtex` Phone Visuals (`0` `gameui.text_override` slots, `0` `picture_bind` slots!):**
  - Converted all **48 phone visual overrides** (**36** home/small icons across all 18 apps + **4** in-app branding screens for Cash App, Coinbase & AAA + **8** Miami Vice Sunset / Brickell Neon wallpapers) from `picture_bind` to native **`.dgtex`** overrides in `mods\textures\real-apps\{icons,inapp,wallpapers}\` — completely eliminating VISE's 16-slot `picture_bind` `out_of_memory` limit so 100% of icons, splashes, and wallpapers load every single time! (Also fixed 1-digit hex typo on `camera_small` `0x6182BAD3FA62F297`.)
  - Switched text overrides to VISE's dedicated **`VISE::_SET_TEXT_LABEL`** store (with automatic fallback to `vise.gameui.text_override`) and updated `Install.ps1` to configure `text_label_max_overrides = 1024` + `text_label_store_kib = 1024` in `vise.ini`.
  - Enabled **all 79 phone app labels by default** (`Config.compact_labels = false`) with zero slot pressure on other mods!

## [1.3.0] - 2026-12-21
- **100% Complete Home Screen, In-App Branding & Miami Phone Wallpapers (0 Extra VISE Text Slots!):**
  - **Last 2 Home-Screen Icons:** Added glossy full-bleed iOS-style **Phone / Contacts** (`app_icon_contacts` + `_small`) and **Settings** (`app_icon_settings` + `_small`) — now **18 / 18 apps (36 icons)** unified!
  - **In-App Splash & Header Branding (`inapp_assets`):** Replaces **Cash App** tiled emerald `$` background (`0x402CF0E3091E8C12`) & mini HUD `$` (`0x2EF3AC1CFEFF1484`), **Coinbase** full-screen blue launch splash (`0x326332501E829C22`), and **AAA Roadside** in-app avatar (`0xB4D73C63634DC0F8`).
  - **Custom Miami Phone Wallpapers (`Config.wallpapers_enabled = true`):** Overrides all 8 stock phone lock/home wallpapers with custom **Miami Vice Sunset** & **Brickell Neon Skyline** wallpapers.

## [1.2.1] - 2026-12-21
- Added `Config.compact_labels = true` (default) keeping all **16** phone app titles & primary prompts (**54** slots) + all **32** crisp home/small icons, while moving 25 obscure long tutorial/stats sentences into `Config.extended_apps` (auto-enabled when `compact_labels = false`). Frees 25 VISE slots so **Real Brands VI v1.1.0** can run all **46 iconic real car models** simultaneously inside the full **Real Florida Overhaul** under VISE's 512 cap!

## [1.2.0] - 2026-12-21
- **Complete Phone Home Screen Expansion (+11 Apps / +22 Crisp `128x128` & `64x64` Icons / +19 Labels — Now 16 Apps, 32 Icons & 79 Labels Total!):**
  - **Weather → The Weather Channel** (`app_icon_weather` + 2 labels)
  - **News / Weazel News → Miami Herald** (`app_icon_news` + 3 labels)
  - **Map → Google Maps** (`app_icon_map` iconic 4-color pin)
  - **Gallery → Photos** (`app_icon_gallery` iOS 8-petal rainbow flower + 5 labels)
  - **Camera → Pro Camera** (`app_icon_camera` brushed titanium + sapphire lens)
  - **Fitness → Apple Fitness** (`app_icon_fitness` glowing triple concentric rings)
  - **Dating → Tinder** (`app_icon_dating` coral-orange gradient flame)
  - **DacityCoin → Coinbase** (`app_icon_crypto` + 2 labels)
  - **Vice City Real Estate → Zillow** (`app_icon_property` + 3 labels)
  - **Scooter Bros → AAA Roadside** (`app_icon_vehicle_management` + 4 labels)
  - **Reminders → iOS Reminders** (`app_icon_reminder`)
- Updated `docs/icons_preview.png` with a full 4×4 contact sheet showcasing all 16 home-screen icons.

## [1.1.1] - 2026-12-21
- Scaled all 5 circular phone home-screen icons to full-bleed `128x128` diameter (`0..127`) with larger, bolder inner emblems so they match stock GTA VI phone icons 1:1 in size.

## [1.1.0] - 2026-12-21
- Added custom circular `128x128` phone home-screen icons and `64x64` small header/notification icons for all 5 apps (Uber, Cash App, WhatsApp, Instagram, ChatGPT), bound live via VISE 0.9.5's `vise.gameui.picture_load` + `vise.gameui.picture_bind`.
- Added `Config.icons_enabled` toggle in `scripts/lib/real_apps_vi_config.luau` and clean unbind on script unload.
- Updated `Install.ps1` and `Uninstall.ps1` to install/remove `scripts/real_apps_vi_icons/`.

## [1.0.0] - 2026-12-21
- Initial release for GTA VI 1.0.2.1 + VISE 0.9.5+.
- Rebrands 5 in-game phone apps across 60 verified English text labels (RydeMe -> Uber, BuckMe -> Cash App, WhatUp -> WhatsApp, Snapmatic -> Instagram, WAiNK -> ChatGPT).
