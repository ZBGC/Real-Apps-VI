# Changelog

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
