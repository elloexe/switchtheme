# Ello build files

Ello is a restyled, privacy-trimmed fork of [CardsNX](https://github.com/ad3333m/CardsNX) (GPL-3.0).
The rest of this repository is CardsNX v2.2 with Ello's changes on top (see `git log`); this folder holds
what is Ello's own.

| File | What it is |
|---|---|
| `ELLO_BRIEF.md` | The brief this build follows |
| `ello_logo.png`, `backgrounds/` | Logo and 1920x1080 wallpapers (shipped in `config/CardsNX/backgrounds/`) |
| `docker-build.sh` | The build, run inside the `devkitpro/devkita64` image (same steps as upstream CI) |
| `package.sh` | Packs `Ello-SD.zip` (and an optional Hekate boot logo) from the build |
| `SD-README.txt` | Shipped on the SD card as `switch/CardsNX/ELLO-README.txt` |

## Build

```bash
git clone --recursive https://github.com/elloexe/switchtheme && cd switchtheme
docker run --rm -v "$PWD":/src -v "$PWD/ello":/b -e HOMENX_BUILD=1 devkitpro/devkita64 bash /b/docker-build.sh
ello/package.sh . out/
```

`out/Ello-SD.zip` goes onto the SD card root.

## Changes from CardsNX

- **Bug reports**: `sendBugReport` no longer uploads to homenx.pages.dev; Settings > About > Make a bug report only
  saves `HomeNX-bug-report.zip` on the SD card.
- **Weather / location**: the ip-api.com and Open-Meteo requests are removed (HomeNX menu's weather widget and
  sunrise auto-theme geolocation).
- **Nextendo dots**: `players` defaults to off.
- **Companion relay**: unchanged default (off until turned on in Settings).
- **Updates**: the automatic homebrew update check at start is off (Homebrew updates > Check again still works);
  the Ello/HomeNX updater checks only on request and points at `elloexe/switchtheme` releases tagged `latest`.
- **Look**: new accent "Ello Blue" (0,120,255 with a 0,200,255 cursor glow) as the default; Dark glass;
  wallpaper `config/CardsNX/backgrounds/Ello Horizon.jpg`; lock screen on, picture `Ello Lock.jpg` (the logo above the clock); the card
  HOME screen is used when `config/CardsNX/frontend.txt` is absent.
- **Name**: "Ello" in the app title, About (with "Based on CardsNX by ad3333m", GPL-3.0 and the source link) and
  the main screens; Ello icon.
- **System page**: a "System" tile on the Nintendo page opens Settings > System: console name, system version,
  Atmosphère, emuMMC or sysMMC, serial, region, battery, temperature, network, storage, time since start, and a
  **Nintendo servers** test (DNS lookups of Nintendo's hosts through Atmosphère's DNS MITM/hosts file; nothing
  connects to Nintendo). Nintendo's own System Settings only exists inside the stock HOME.
- **Look**: navy-tinted glass and background haze, faintly cyan glass edges, a cyan halo round the chosen card and a
  brighter cursor glow.
- **Animations**: Card zoom (with a fading blue edge) is the default launch animation; the card row moves on a
  spring; the lock screen's clock rises further at boot, its horizon breathes and a glow sweeps up on unlock;
  the HOME wallpaper's horizon breathes slowly.
- **Console layout and font**: Settings > Look > Layout > Console (the chosen card big at the left, the game's art
  behind everything); Settings > Look > Font: Inter, Console Sans (Source Sans 3, OFL) or your own font from
  `config/CardsNX/fonts/font.ttf` (+ `font-bold.ttf`). Fonts change at the next restart.

## Apps in the zip

- Sphaira (already in CardsNX, in `switch/CardsNX/bin`) now shows as the first card on the Homebrew page:
  its app store installs other homebrew straight from the Switch.
- In `switch/CardsNX/apps` (where Ello's updater installs too), unmodified, GPL-3.0: Goldleaf 1.2.1 (XorTroll)
  and Switch-NewPipe, a YouTube client (mirusu400). `ello/fetch-apps.sh` downloads them (hash-checked) before
  `package.sh`. Any .nro put in that folder shows on the Homebrew page (NewPipe on the Media page).
