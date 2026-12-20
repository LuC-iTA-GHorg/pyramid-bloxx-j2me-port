# Pyramid Bloxx – unofficial native SDL2 port of the J2ME game

Stack the blocks, raise the pyramids, build an empire on the Nile. *Pyramid Bloxx* is a Java phone game by Digital
Chocolate and Sumea, a sister game of *Tower Bloxx*. This project runs it **natively on 64-bit Windows**: no emulator,
no virtual machine, no JVM.

How it works: at build time the game's classes, taken from **your** JAR, are translated to C and compiled with
**[j2me-engine](https://github.com/LuC-iTA-GHorg/j2me-engine)**, a J2ME runtime written from scratch in C and SDL2.
The game logic is the original one, not a remake, so the game plays like the phone version, in a resizable HD window.

> **You need your own copy of the original game.** This repository contains **no game data, no original code,
> no decompiled code and no original assets** (see [Notice and license](#notice-and-license)).

## Status

**Work in progress.** The game builds and runs, with menus, sound and saves; Quick Game plays. Still to do: a full
pass of Build Empire and a comparison with the original on an emulator. The game never goes online: network
features (online scores, SMS) always fail, as on a phone without network.

## Building

You need Windows 10 or 11 (64-bit), git, and the JAR of version 1.0.40 (`pyramidblo_s4v92x6z.jar`). `build.bat`
checks its SHA-256 (`8641a86124557e7a1a86f8668162569b44f767168bc9bc30d7956f1c92cccb02`).

```bat
git clone --recursive https://github.com/LuC-iTA-GHorg/pyramid-bloxx-j2me-port.git
cd pyramid-bloxx-j2me-port
rem copy your JAR here (or set GAME_DATA to its folder), then:
build.bat
```

The first time, `build.bat` offers to download the portable build tools into `engine\tools\` (GCC, SDL2, a
SoundFont; about 100 MB). It lists every URL, size and SHA-256 first, and installs nothing on the system.
Output: `build\pyramidbloxx.exe`. `make_dist.bat` gathers a playable folder in `dist\`. **Do not publish `build\`
or `dist\`**: they contain files derived from the game.

## Playing

Run `build\pyramidbloxx.exe`. The arrows move, Enter or Space drops a block, F1 and F2 (or Esc) are the phone's soft
keys, and F11 toggles full screen. The mouse works too. All options: [`engine/docs/LCDUI.md`](engine/docs/LCDUI.md).

### Secret code: 2624368 (ANCIENT)

The original game hides a cheat code. The code is part of the game itself; the port adds nothing.

- **Where**: best on the main menu. It works on any menu screen (a submenu, the pause menu too), not while playing.
- **What to type**: `2 6 2 4 3 6 8`, or simply `A N C I E N T` on the PC keyboard (the letters act as the phone
  keypad; `--letter-keys 0` turns that off). The number row and the numeric keypad both work, with Num Lock on or
  off; the arrow keys do not. Any other key except the soft keys starts the code over. No time limit, but type at
  an ordinary pace: the game reads one key per frame and can miss keys typed in a quick burst.
- **The word**: the game stores only the digits. *ANCIENT* is just an easy way to remember them (the story speaks
  of the Ancient Gods); any word on the same keys works the same, for example *AMBIENT*.
- **Confirmation**: the game shows *Cheats Enabled*. Press the right soft key (F2 or Esc) to go back.
- **Side effect**: on a menu the keys 2 and 8 also move the highlight, and 4 and 6 change the highlighted setting.
  On the pause menu, typing the code also switches Vibration and can change the Volume; check them afterwards.
- **Effect**: in Quick Game, `*` climbs up to ten floors and `#` adds 100 points. In Build Empire, `*` on the map
  unlocks every site and block, and `*` and `#` become building shortcuts. `0` pauses a game in progress.
- **But**: nothing is saved (neither the empire nor the high scores). Earlier saves stay as they were. The code
  lasts until the game exits; the next start is normal again.

## Notice and license

This is an **unofficial**, non-commercial fan project for game preservation and interoperability, **not affiliated
with, endorsed by or sponsored by** Digital Chocolate, Inc., Sumea or any later owner of the game. *Pyramid Bloxx*,
*Tower Bloxx*, *Digital Chocolate*, *Sumea*, *Java*, *J2ME* and the related names are trademarks of their respective
owners, mentioned only to identify the game this port is compatible with. To use this software you must own the
original game.

This repository holds only build scripts and this file; the engine (`engine\`, a separate repository) is written
from scratch.

No license has been chosen yet for the code of this project: until then, all rights are reserved by its
author. The game, its names and its data belong to their respective owners.
