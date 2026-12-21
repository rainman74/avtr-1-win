<div align="center">

# AVTR-1

**Windows x64/amd64:** see the [Quick Start](#1--quick-start) and
[Windows setup and tests](#windows-setup-and-tests) below for the standalone
Windows setup, included model/engine bundle, Git LFS and offline usage.

[![Project Page](https://img.shields.io/badge/Project%20Page-AVTR--1-8A2BE2)](https://avaturn-live.github.io/avtr-1-projectpage/)
[![Managed API](https://img.shields.io/badge/Managed%20API-avaturn.live-blue?logo=data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAACAAAAAgCAQAAADZc7J/AAAAIGNIUk0AAHomAACAhAAA+gAAAIDoAAB1MAAA6mAAADqYAAAXcJy6UTwAAAACYktHRAD/h4/MvwAAAAd0SU1FB+oFFA8fAzOfxeUAAAOsSURBVEjHfZVPSFxXFMa/+wYpJGqofxCrhBKcpBMTozGRdFNCSDYtpRFCFu0mWYRgNor54za7JILgspa6SALZl9JCVgndFGqqVWmpmkKjUWGCCiGOzrx376+L++Y5o5Oe1TDvfueec+53vs+oJDAKjJVo1ef6TCf0keokbehfzeg3/WCWJVJyBlUKAkmig+/ZoFJkGaN75+RueEpiP8PkAbBEOJzDgcMSYQHYYoQaf3ovPMMkAKFHRcnVMdoRAjBFelcKUhI9LHmwgwS8RS5JAg7rbAgs0lOSgkCijRUoRDuHs9ylnQCRYSjO7aMQASsciWeBIaCaaY+z5AiBpzQgTnKDPk4hGnkKhORwxRtm2EeA8eWPAAXLAw4hWrlKLZ1MJDOYoYMa+jmISDNKwZczLBEIQyc57KbrRZzhJhcQ4jqL5LE4tnnFFYQ4Rz9diF62HZYCGT+DMSAaRdwD4DHiBEIcIMMxqlH8zyMA7iHu+zbGJUOL+yOot0qbek0IvdVhNep3LehHzWpVTq06ri+U1mm90Z+ql/SpVvWSlOFtcFT0AXYTMUAEDCKeVSTic8QdIOIW4h1Y4Jp4CEQRTZwF5qjiYkydEIvDxb8scAnDHHCeBkLfxBMxCaGF24gXfEOKl7iYt6VhccxTxWUmEQNA6IBZse5ryVJHK2KwhIflEQFDiCaaWcajWNPOx28Rn5DDebJUrGGDDOK7kktKFjOQZJSXVHndjaQPhCRXtodrvphlmmlCDP1vC4OIFurIFltYF7N+HAOISS5Txfx7h/gPKb7mBeI2fvRMiSdAFNLAeWAOwyXA7nnGCLhIFX8DZ2ki8iU9FNcA+w5xiwi4g3hesYVnyRsNIDZ9D32GFveXqbW0mWb9KmlN7WrUhBb0k2b1WoGadVxfKq1uvdG8amV0WmtaICW3FnRKYhyI7vsVAR4ly1TNMTIcSJbpcbJMo76BMf8OGQrYbdeL6KKfcwhxhVds47DkWeQ6QlzgJmcQvWw6LDm6MF7QhoGwwChpxEH6qaGDmaT7CTqp5SqtiEM8wEIBGJFIeUnbx4x/aJdIWiPiFH3c4CSiIZE0W6TENNUEmKKoHmF1R1RDYIkhMoiAdu6SLaFXIQJWaSsxmFjWF8GGtkzWc2yVyXrsDUtlsp6kOMxUXIAjpk4R7GDHWCbJvM+bahiJr/RmVrQ2l1hbnmH2V4CXmGs3Y2QrUnGDcTp2m6upaO8t+ko96tDH+lDSulY0rV/0s3m9197/A6bOU5Zxdgd9AAAAAElFTkSuQmCC)](https://avaturn.live)
[![Weights](https://img.shields.io/badge/HuggingFace-Weights-orange?logo=huggingface)](https://huggingface.co/avaturn-live/avtr-1)
[![Demo](https://img.shields.io/badge/Demo-Try%20Now-brightgreen?logo=data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAACAAAAAgCAQAAADZc7J/AAAAIGNIUk0AAHomAACAhAAA+gAAAIDoAAB1MAAA6mAAADqYAAAXcJy6UTwAAAACYktHRAD/h4/MvwAAAAd0SU1FB+oFFA8fAzOfxeUAAAOsSURBVEjHfZVPSFxXFMa/+wYpJGqofxCrhBKcpBMTozGRdFNCSDYtpRFCFu0mWYRgNor54za7JILgspa6SALZl9JCVgndFGqqVWmpmkKjUWGCCiGOzrx376+L++Y5o5Oe1TDvfueec+53vs+oJDAKjJVo1ef6TCf0keokbehfzeg3/WCWJVJyBlUKAkmig+/ZoFJkGaN75+RueEpiP8PkAbBEOJzDgcMSYQHYYoQaf3ovPMMkAKFHRcnVMdoRAjBFelcKUhI9LHmwgwS8RS5JAg7rbAgs0lOSgkCijRUoRDuHs9ylnQCRYSjO7aMQASsciWeBIaCaaY+z5AiBpzQgTnKDPk4hGnkKhORwxRtm2EeA8eWPAAXLAw4hWrlKLZ1MJDOYoYMa+jmISDNKwZczLBEIQyc57KbrRZzhJhcQ4jqL5LE4tnnFFYQ4Rz9diF62HZYCGT+DMSAaRdwD4DHiBEIcIMMxqlH8zyMA7iHu+zbGJUOL+yOot0qbek0IvdVhNep3LehHzWpVTq06ri+U1mm90Z+ql/SpVvWSlOFtcFT0AXYTMUAEDCKeVSTic8QdIOIW4h1Y4Jp4CEQRTZwF5qjiYkydEIvDxb8scAnDHHCeBkLfxBMxCaGF24gXfEOKl7iYt6VhccxTxWUmEQNA6IBZse5ryVJHK2KwhIflEQFDiCaaWcajWNPOx28Rn5DDebJUrGGDDOK7kktKFjOQZJSXVHndjaQPhCRXtodrvphlmmlCDP1vC4OIFurIFltYF7N+HAOISS5Txfx7h/gPKb7mBeI2fvRMiSdAFNLAeWAOwyXA7nnGCLhIFX8DZ2ki8iU9FNcA+w5xiwi4g3hesYVnyRsNIDZ9D32GFveXqbW0mWb9KmlN7WrUhBb0k2b1WoGadVxfKq1uvdG8amV0WmtaICW3FnRKYhyI7vsVAR4ly1TNMTIcSJbpcbJMo76BMf8OGQrYbdeL6KKfcwhxhVds47DkWeQ6QlzgJmcQvWw6LDm6MF7QhoGwwChpxEH6qaGDmaT7CTqp5SqtiEM8wEIBGJFIeUnbx4x/aJdIWiPiFH3c4CSiIZE0W6TENNUEmKKoHmF1R1RDYIkhMoiAdu6SLaFXIQJWaSsxmFjWF8GGtkzWc2yVyXrsDUtlsp6kOMxUXIAjpk4R7GDHWCbJvM+bahiJr/RmVrQ2l1hbnmH2V4CXmGs3Y2QrUnGDcTp2m6upaO8t+ko96tDH+lDSulY0rV/0s3m9197/A6bOU5Zxdgd9AAAAAElFTkSuQmCC)](https://avaturn.live/demo)

</div>

**AVTR-1** is a flow-matching-based autoregressive model for live dialogue. Given a portrait image and dual-stream audio, it renders lip-synced speech and active listening at 25 fps on a single GPU. Built for production deployment: model weights, TensorRT-accelerated inference, and the live-session backend - available as an API or fully self-hosted

<div align="center">
  <video src="https://github.com/user-attachments/assets/5e4f96af-973a-4aa4-a8be-e0ce6f44a5d1" muted=false width="50%"></video>
</div>

---

## 📑 What's included

- [x] Model weights
- [x] Inference code
- [x] Windows offline rendering and TensorRT engine bundles
- [x] Renderer HTTP API (`src\avtr1_renderer\api\`)
- [x] Local live-streaming backend source (`src\avaturn_live_streamer\`)
- [x] Technical report ([AVTR-1: Open Stack for Real-Time Interactive Avatars](https://arxiv.org/abs/2609.22913))
- [x] Documented, tested Windows setup for the WebRTC streaming backend ([Nora – Live AI Avatar](https://github.com/rainman74/nora))

---

## Windows x64 engine bundles and GPU compatibility

The public Windows repository ships a **complete offline bundle** under `artifacts/main/` via Git LFS: all model weights, ONNX/Scripted/Safetensors files, avatars/backgrounds, the normalizer, and **seven active TensorRT engines plus the FP32 fallback decoder**. No HuggingFace download or token is required for the standard run. The [Quick Start](#1--quick-start) below covers setup and offline commands.

### Standard bundle: sm86 (RTX 30 / RTX 3080)

The **default and currently active engine bundle** is `artifacts/main/`. Its seven active `.engine` files were built and verified on the **RTX 3080 (sm86)** with TensorRT 10.16.1.11 / CUDA 13.5; the all-FP32 decoder is kept as fallback. These are the engines used by the standard workflow and by the reference Windows render measurements; this bundle is kept and is not replaced by a compatibility build.

- Default engines: `artifacts/main/renderer_runtime_artifacts_cc/` (decoder, warp, modnet, stitch) and `artifacts/main/speech2motion_runtime_artifacts_cc/` (AVTR-1 encode/decode, HuBERT)
- Plugin DLL: `artifacts/main/renderer_runtime_artifacts/libgrid_sample_3d_plugin.dll`
- The plugin DLL contains kernels for **sm86, sm89 and sm120** (RTX 30, RTX 40, RTX 50). The plugin alone does not make the TensorRT engines portable: the `.engine` plans are tied to their build architecture and TensorRT version.
- The **default decoder is mixed precision** (`decoder_b5_fp16_pinned.engine`): 16 InstanceNormalization layers and their outputs are pinned to FP32, all other decoder layers stay FP16. An all-FP16 decoder triggered `CUDA error 720` with TensorRT 10.16/CUDA 13.5 on Windows; pinning the norms avoids that failure. The all-FP32 `decoder_b5_fp32.engine` remains as fallback (change the `decoder` entry in `src/avtr1_renderer/artifact_configs/v1.py`). All other active engines are FP16.

### Optional additional bundle: AMPERE_PLUS (for RTX 30/40/50)

An **additional, optional** engine bundle is included:

```text
artifacts-ampere-plus/main/renderer_runtime_artifacts_cc/
  decoder_b5_fp16_pinned.engine
  decoder_b5_fp32.engine          # fallback
  warp_network_b5_fp16.engine
  modnet_b5_fp16.engine
  stitch_network_b5_fp16.engine
artifacts-ampere-plus/main/speech2motion_runtime_artifacts_cc/
  avtr1_encode_fp16.engine
  avtr1_decode_fp16.engine
  hubert_lbs_fp16.engine
```

These eight engines (seven active plus the FP32 fallback decoder) are built on the RTX 3080 with **`hardware_compatibility_level = AMPERE_PLUS`**. The intention is one optional bundle that can run on Ampere (RTX 30), Ada (RTX 40) and Blackwell (RTX 50), subject to actual tests on those GPUs. **Only the eight `.engine` files are duplicated**; model weights, ONNX/Safetensors, avatars, backgrounds, normalizer and plugin DLL stay in the shared `artifacts/main/` bundle.

The AMPERE_PLUS bundle is an **add-on, not a replacement** for the sm86 standard engines. It is optional; sm86 remains the default. Select it explicitly before starting Python:

```powershell
$env:AVTR1_ENGINE_BUNDLE = 'ampere-plus'
# alternative: point directly at the engine bundle root
# $env:AVTR1_ENGINE_DIR = '<repo>\artifacts-ampere-plus\main'
```

Without either setting (or with `AVTR1_ENGINE_BUNDLE=sm86`) the sm86 engines in `artifacts/main/` are used. The AMPERE_PLUS bundle was built entirely on the RTX 3080 and has been validated on the RTX 3080 with a native Windows render without `CUDA error 720`. Testing on RTX 40/50 hardware is still required. If AMPERE_PLUS cannot run on a specific newer GPU, a separate engine build for that architecture (sm89 for RTX 40 and/or sm120 for RTX 50) is the documented fallback.

All Windows engine bundles are tied to **TensorRT 10.16.1.11 / CUDA 13.5**; a different TensorRT/CUDA runtime requires rebuilding the engines. Engine artefacts are stored via Git LFS; run `git lfs install` and `git lfs pull` after cloning.

Standalone Windows checks live in [tests/README.md](tests/README.md): pipeline
load, full offline render, warm-render benchmark and native 900×636 reference.

## Table of Contents

1. [Quick Start](#1--quick-start)
2. [Performance](#2-performance)
3. [Windows setup and tests](#windows-setup-and-tests)
4. [WebRTC streaming runtime options](#webrtc-streaming-runtime-options)
5. [License](#license)

---

## 1. 🚀 Quick Start

This guide covers the standalone **Windows x64** runtime with the included
offline engine and model bundle, including the tested pinned Python environment
and optional plugin/engine rebuild instructions.

### Prerequisites (renderer / offline generation)

- Windows x64/amd64 with an NVIDIA GPU (RTX 3080 10 GB / sm86 is the tested baseline)
- Python 3.12 x64
- Git with Git LFS
- `ffmpeg.exe` available on `PATH`
- Optional for engine/plugin rebuilds: Visual Studio 2026 or Build Tools 2022+
  with MSVC x64, CMake/Ninja, CUDA 13.5 `nvcc`, TensorRT 10.16 headers and an
  import library for `nvinfer_10.dll`

These prerequisites cover the renderer and offline generation. The WebRTC
streaming runtime needs additional Python packages and a separate launch path;
see [WebRTC streaming runtime options](#webrtc-streaming-runtime-options).

The tested baseline is Windows x64/amd64, NVIDIA RTX 3080 10 GB (sm86) and
Python 3.12.15 with **PyTorch 2.9.1+cu130 (CUDA 13.0)**, **TensorRT 10.16.1.11**
(CUDA 13 libraries) and **ONNX Runtime GPU 1.32.0**. The included Windows
engines are built for TensorRT 10.16.1.11 / CUDA 13.5. PyTorch's CUDA generation
must match TensorRT; do not use the earlier PyTorch 2.5.1+cu121 stack with these
CUDA 13 engines. The Windows `tensorrt` runtime must match the DLL/engine
version. Other GPUs or TensorRT/CUDA versions require rebuilt TensorRT engines.
Do not mix another venv or a different CUDA/TensorRT stack.

### Install

```powershell
git lfs install
git clone https://github.com/rainman74/avtr-1-win.git
cd avtr-1-win
git lfs pull
```

The repository ships a complete offline bundle under `artifacts\main\`:
model weights, ONNX/Scripted/Safetensors files, avatar/background assets, the
normalizer and **seven active TensorRT engines plus the FP32 fallback decoder**.
**No HuggingFace login, token or weight download is needed.**

Create an isolated Python 3.12 `.venv` and install the tested packages. Do not
mix another venv or a different CUDA/TensorRT stack into this process. The
tested standalone `.venv` was installed with:

```powershell
py -3.12 -m venv .venv
.venv\Scripts\python.exe -m pip install --upgrade pip
.venv\Scripts\python.exe -m pip install --index-url https://download.pytorch.org/whl/cu130 torch==2.9.1+cu130
.venv\Scripts\python.exe -m pip install tensorrt==10.16.1.11 tensorrt-cu13==10.16.1.11 tensorrt-cu13-bindings==10.16.1.11 tensorrt-cu13-libs==10.16.1.11 onnxruntime-gpu==1.32.0 numpy==2.5.5 opencv-python-headless==5.1.0.95 soxr==1.2.0 av==19.1.0 imageio==2.38.2 imageio-ffmpeg==0.8.2 tqdm==4.70.1 attrs==26.1.0 tenacity==9.2.1 kornia==0.9.2 scikit-image==0.26.0 soundfile==0.14.0 safetensors==0.8.0 httpx==0.29.0 fastapi==0.168.0 uvicorn==0.56.0 python-multipart==0.0.34 einops==0.8.2 huggingface_hub==0.36.2 anyio==4.16.0 roma==1.8.1 onnx==1.23.2 onnx-graphsurgeon==0.6.1
.venv\Scripts\python.exe -m pip install --no-deps -e .
```

### Engine bundles

The default artifact root is `artifacts\main\` inside the repository checkout;
no `AVTR1_LOCAL_STORAGE` variable is needed. If you set it, point it at a parent
directory whose child is `main` containing the same layout.

The default bundle is **sm86** in `artifacts\main\` and needs no environment
variable. The optional **AMPERE_PLUS** bundle is in
`artifacts-ampere-plus\main\`; select it **before** starting Python if needed:

```powershell
$env:AVTR1_ENGINE_BUNDLE = 'ampere-plus'
# alternative: point directly at the engine bundle root
# $env:AVTR1_ENGINE_DIR = '<repo>\artifacts-ampere-plus\main'
```

AMPERE_PLUS was validated on the RTX 3080 only. RTX 40/50 hardware testing is
still pending. The sm86 bundle remains the default.

### Verify the installation

```powershell
.venv\Scripts\python.exe -c "from avtr1_renderer.pipeline import Pipeline; p,r=Pipeline.from_artifacts(avatar_ids=['maria'],out_size=(720,1280)); print('PIPELINE_LOAD_OK', list(r))"
```

### Run offline generation

**Single speaker.** The avatar lip-syncs the given audio track:

```powershell
.venv\Scripts\python.exe scripts\generate_offline.py --speech example\speaker_1.ogg --avatar maria --bg plain_white --out out\maria.mp4
```

**Two-speaker dialogue.** The avatar voices `--speech` and reacts (active
listening) to the peer audio on `--listen`. Render each side separately; both
commands use the included `speaker_1.ogg` and `speaker_2.ogg`:

```powershell
# avatar = speaker 1 (elena)
.venv\Scripts\python.exe scripts\generate_offline.py --speech example\speaker_1.ogg --listen example\speaker_2.ogg --avatar elena --bg plain_white --out elena.mp4
# avatar = speaker 2 (marcus)
.venv\Scripts\python.exe scripts\generate_offline.py --speech example\speaker_2.ogg --listen example\speaker_1.ogg --avatar marcus --bg plain_white --out marcus.mp4
```

Stitch both sides into one side-by-side video with `ffmpeg`:

```powershell
ffmpeg -i elena.mp4 -i marcus.mp4 -filter_complex "[0:v][1:v]hstack=inputs=2[v];[0:a][1:a]amix=inputs=2[a]" -map "[v]" -map "[a]" dialogue.mp4
```

**Silence / idle motion.** No audio — render idle micro-motion for the given
duration:

```powershell
.venv\Scripts\python.exe scripts\generate_offline.py --duration 10 --bg plain_white --out idle.mp4
```

Available avatar IDs are the filenames (without `.png`) in
`artifacts\main\avatars_artifacts\reference_frames\`. Background IDs such as
`plain_white`, `minimal_office` or `beige_sofa` match the files in
`artifacts\main\avatars_artifacts\backgrounds\`.

---

## 2. Performance

### Per-chunk latency

AVTR-1 generates motion in 5-frame chunks end-to-end. At 25 fps that is 200 ms
of output per chunk, so a GPU whose latency is below 200 ms keeps up with
real-time playback. Real-time factor = 200 ms / latency; ≥ 1.0× means the GPU
keeps up with 25 fps.

### Windows reference (RTX 3080 10 GB, sm86)

These values were measured on Windows with the bundled runtime using
**900×740, a 5 s WAV and 125 frames**. Latency depends on viewport size, audio
length, driver/GPU clocks and other GPU load; measure the current machine with
the Windows tests in [tests/README.md](tests/README.md).

| GPU / stack | Decoder | Render (125 frames) | Average per 5-frame chunk | Real-time factor |
|---|---|---:|---:|---:|
| RTX 3080 10 GB / Windows / sm86 | mixed precision (`decoder_b5_fp16_pinned.engine`) | 4.12 s | ~158 ms | ~1.26× |
| RTX 3080 10 GB / Windows / sm86 | all-FP32 fallback (`decoder_b5_fp32.engine`) | 7.00 s | ~273 ms | ~0.73× |

The mixed-precision decoder pins 16 InstanceNormalization layers and their
outputs to FP32 while the remaining decoder layers stay FP16. An unpinned
all-FP16 decoder is not a supported Windows configuration. RTX 40/50 hardware
validation is still pending; the optional AMPERE_PLUS bundle exists for that
purpose.

---

## Windows setup and tests

- **Pipeline load, offline render and warm-render Windows tests:** [tests/README.md](tests/README.md)
- **Included artifacts:** all model weights, ONNX/Scripted/Safetensors files and
  avatar/background assets under `artifacts\main\`; all seven active Windows
  TensorRT engines under `artifacts\main\renderer_runtime_artifacts_cc\` and
  `artifacts\main\speech2motion_runtime_artifacts_cc\` plus the FP32 fallback
  decoder `decoder_b5_fp32.engine`; and the native grid-sample TensorRT plugin
  DLL at `artifacts\main\renderer_runtime_artifacts\libgrid_sample_3d_plugin.dll`
  (source and Windows build files in `third_party/grid-sample3d-trt-plugin\`).
  Large files are stored with Git LFS; the standard workflow needs no
  HuggingFace download and no HuggingFace token.
- **Optional engine rebuild:** the bundled engines are ready for RTX 3080 /
  TensorRT 10.16.1.11 / CUDA 13.5. A rebuild is only needed for another
  GPU/TensorRT/CUDA combination or to reproduce them.
- **Rebuild prerequisites:** Visual Studio 2026 or Build Tools 2022+ with MSVC
  x64, CMake/Ninja, CUDA 13.5 `nvcc`, TensorRT 10.16 headers and an import
  library `nvinfer_10.lib`. Official TensorRT 10.16.1.11 headers are bundled
  under `third_party\tensorrt\include`; the helper can generate the import
  library from `nvinfer_10.dll` with `dumpbin /exports` + `lib /def`.
- **Plugin DLL rebuild:** the plugin source is in
  `third_party\grid-sample3d-trt-plugin\`. From the repository root run:

  ```powershell
  powershell -NoProfile -ExecutionPolicy Bypass -File scripts\build_grid_sample_plugin.ps1 -CudaArch 86
  ```

  The shorter command-line wrapper `scripts\build_libgrid_3d_plugin.cmd -CudaArch 86`
  (or `scripts\build_libgrid_3d_plugin.ps1`) forwards the same parameters to that
  implementation. Both helpers are repository-root tools.

  The script uses the active or repository `.venv` Python environment,
  bundled TensorRT headers, CUDA, Ninja and the Visual Studio x64 Build Tools.
  If `nvinfer_10.lib` is absent, it generates the import library from the
  local `nvinfer_10.dll` exports. Release output stays in the ignored
  `.windows-build\grid-plugin\` directory. Without `-Install`, the new DLL is
  load-checked with `ctypes` and left in `stage\libgrid_sample_3d_plugin.dll`;
  the bundled runtime DLL is not modified. `-Install` creates a timestamped
  backup under `backups\`, replaces the runtime copy only after validation and
  rolls back on failure. Optional parameters: `-TensorRTRoot`, `-BuildRoot`,
  `-SkipLoadCheck`. The build passes `GRID_SAMPLE_3D_BUILD_TESTS=OFF` and
  forwards `-CudaArch` through `CMAKE_CUDA_ARCHITECTURES` (default 86). The
  CMake test option defaults ON and keeps its former architecture default when
  the caller supplies none.

  The official headers, Apache-2.0 license and SHA-256 provenance are in
  `third_party\tensorrt\`. `scripts\fetch_tensorrt_headers.py` is an optional
  maintenance helper to refresh or verify that cache from NVIDIA's archive.

Rebuild the default mixed-precision decoder without touching the FP32 fallback:

```powershell
.venv\Scripts\python.exe scripts\build_renderer_engines.py decoder --pin-decoder-norms-fp32 --out-dir artifacts\main\renderer_runtime_artifacts_cc
```

Use `--ampere-plus --out-dir artifacts-ampere-plus\main\renderer_runtime_artifacts_cc`
for the optional compatibility bundle. Other engine builders are
`scripts\build_avtr1_engines.py` and `scripts\build_hubert_engine.py`.
Engine builders write to the repository artifact layout by default; do not copy
`.engine` files or native libraries built for another platform into this repository.
The mixed-precision pin is required for the Windows decoder; do not build an
unpinned FP16 decoder for this runtime. After a rebuild, put the new
engines/plugin DLL into `artifacts\main\` and commit them with Git LFS.

### Measured AVTR-1 render performance

| Configuration | GPU / environment | Scenario | Render time | ms/chunk | Assessment |
|---|---|---|---:|---:|---|
| avtr1-win, sm86, mixed FP16 pinned | RTX 3080, native `.venv` | 900×636, 5-s WAV, 125 frames, warm | **≈3.55–4.00 s (derived)** | **≈142–160** | Current default |
| avtr1-win, sm86, mixed FP16 pinned | RTX 3080, native `.venv` | 900×740, 5-s WAV | **4.12 s** | **158.2** | Pinned decoder |
| avtr1-win, sm86, all-FP32 | RTX 3080, native `.venv` | 900×740, 5-s WAV | **7.00 s** | **273.2** | Fallback |
| WSL2, unpinned all-FP16 | RTX 3080, WSL2/Linux | Compatibility check | — | — | Works on WSL2 only |
| native Windows, unpinned all-FP16 | RTX 3080, native Windows | Compatibility check | — | — | **CUDA error 720**; unusable, not supported |
| avtr1-win, sm86, all-FP32 | RTX 3080, native `.venv` | 1280×720, 60.2-s clip, 1505 frames | **92.1 s test / 95.6 s wall** | **292** | Throughput baseline |
| avtr1-win, AMPERE_PLUS, all-FP32 | RTX 3080, native `.venv` | 1280×720, 60.2-s clip, 1505 frames | **128.0 s test / 131.3 s wall** | **404** | Built/tested on RTX 3080 only |

- **Current default:** the native 900×636 warm measurement is for the mixed-precision decoder with 16 InstanceNormalization layers pinned to FP32; AVTR plus q5 Whisper use about **6.6 GB of 10 GB VRAM**. The recorded result is **142–160 ms per chunk**; no separate wall-clock total was recorded. The render time **3.55–4.00 s** is derived from 125 frames / 5 frames per chunk = 25 chunks, multiplied by the measured per-chunk range. An unpinned all-FP16 decoder is not supported natively on Windows (CUDA error 720).
- **Decoder comparison:** with identical 900×740 input, the mixed-precision decoder is about **1.7× faster** than all-FP32 and measures **37.0 dB PSNR** against it.
- **Unpinned all-FP16 decoder:** it works only in the WSL2/Linux bundle. In the native Windows environment (RTX 3080, TensorRT 10.16.1.11 / CUDA 13.5) it produces **CUDA error 720** in the decoder and an unusable video, so it is not supported native. The two status rows intentionally contain no performance values; the native run is invalid and the WSL compatibility path is not interchangeable with the native pinned decoder.
- **Bundle validation:** sm86 is validated on RTX 3080. AMPERE_PLUS is intended for RTX 40/50, has only been built/tested on RTX 3080, was slower than sm86 there and is not recommended for RTX 30; RTX 40/50 validation and a long mixed-precision endurance run are pending.
- **Comparability:** the 900×740 rows isolate the decoder; the 1280×720 rows are a longer all-FP32 throughput measurement, not a direct comparison with the current mixed-precision warm range. Results apply to the tested RTX 3080, TensorRT 10.16.1.11 and CUDA 13.5 stack.

---

## WebRTC streaming runtime options

### Prerequisites and installation

The WebRTC streaming runtime uses the same Windows x64, NVIDIA GPU, Python 3.12,
Git LFS and `ffmpeg.exe` baseline as the renderer. In addition to the offline
packages above, the streamer and its local WebRTC stack need:

```powershell
.venv\Scripts\python.exe -m pip install aiortc asyncstdlib openai pydantic-settings structlog typer typeid-python uuid6 python-dotenv soxr websockets opentelemetry-api
```

These packages provide the local WebRTC peer, conversation-engine clients,
settings/logging and CLI used by the streamer. They are Python dependencies,
not vendored source in this repository, and a checkout does not install them
by itself: run the command above in the active `.venv` before starting the
streamer. `aiortc` pulls its own transitive dependencies; `pydantic` is
installed transitively by `openai` and `pydantic-settings`. The renderer/offline
prerequisites already include `fastapi`, `uvicorn`, `numpy`, `httpx`,
`tenacity`, `attrs`, `av`, `anyio`, `opencv-python-headless` and `soundfile`;
`soxr` is already in that offline set and is repeated harmlessly above.
`pixi` is not required on Windows.

The upstream local stream UI offers two **hosted** conversation engines:
**OpenAI Realtime** and **Cartesia**. API keys (plus the selected model, voice
or Cartesia agent ID) are entered in the local UI and persisted in the
browser's `localStorage` under the UI's settings keys, so they survive page
reloads until cleared. They are **not** stored in this repository or written
to a server configuration file. During an active session the UI sends the
selected engine configuration, including the API key, in the local
`POST /offer` request; the streamer uses it in memory to mint a short-lived
realtime token or Cartesia access token. Clear the site data/localStorage or
use a dedicated browser profile if the browser is shared. No separate
`cartesia` Python SDK is required: the Cartesia path uses `httpx` and
`websockets` directly.

Nora is a separate local-server WebRTC integration and alternative that does
not require such a hosted conversation engine.

### Windows launch

On Windows, `scripts/run_local_stream.py` starts the renderer and streamer with
the active `.venv` Python environment. Run it from the
repository root after installing into `.venv`:

```powershell
.venv\Scripts\python.exe scripts\run_local_stream.py
```

The launcher adds `src\` to `PYTHONPATH` for both children and wires the
streamer to the local renderer URL.

Optional launcher environment variables:

- `STREAMER_HOST` (default `127.0.0.1`) and `STREAMER_PORT` (default `7860`)
  set the streamer signaling/UI address.
- `RENDERER_PORT` (default `8000`) sets the local renderer port.
- `AVTR1_RENDERER_HOST` sets the renderer bind address on Windows (default
  `0.0.0.0`).

### Renderer and streamer output size

Two optional variables make the output size configurable without editing code:

- `AVTR1_STREAM_OUT_SIZE=WIDTHxHEIGHT` overrides the streamer output size; the
  default is `720x1280`. Invalid values fall back to that default.
- `AVTR1_API_OUT_SIZE=WIDTHxHEIGHT` sets the renderer API output size; the
  default is `1280x720`.

Both accept positive, even dimensions. The renderer rejects an invalid
`AVTR1_API_OUT_SIZE` at startup. `GET /avatars` includes the loaded `width` and
`height`, so clients can discover the active API output size without reading
environment variables.

### Portraits and avatar selection

- `AVTR1_API_PORTRAITS_DIR` selects an alternate directory of portrait PNGs
  instead of the artifact `reference_frames` directory. Avatar ids are the
  sorted PNG stems.
- `AVTR1_API_AVATARS` is an optional comma-separated subset of those ids to
  load. Unknown ids fail startup with an explicit error listing the missing
  names; an empty or unset value loads all discovered portraits.
- `GET /avatars` returns `avatars`, `backgrounds`, `width` and `height`.

### Connection status

A dropped or failed local WebRTC peer connection is reported as
`connection_lost` instead of being classified as an absent-user timeout.

---

## License

This repository contains three separately licensed components:

- **`scripts/`** — build and demo tooling, released under the **AVTR-1
  Community License** ([LICENSE-MODEL.md](LICENSE-MODEL.md)). Permits
  commercial use by entities under USD 10M annual revenue; entities at or
  above that threshold need a commercial agreement. The same license governs
  the AVTR-1 weights distributed at
  [avaturn-live/avtr-1](https://huggingface.co/avaturn-live/avtr-1).
- **`src/avtr1_renderer/`** — Avaturn Renderer (inference pipeline), released
  under the **PolyForm Noncommercial License 1.0.0** with a Required Notice
  ([LICENSE-RENDERER.md](LICENSE-RENDERER.md)). **Noncommercial use only**,
  regardless of revenue; any commercial use needs a separate Renderer
  Commercial License.
- **`src/avaturn_live_streamer/`** — Avaturn Streamer (orchestration
  backend), released under the **PolyForm Noncommercial License 1.0.0** with
  a Required Notice and patent reservation
  ([LICENSE-STREAMER.md](LICENSE-STREAMER.md),
  [PATENTS.md](PATENTS.md)). **Noncommercial use only**, regardless of
  revenue; any commercial use needs a separate Streamer Commercial License.

See [LICENSE.md](LICENSE.md) for the full component map and the consequences
of the multi-license structure. In any conflict between this summary and the
underlying license files, the license files control.

### Non-commercial dependency

The pipeline uses InsightFace's pretrained SCRFD detector and 2D106 landmark
model, which are licensed for **non-commercial research use only**. To use
AVTR-1 commercially you must either obtain a commercial license from
InsightFace (deepinsight@gmail.com) or replace these models with
permissively-licensed alternatives (e.g., MediaPipe). See
[THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md) for the full picture.

**Commercial inquiries:** hello@avaturn.me
