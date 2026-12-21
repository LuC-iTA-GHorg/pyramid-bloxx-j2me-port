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

Run `build\pyramidbloxx.exe`. Everything can be played with the mouse alone or with the keyboard alone.

### Controls

The game always asks a yes-or-no question: one key and one mouse button say **yes**, another key and button
say **no**. Where you click does not matter.

| Action | Mouse | Keyboard |
|---|---|---|
| **Yes**: confirm, choose the highlighted menu item, answer "Yes", drop the block | left click | Enter |
| **No**: back, answer "No", pause the game | right click | Backspace (also Esc or F2) |
| Move through menus | wheel up / down | arrows up / down |
| Change a setting (Volume, Vibration...) | — | arrows left / right |
| Drop the block (the game only) | left click | Space (also Enter) |
| Full screen on / off | — | F11 |

- "Yes" presses the centre key of the phone. Pyramid Bloxx treats it like its left soft key everywhere (*Select*,
  *Yes*, *OK*...), so it also answers the sound question at start-up and confirms in menus and messages.
- In the main menu "No" is the game's own *Exit* command: the game asks *Exit game*, and "No" again goes back.
- The game never asks for a name: high scores are saved under its default name.
- Phone keys, if you want them: the digits `0`–`9`, `*`, `#`, F1 (left soft key), F2 (right soft key); the letters
  act as the phone keypad (ABC = 2, DEF = 3...).
- Options (window size, `--mouse 0` to ignore the mouse, and more): [`engine/docs/LCDUI.md`](engine/docs/LCDUI.md).
- **Touch builds** of the game (other JARs than 1.0.40, which `build.bat` does not accept today) take the left button
  as the finger: you tap menu items, soft key labels and buttons where they are drawn. The right button, the wheel
  and the keyboard work as above. In the Digital Chocolate touch build Quick Game ignores taps on the field (drop
  the block with Space or Enter); adaptations by third parties turn the screen into an invisible 3 × 4 keypad.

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
