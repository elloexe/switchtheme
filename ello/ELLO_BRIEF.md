# Ello — build brief for Claude Code

Build "Ello": a restyled, privacy-trimmed fork of CardsNX (https://github.com/ad3333m/CardsNX,
GPL-3.0) for a Switch on Atmosphère, firmware 21.2.0. Deliver a ready SD-card zip
(paste onto the SD root) plus the modified source, as GPL-3.0 requires.

## Toolchain
Install devkitPro (devkitA64 + libnx, switch-* portlibs as needed) and xmake, then follow
the README's build steps (`git clone --recursive`, `xmake f -p cross -m release -a aarch64
--toolchain=devkita64 ...`). Reproduce the official `HomeNX-full.zip` layout
(atmosphere/contents/0100000000001000, switch/SwitchU, switch/NXToggle, switch/CardsNX, hbmenu.nro).

## Remove or turn off by default
- Bug-report upload to homenx.pages.dev/api/report (Library.cpp sendBugReport): remove the upload; keep saving the zip to the SD card.
- Weather IP lookup via ip-api.com (and Open-Meteo): remove, or default off with no IP lookup.
- Nextendo online-player dots (nextendo.network): default off.
- Companion app relay (homenx.pages.dev/app): default off.
- Automatic update checks against GitHub: default off (manual check only, or point to the Ello fork).
- Leave the features the user turns on themselves (Discord, YouTube Music, SteamGridDB pictures) as opt-in.

## Ello style (defaults)
- Name shown in the UI: "Ello" (keep "based on CardsNX by ad3333m" plus the GPL notice in About).
- Look: glass style, Glass = Dark, Accent = a new "Ello Blue" (about RGB 0, 120, 255 focus, cyan highlight 0, 200, 255).
- Background: one wallpaper behind everything = "Ello Horizon.jpg" (ship the files in config/CardsNX/backgrounds/).
- Lock screen: on, picture = "Ello Logo.jpg".
- Boot/splash and app icon: use ello_logo.png (white "ello" on black with a blue glowing horizon).

## Files attached with this brief
- ello_logo.png: the user's logo (1254x1254)
- backgrounds/*.jpg: 1920x1080 Ello wallpapers (Horizon, Horizon Low, Rising, Logo)

## Safety
Firmware 21.2.0. Warn the user that if HOME crashes on boot, deleting
`atmosphere/contents/0100000000001000` restores the stock HOME menu.
