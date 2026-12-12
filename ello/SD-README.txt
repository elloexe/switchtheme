Ello - a restyled, privacy-trimmed build of CardsNX
====================================================

Ello is based on CardsNX by ad3333m (https://github.com/ad3333m/CardsNX),
which started from SwitchU by PoloNX. It is free software under the GNU
General Public License v3.0 (LICENSE.txt in this folder). It comes with
NO WARRANTY. Source code of this build: https://github.com/elloexe/switchtheme

INSTALL
  1. Atmosphere is required (built and set up for firmware 21.2.0).
  2. Copy the contents of Ello-SD.zip to the ROOT of the SD card
     (merge the folders: atmosphere/, switch/, config/).
  3. Restart the console. Ello is your HOME menu.

IF HOME CRASHES OR THE CONSOLE STOPS AT A BLACK SCREEN
  Put the SD card in a computer and delete this folder:
      atmosphere/contents/0100000000001000
  Restart: the stock HOME menu comes back.

WHAT IS DIFFERENT FROM CARDSNX
  - Bug reports are only saved to the SD card (HomeNX-bug-report.zip);
    nothing is uploaded.
  - No weather / IP location lookups (ip-api.com, Open-Meteo removed).
  - Nextendo online-player dots: off by default.
  - Companion phone app relay: off unless you turn it on.
  - No automatic homebrew update checks; Ello's own update button only
    checks when you press it, against the Ello fork (not upstream).
  - Discord, YouTube Music and SteamGridDB stay opt-in, as before.
  - Look: glass style, Dark glass, "Ello Blue" highlight, the
    "Ello Horizon" wallpaper, and the lock screen on with "Ello Lock".
    Change any of it in Settings > Look / Lock screen.
  - A System page (Nintendo page > System): console info, emuMMC or
    sysMMC, and a test that shows whether Nintendo's servers are blocked.
    Nintendo's own System Settings (system update, data management)
    only runs in the stock HOME: turn Ello off in NXToggle for that.
