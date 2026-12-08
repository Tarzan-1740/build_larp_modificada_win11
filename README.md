<div align="center">

<img src=".github/assets/banner.svg" alt="Modified LARP build for Windows 11 and NVIDIA RTX" width="100%">

<br>

[![LARP 1.2.4](https://img.shields.io/badge/LARP-1.2.4-ff4f8b?style=for-the-badge)](#-whats-different-from-upstream)
[![Shadow fix](https://img.shields.io/badge/shadow%20fix-PR%20%233121-ffb347?style=for-the-badge)](#-the-shadow-fix)
![Windows 11](https://img.shields.io/badge/Windows-11-0078D4?style=for-the-badge)
![NVIDIA RTX](https://img.shields.io/badge/NVIDIA-RTX-76B900?style=for-the-badge&logo=nvidia&logoColor=white)
![Status: untested on Windows](https://img.shields.io/badge/status-untested%20on%20Windows-6f6496?style=for-the-badge)

**LARP 1.2.4 with the NVIDIA tiled-shadow fix, packaged for Windows 11 with a one-click RTX preset.**

**English** · [Español](README.es.md) · [Linux version →](https://github.com/Tarzan-1740/build_larp_modificada_arch)

[Features](#-features) · [Quick start](#-quick-start) · [Launchers](#-launchers) · [Changes](#-whats-different-from-upstream) · [Verify](#-verify-it-yourself) · [FAQ](#-faq) · [Credits](#-credits)

</div>

> [!WARNING]
> **Untested on Windows.** The same `larp.exe` (identical SHA-256) is tested on Arch Linux with an RTX 4080 under
> Wine: see the [Linux repo](https://github.com/Tarzan-1740/build_larp_modificada_arch). The game is **not**
> included; you need your own copy.

## ✨ Features

- 🧩 **Checkerboard shadows fixed.** PR #3121 plus one line from #432 change how the tiled-shadow shaders are
  translated for NVIDIA GPUs, so sunlit areas stop rendering as a grid of dark and light squares.
- 🎮 **One-click RTX preset.** `0-Jugar-SeriesX.bat` starts with Series X settings, 1440p output, DLSS Quality,
  DLSS Frame Generation 2x and a 60 fps cap.
- 🧠 **VRAM-safe streaming.** A 4,000 MB texture streaming budget (the game ships with 6,236) keeps long sessions
  from filling a 16 GB card.
- 🛠️ **NVIDIA crash fix.** One admin script sets the driver's shader heap for `larp.exe` and avoids `0x887A0005`.
- 🔍 **Auditable.** Every change is listed with its commit, the source is on the `codigo` branch, and every
  binary has a SHA-256.

## 🌗 The shadow fix

<img src=".github/assets/shadow-fix.svg" alt="Before: sunlit ground shows a checkerboard of dark and light tiles. After: clean shadows." width="100%">

<sub>Illustration. On NVIDIA, LARP 1.2.4 drew sunlit areas as a checkerboard of wrongly shadowed tiles. With
PR #3121 they render clean.</sub>

## 📋 Requirements

| | |
|---|---|
| **OS** | Windows 11, 64-bit |
| **GPU** | NVIDIA RTX. DLSS Frame Generation needs an RTX 40 series or newer |
| **VRAM** | 8 GB or more (the shader heap script has presets for 8–10 GB and 12 GB+) |
| **Disk** | About 15 GB free for the shader cache |
| **Game** | Your own copy: the folder that contains `game_scarlett_master.exe` |

## 🚀 Quick start

1. **Download.** Use **Code → Download ZIP** (or `git clone`) and extract it to a drive with about 15 GB free.
2. **Pick the game.** Run `1-Select-Game-Folder.bat` and choose the folder with `game_scarlett_master.exe`.
3. **Fix the shader heap.** Right-click `2-Fix-NVIDIA-ShaderHeap-RunAsAdmin.bat` → *Run as administrator*. You
   only need to do this once.
4. **Optional:** run `2b-Optional-Defender-Exclusion-RunAsAdmin.bat` as administrator so Defender skips the
   shader cache.
5. **Turn on HAGS and Resizable BAR.** In Windows, turn on *Hardware-accelerated GPU scheduling* (Settings →
   System → Display → Graphics) and restart. In the BIOS, turn on *Resizable BAR*. DLSS Frame Generation needs
   the first, and LARP's guide asks for both.
6. **Play.** Run `0-Jugar-SeriesX.bat`.

> [!TIP]
> The first launch compiles every shader and sits on the menu for several minutes. That only happens once (and
> again after a driver update).

## 🎮 Launchers

| Launcher | Console | Controls | Settings |
|---|---|---|---|
| ⭐ `0-Jugar-SeriesX.bat` | Series X | LARP default | 1440p · DLSS Quality · DLSS FG 2x · 60 fps cap · 4,000 MB streaming |
| `3-Play-SeriesX-KBM.bat`<br>`3-Play-SeriesS-KBM.bat` | X · S | Keyboard and mouse | LARP defaults |
| `4-Play-SeriesX-Gamepad-Xbox.bat`<br>`4-Play-SeriesS-Gamepad-Xbox.bat` | X · S | Xbox controller | LARP defaults |
| `5-Play-SeriesX-Gamepad-PS.bat`<br>`5-Play-SeriesS-Gamepad-PS.bat` | X · S | PlayStation controller | LARP defaults |

If your monitor isn't 1440p, change `LARP_RESOLUTION` inside `0-Jugar-SeriesX.bat`. LARP accepts `3840x2160`,
`5120x1440`, `3440x1440`, `2560x1440`, `1920x1080`, `1664x936` and `1280x720`.

**In-game keys**

| Key | Action |
|---|---|
| <kbd>F10</kbd> | LARP settings: graphics, controls, language (also frees the mouse) |
| <kbd>F9</kbd> | Performance overlay |
| <kbd>F7</kbd> | First person |
| <kbd>Alt</kbd> + <kbd>Enter</kbd> | Fullscreen |

To quit, close the window. Compiled shaders are written in the background and get lost if the process is killed.

## 🔍 What's different from upstream

Base: LARP `release/linux-v1.2.4` (`467490690`). These commits go on top, oldest first. The source is on the
[`codigo` branch](https://github.com/Tarzan-1740/build_larp_modificada_arch/tree/codigo) of the Linux repo.

| Commit | Author | Change |
|---|---|---|
| `f51ff5c` | tarzan | `LARP_INPUT_SCRIPT_FROM_INPUT=1`: input-script timings count from the end of the pipeline hold |
| `27ec7b2` | tarzan | `LARP_LAZY_PIPELINES=1`: build a pipeline at its first draw or dispatch |
| `478befc` | tarzan | With lazy pipelines, compute pipelines are still all built during the menu hold |
| `95ced01` | tarzan | `LARP_PRELOAD_LOAD_BLOBS=1`: build blob-only pipelines straight from their blob |
| `847c0e7` | shapeaep | **PR #3121**: mark the packed cascade tile word with an atomic OR |
| `586377f` | Bruno Magalhães | **PR #3121**: guarded tiled-shadow IR and six routes from #432 |
| `cfb24d5` | shapeaep | **PR #3121**: pair the ten remaining wave32 tile writers, keeping their fallback |
| `244127d` | shapeaep | **PR #3121**: mark both cascade votes and the packed tile word atomically |
| `f06f1be` | tarzan (line by BenjaminEmag) | The `WaveWide` line from #432 for `CS_RTConstantCostShadowsTileClassificationNormalCones` |

The four pipeline patches only turn on through their environment variable, so with defaults they change nothing.
`bin\shader-replace\` was regenerated from this source. Build history: [`CHANGELOG.md`](CHANGELOG.md).

## 🔐 Verify it yourself

Every `.exe`, `.dll` and `.pdb` is listed in [`SHA256SUMS.txt`](SHA256SUMS.txt). To check one in PowerShell:

```powershell
Get-FileHash bin\larp.exe -Algorithm SHA256
```

To build `larp.exe` yourself from the `codigo` branch:

```sh
XWIN_ACCEPT_LICENSE=1 cargo xwin build --release -p larp --target x86_64-pc-windows-msvc
```

<details>
<summary><b>What the two admin scripts change</b></summary>

<br>

- **`2-Fix-NVIDIA-ShaderHeap-RunAsAdmin.bat`** runs `larp.exe nv-profile --mb 2048` (or `--mb 1024` for 8–10 GB
  cards). This sets the shader heap size in the NVIDIA driver profile for `larp.exe` and nothing else. Run
  `bin\larp.exe nv-profile` with no arguments to see the current value.
- **`2b-Optional-Defender-Exclusion-RunAsAdmin.bat`** adds (or removes) **one** Defender exclusion: the
  `cache\pipelines` folder, which only holds compiled shader data. The first start writes about 75,000 small
  files there.

None of the play scripts need administrator rights.

</details>

## ❓ FAQ

<details>
<summary><b>It's stuck on the menu and won't let me press anything</b></summary>

<br>

It's compiling shaders. This happens on the first launch, with a new build and after a driver update. Wait until
it finishes; later starts are quick.

</details>

<details>
<summary><b>It crashes with <code>0x887A0005</code></b></summary>

<br>

Run `2-Fix-NVIDIA-ShaderHeap-RunAsAdmin.bat` as administrator. If you already picked 2048 MiB on an 8–10 GB card,
run it again and pick 1024.

</details>

<details>
<summary><b>Frame generation doesn't turn on</b></summary>

<br>

DLSS Frame Generation needs an RTX 40 series or newer and *Hardware-accelerated GPU scheduling* turned on
(restart after changing it). On older cards, use the `3-…`, `4-…` or `5-…` launchers, which don't use it.

</details>

<details>
<summary><b>Should I use the ultra settings in F10?</b></summary>

<br>

No. The settings in the *Untested* section drew a dot grid on the ground and filled the GPU on Linux, and ray-traced
shadows on ultra hung the game while loading. Leave them at their defaults.

</details>

<details>
<summary><b>Where are the logs and saves?</b></summary>

<br>

Each session writes a log to `logs\`. Saves live in `data\7952987A\`. To continue a save from the Linux build,
copy its `saves` and `storage` folders from `data-larp/7952987A/` into `data\7952987A\` (create it if it's
missing).

</details>

## 📦 What's in the box

```
build_larp_modificada_win11/
├── 0-Jugar-SeriesX.bat            ⭐ recommended launcher
├── 1-Select-Game-Folder.bat       step 1
├── 2-Fix-NVIDIA-ShaderHeap-….bat  step 2 (admin, once)
├── 2b-Optional-Defender-….bat     optional (admin)
├── 3-/4-/5-Play-….bat             LARP's stock launchers
├── SHA256SUMS.txt                 hashes of every binary
└── bin/
    ├── larp.exe, larp.pdb         the compatibility layer and its symbols (built from codigo)
    ├── shader-replace/            replacement shaders (generated from codigo)
    ├── dlss/                      NVIDIA DLSS, DLSS Frame Generation and Streamline
    ├── fsr/                       AMD FidelityFX upscaler
    └── D3D12/                     Microsoft D3D12 Agility SDK 1.620.2 (the version larp.exe asks for)
```

The launchers create `cache\`, `data\`, `logs\`, `mods\` and `game-dir.txt` next to them. Git ignores all of them.

## 🙏 Credits

- **LarpCity and the LARP contributors** for the compatibility layer.
- **shapeaep** and **Bruno Magalhães** for PR #3121, the tiled-shadow fix.
- **BenjaminEmag** for the `WaveWide` line from #432.
- **Tarzan-1740** for the pipeline patches, the presets and this package.
- **NVIDIA** (DLSS, Streamline), **AMD** (FidelityFX) and **Microsoft** (D3D12 Agility SDK) for the redistributable
  components, which keep their own licenses (see `bin\dlss\license.txt`).

## ⚖️ Disclaimer

Not affiliated with or endorsed by Rockstar Games, Take-Two Interactive, Microsoft, NVIDIA or AMD. No game files
are included.
