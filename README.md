# Pyramid Bloxx – unofficial native SDL2 port of the J2ME game

*Pyramid Bloxx* is a mobile game by Digital Chocolate written in Java ME (MIDP 2.0). This repository builds a native 64-bit
Windows version of it with **[j2me-engine](https://github.com/LuC-iTA-GHorg/j2me-engine)**, a from-scratch J2ME runtime in C and SDL2,
included as a git submodule (`engine\`). No emulator, no virtual machine, no JVM.

> **You need your own copy of the original game.** This repository contains **no game data, no original code, no decompiled code and no
> original assets**. See [NOTICE.md](NOTICE.md).

## Status

**Work in progress.** The classes of your JAR are translated to C and compiled with the engine into `build\pyramidbloxx.exe`, which runs
the game. The game never goes online: network features (HTTP, SMS) always fail, as on a phone without network.

## Requirements

- Windows 10 or 11, 64-bit, and git.
- Your JAR `pyramidblo_s4v92x6z.jar` (MIDlet version 1.0.40). `build.bat` checks its SHA-256
  (`8641a86124557e7a1a86f8668162569b44f767168bc9bc30d7956f1c92cccb02`).
- About 100 MB for the portable build tools (GCC, SDL2), downloaded only on request by `engine\tools\setup_tools.bat`.

## Building

```bat
git submodule update --init
rem copy your JAR here (or set GAME_DATA to its folder), then:
build.bat
```

`build\` and `dist\` contain files derived from the game: **do not publish them**. `make_dist.bat` collects what is needed to play in `dist\`;
`build.bat clean` deletes `build\`.

## Running

Start `build\pyramidbloxx.exe`. It reads the game's resources from the JAR next to it; `--jar FILE` selects another one. Other options:
`engine\docs\LCDUI.md`.

## License

No license has been chosen yet for the code of this project: until then, all rights are reserved by its author. The game, its names and its
data belong to their respective owners.
