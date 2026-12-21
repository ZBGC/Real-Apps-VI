# Changelog

## [1.1.1] - 2026-12-21
- Scaled all 5 circular phone home-screen icons to full-bleed `128x128` diameter (`0..127`) with larger, bolder inner emblems so they match stock GTA VI phone icons 1:1 in size.

## [1.1.0] - 2026-12-21
- Added custom circular `128x128` phone home-screen icons and `64x64` small header/notification icons for all 5 apps (Uber, Cash App, WhatsApp, Instagram, ChatGPT), bound live via VISE 0.9.5's `vise.gameui.picture_load` + `vise.gameui.picture_bind`.
- Added `Config.icons_enabled` toggle in `scripts/lib/real_apps_vi_config.luau` and clean unbind on script unload.
- Updated `Install.ps1` and `Uninstall.ps1` to install/remove `scripts/real_apps_vi_icons/`.

## [1.0.0] - 2026-12-21
- Initial release for GTA VI 1.0.2.1 + VISE 0.9.5+.
- Rebrands 5 in-game phone apps across 60 verified English text labels (RydeMe -> Uber, BuckMe -> Cash App, WhatUp -> WhatsApp, Snapmatic -> Instagram, WAiNK -> ChatGPT).
