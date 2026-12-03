# Release notes - source release v1.2

3 December 2026. Game version 1.9.7.20 (Steam build 26934614).

This is the public source and packaging release of the aarch64 Linux port of
**The Binding of Isaac: Repentance+**. It has been tested only on the AISLPC
RG52 Mini so far.

## What is new in v1.2

- **The build entry point is `build.cmd`.** The old `build-rg52.cmd` name made
  the project look tied to one handheld. The autopilot is now
  `tools/build_port.py` (was `tools/rg52_build.py`), and the default output
  folder is `dist_aarch64` (was `dist_darkos_rg52mini`).
- **New [COMPATIBILITY.md](COMPATIBILITY.md).** It lists the hard requirements
  (AArch64 with CRC32, glibc >= 2.29, SDL2/KMSDRM, EGL + GLES 3.0, ALSA, RAM)
  and the devices that should work in theory: RK3562/RK3566/RK3568, H700,
  RK3326, RK3399, A133/PowerVR, Raspberry Pi 4/5 and other aarch64 SBCs.
- **The docs no longer call the port "for the RG52 Mini".** It is an aarch64
  Linux port; the RG52 Mini is the tested device. No other device has been
  tried.
- **Corrected settings names.** The render thread is `ISAAC_NATIVE_GLQ` (on by
  default, `=0` disables it), not `ISAAC_NATIVE_GLQ_WINDOW`; there is no
  `ISAAC_NATIVE_SCALE` setting. The internal frame is fixed at 960x540 and
  letterboxed to the panel.
- The game folder is still not hash-checked. Only the PE image is checked at
  build time, because the recompiled addresses belong to it.

## What is included

- `packaging/IsaacRepentance.sh` - the launcher.
- `packaging/isaac-repentance/port.json` - PortMaster metadata, schema 4.
- `packaging/isaac-repentance/gameinfo.xml` - EmulationStation metadata.
- `packaging/isaac-repentance/cover.png` - text-only cover, no game art.
- `packaging/isaac-repentance/licenses/` - GPL-3.0 and library licences.
- `sources/isaac-switch-native/` - the host, the version overlays, the
  autopilot (`build.cmd`, `tools/build_port.py`), the build scripts and the
  darkos packaging.
- `COMPATIBILITY.md` - requirements and the theoretical device list.
- `docs/DEVICE-NOTES.md` - RG52 measurements and settings.
- `BUILDING.md` - how to reproduce the build from a legally obtained copy.

## What is not included

- The recompiled `isaac.aarch64` binary.
- The `isaac.segs.bin` memory image.
- The game's `guest/` folder (`resources/` and `savedatapath.txt`).
- Gameplay screenshots or artwork.

These are game-derived and are not distributed here. Build them from your own
copy; see `BUILDING.md`.

## Tested result

On an AISLPC RG52 Mini with dArkOS, 1280x720:

- `sha256sum -c` on the deployed card folder: every line OK;
- 300 frames presented, 0 GL errors, no crash, launcher exit 0;
- steady state 16.5-17.6 ms per frame (about 57-60 fps) at the internal
  960x540 buffer upscaled to 1280x720, measured over 1800 frames on the
  previous 1.9.7.17 build with the same host code;
- CPU and GPU governors raised to `performance` by the launcher;
- render thread enabled (`ISAAC_NATIVE_GLQ=1`), vsync off.

The card test ran under the M3 launcher shell, not EmulationStation; the port
does not depend on either.

## Upgrading from v1.1

The payload layout is unchanged (`ports/IsaacRepentance.sh` and
`ports/isaac-repentance/` with `guest/`). Only the repository file names and
the documentation changed; an existing v1.1 build keeps working. If you use
the default output folder, the next build writes `dist_aarch64` instead of
`dist_darkos_rg52mini`.

## Legal

The game and all files derived from it are copyright Edmund McMillen,
Florian Himsl and Nicalis, Inc. They are not part of this release. The port's
own code is GPL-3.0-or-later; see `LICENSE`.

This is an unofficial fan port, not affiliated with or endorsed by the rights
holders, Valve or the PortMaster project.
