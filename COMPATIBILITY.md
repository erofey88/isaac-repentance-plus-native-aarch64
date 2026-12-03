# Compatibility

The shipped build is a plain **ELF64 AArch64 executable**, not a console
image, an NRO or a signed package. It runs on aarch64 Linux with a KMS/DRM
display and an OpenGL ES 3.0 driver. "Console" here means an aarch64 Linux
handheld running a PortMaster-compatible firmware, not a closed platform.

**Only the AISLPC RG52 Mini has been tested.** Everything below is an estimate
from each SoC and firmware; no other device has run the build.

## What the binary needs

| Requirement | Detail |
| --- | --- |
| CPU | ARMv8-A AArch64 with the CRC32 instructions; built with `-mcpu=cortex-a53+crc` |
| libc | glibc >= 2.29; the binary references only `GLIBC_2.17` and `GLIBC_2.29`, and it will not run on musl |
| Display | KMS/DRM, no X11 or Wayland; any KMS mode, the frame is letterboxed to 16:9 |
| GPU | EGL + OpenGL ES 3.0 from the firmware; SDL2/EGL/GLESv2 are not bundled |
| SDL2 | built with the KMSDRM backend and EGL support |
| Audio | ALSA; the launcher sets `ALSOFT_DRIVERS=alsa` |
| Storage | about 1.2 GB free on the card |
| RAM | 2 GB recommended; the guest reserves a 768 MiB heap and the menu RSS is about 0.9-1.0 GB |

The port draws at 960x540 and `present()` fits that into the panel with black
bars, preserving 16:9. On a 4:3 panel (640x480, 720x480) the picture is
640x360 or 720x405 with bars; it is not stretched or cropped.

## Devices that should work

These are the same class of hardware: aarch64, glibc, KMSDRM and GLES 3.0.
They are expected to work but have not been tested.

| SoC | Examples | Notes |
| --- | --- | --- |
| RK3562, 2 GB | **AISLPC RG52 Mini** | **Tested: 300 frames, 0 GL errors, launcher exit 0** |
| RK3566 / RK3568, 2 GB | Anbernic RG353M, RG353V, RG-ARC-D; Powkiddy X55 | Same GPU family (Mali-G52); GLES3 and glibc are present in ArkOS/JELOS/uOS |
| RK3399, 4 GB | Anbernic RG552 | Mali-T860 with GLES 3.1; depends on the firmware's EGL blob |
| RK3588 / RK3588S, 4 GB+ | Orange Pi 5, Radxa Rock 5, similar SBCs | Mesa/KMSDRM; not a handheld, but the same binary |
| Raspberry Pi 4 / 5, 2 GB+ | Pi 4, Pi 5, CM4 | Mesa/KMSDRM; the Pi 4 is the weakest CPU in this group |

## Possible with work

| Class | Examples | Why it is not a "yes" |
| --- | --- | --- |
| H700, 1 GB | Anbernic RG35XX H/Plus/Pro, RG40XX H/V, RG CubeXX, RG28XX | Mali-G31 has GLES 3.2, but 1 GB RAM is tight: zram or swap may be needed, and a heavy room can still hit OOM |
| RK3326, 1 GB | Anbernic RG351M/P/V, RG503; Odroid Go Advance/Super; Powkiddy RGB30, RK2023 | Same memory limit; the CPU/GPU are slower, expect below 57 fps |
| A133, PowerVR, 1 GB | TrimUI Smart Pro, TrimUI Brick | PowerVR GE8300 has GLES 3.2; depends on the firmware blob, glibc and the 1 GB of RAM |
| RK3566, 1 GB | Anbernic RG353PS, RG-ARC-S | GPU is fine; memory is the risk |
| Old glibc | firmware older than ~2021 | glibc < 2.29 cannot load the binary |
| musl firmware | Alpine-based images | the dynamic loader is different |

If a 1 GB device is the target, the practical fixes are a zram/swap setup and
closing everything else before launch. The guest heap is compiled in; reducing
it is a source change, not a setting.

## Will not work

| Platform | Reason |
| --- | --- |
| 32-bit ARM (PS Vita, Miyoo Mini, RG300, etc.) | the binary is AArch64 only |
| GPUs with OpenGL ES 2.0 only (Mali-400, PowerVR SGX) | the host creates an ES 3.0 context |
| Android handhelds (Retroid, Ayn Odin) | no KMSDRM for a normal ELF; a Linux chroot would be needed |
| x86 PCs and Steam Deck | only through box64/FEX; that is not this native build |
| Nintendo Switch | the repository has a separate Switch NRO profile; this file is not an NRO |
| Nintendo 3DS, PSP, Dreamcast, etc. | different CPU architecture and platform |

## Trying it on another device

1. Build on Windows with `build.cmd` (or use a build made for the same game
   version).
2. Copy `ports/IsaacRepentance.sh` and `ports/isaac-repentance/` to the card.
3. Run `sha256sum -c SHA256SUMS.txt` on the device.
4. Start the port and watch `isaac-repentance/log.txt`:
   - `no GLES3 pbuffer config` or an EGL error means the GPU/driver is not
     suitable;
   - `GLIBC_2.29 not found` means the firmware is too old;
   - a kill without a `crash.txt` usually means the OOM killer on a 1 GB
     device.

The 300-frame acceptance run used `ISAAC_MAX_FRAMES=300` and checked
`[native] ... 300 presented frames` plus a zero launcher exit code. The same
check works on any device.
