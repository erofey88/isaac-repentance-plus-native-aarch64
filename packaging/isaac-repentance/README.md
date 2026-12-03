## Notes

The Binding of Isaac: Repentance+ as native aarch64 code: the game's own
x86-64 executable was translated to C and compiled for aarch64 Linux. There
is no x86 emulator inside.

**The game files are not included.** You must own The Binding of Isaac:
Rebirth with all DLC up to Repentance+, version **1.9.7.20** (Steam build
**26934614**), and build the port from that copy with `build.cmd`; see
`BUILDING.md` in the repository.

The port has been tested only on the AISLPC RG52 Mini so far. Other aarch64
Linux handhelds with glibc 2.29+, KMSDRM and OpenGL ES 3.0 should work but
have not been tested; see `COMPATIBILITY.md`.

To use an existing build, copy `isaac.aarch64`, `isaac.segs.bin`, `guest/`
and `libs.aarch64/` into `isaac-repentance/`, next to `IsaacRepentance.sh`.
The launcher starts the game directly and does not hash-check the game files.

Saves are written to `isaac-repentance/saves/` and travel with the card.
The launcher enables diagnostics by default: `ISAAC_PERF=1` and
`ISAAC_PERF_SAMPLES=1` write `log.txt` and `prof.txt`; set both to 0 for a
minimal run.

Thanks to Edmund McMillen, Florian Himsl and Nicalis for the game, and to the
`the-browsing-of-isaac` project for the recompilation pipeline this port is
built on.

## Controls

The game reads the pad directly through SDL2 and `gamecontrollerdb.txt`;
`gptokeyb` is stopped before launch so it does not grab the device.

| Button | Action |
|--|--|
| Left stick / D-pad | Move, navigate menus |
| A | Shoot / confirm |
| B | Bomb / cancel |
| X | Use item |
| Y | Use pill/card |
| L1 / R1 | Drop item / swap item |
| Start | Pause |
| Start + Select | Quit the port |

## Compile

The port and the full build instructions are at:

https://github.com/erofey88/isaac-repentance-plus-native-aarch64

The binary is produced from your own copy of the game with `build.cmd`
in the repository root; see `BUILDING.md`.
