# Modified LARP build — Windows 11 (NVIDIA)

**English** · [Español](README.es.md) · Linux version: [build_larp_modificada_arch](https://github.com/Tarzan-1740/build_larp_modificada_arch)

LARP 1.2.4 with the tiled-shadow fix from PR #3121 and a few pipeline patches, packaged the same way as LARP's
Windows release. Comes with a launcher preset for NVIDIA RTX cards: Series X settings, DLSS Quality, DLSS Frame
Generation 2x, a 60 fps cap and a texture streaming budget that keeps 16 GB cards from filling up.

> **Status: untested on Windows.** The same `larp.exe` is tested on Arch Linux + NVIDIA under Wine (see the Linux
> repo). The game is **not** included.

## What's different from upstream LARP

Base: LARP `release/linux-v1.2.4` (`467490690`). Commits on top, oldest first. The source is on the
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
| `f06f1be` | tarzan | The `WaveWide` line from #432 for `CS_RTConstantCostShadowsTileClassificationNormalCones` |

The four pipeline patches are all opt-in through environment variables, so with defaults they change nothing.
The PR #3121 commits fix the checkerboard pattern in sun shadows and lights on NVIDIA GPUs. `shader-replace\` was
regenerated from this source.

Build it yourself (from the `codigo` branch):

```
XWIN_ACCEPT_LICENSE=1 cargo xwin build --release -p larp --target x86_64-pc-windows-msvc
```

Checksums for every binary are in [`SHA256SUMS.txt`](SHA256SUMS.txt). `larp.exe` has the same hash as the one in
the Linux repo.

## What the admin scripts do

- `2-Fix-NVIDIA-ShaderHeap-RunAsAdmin.bat` runs `larp.exe nv-profile --mb 2048` (or 1024 for 8–10 GB cards). This
  sets the shader heap size in the NVIDIA driver profile for `larp.exe`, which prevents `0x887A0005` device-removed
  crashes. It's the only change, and running `larp.exe nv-profile` with no arguments shows the current value.
- `2b-Optional-Defender-Exclusion-RunAsAdmin.bat` adds (or removes) **one** Defender exclusion, for
  `cache\pipelines`, the folder of compiled shaders. Nothing else is excluded.

The play scripts don't need admin rights.

## First run

1. Download the repo (**Code → Download ZIP** or `git clone`) to a drive with free space: the shader cache takes
   about 15 GB.
2. Run **`1-Select-Game-Folder.bat`** and pick the folder that contains `game_scarlett_master.exe`.
3. Right-click **`2-Fix-NVIDIA-ShaderHeap-RunAsAdmin.bat`** → *Run as administrator* (only once).
4. Optional: run **`2b-Optional-Defender-Exclusion-RunAsAdmin.bat`** as administrator.
5. In Windows, turn on **Hardware-accelerated GPU scheduling** (Settings → System → Display → Graphics) and
   restart. In the BIOS, turn on **Resizable BAR**. DLSS Frame Generation needs the first, and LARP's guide asks
   for both.

## Playing

- **`0-Jugar-SeriesX.bat`** (recommended): Series X settings, 1440p output, DLSS Quality, DLSS FG 2x, 60 fps cap,
  4,000 MB streaming budget. If your monitor isn't 1440p, change `LARP_RESOLUTION` inside the `.bat`.
- `3-…`, `4-…`, `5-…`: LARP's stock templates for keyboard and mouse, an Xbox pad or a PlayStation pad, each for
  Series S or Series X, without the tuning above.
- The first launch compiles every shader and sits on the menu for several minutes. Later launches don't.
- In-game keys: F10 settings, F9 overlay, F7 first person, Alt+Enter fullscreen. To quit, close the window.
- Each session writes a log to `logs\`.
- Don't use the *Untested* ultra settings in F10: on Linux they draw a dot grid on the ground and fill the GPU.

## Saves

To bring over a save from Linux, copy `saves` and `storage` from `~/proyectos/gta6-pc/data-larp/7952987A/` to
`data\7952987A\` (create the folder if it isn't there).

## What's in `bin\`

| Path | What it is | From |
|---|---|---|
| `larp.exe`, `larp.pdb` | The compatibility layer and its debug symbols | Built from `codigo` |
| `shader-replace\` | LARP's replacement shaders | Generated from `codigo` |
| `dlss\` | DLSS, DLSS Frame Generation and Streamline (see `dlss\license.txt`) | NVIDIA |
| `fsr\` | FidelityFX upscaler | AMD |
| `D3D12\` | D3D12 Agility SDK 1.620.2, the version `larp.exe` asks for | Microsoft |
