# AVTR-1 on Windows x64

This repository contains the native Windows x64/amd64 port of AVTR-1 together
with the complete runtime bundle needed for an offline render:

- all model weights, ONNX/Scripted/Safetensors files and avatar/background
  assets under `artifacts/main/`
- all seven Windows TensorRT engines under
  `artifacts/main/renderer_runtime_artifacts_cc/` and
  `artifacts/main/speech2motion_runtime_artifacts_cc/`
- the native grid-sample TensorRT plugin DLL under
  `artifacts/main/renderer_runtime_artifacts/libgrid_sample_3d_plugin.dll`
  (source and Windows build files in `third_party/grid-sample3d-trt-plugin/`)

Large files are stored with **Git LFS**. The standard workflow needs no
HuggingFace download and no HuggingFace token.

## Requirements

Tested baseline: Windows x64/amd64, NVIDIA RTX 3080 10 GB (sm86), Python 3.12.15,
PyTorch 2.5.1+cu121, TensorRT 10.16.1.11 (CUDA 13 libraries), ONNX Runtime GPU
1.32.0. Other GPUs or TensorRT/CUDA versions require rebuilt TensorRT engines
(see "Rebuild" below).

For running from the shipped engines:

1. Git with Git LFS.
2. Python 3.12 x64.
3. NVIDIA driver and a Python environment containing at least `torch`,
   `tensorrt`, `onnxruntime-gpu`, `numpy`, `opencv-python-headless`, `soxr`,
   `av`, `imageio`, `imageio-ffmpeg`, `soundfile`, `safetensors`, `einops`,
   `kornia`, `scikit-image`, `roma`, `huggingface_hub`, `fastapi`, `uvicorn`,
   `python-multipart`, `httpx`, `attrs`, `tenacity`, `tqdm`.
   The Windows `tensorrt` runtime must match the DLL/engine version. The
   engines here were built against TensorRT 10.16.1.11 and CUDA 13.5.

For rebuilding plugin/engines only: Visual Studio 2026 or Build Tools 2022+
with MSVC x64, CMake, and the matching CUDA toolkit (`nvcc`), plus the TensorRT
headers and an import library for `nvinfer_10.dll`.

## Install

```powershell
git lfs install
git clone https://github.com/rainman74/avtr-1-win.git
cd avtr-1-win
git lfs pull
```

The default artifact root is `artifacts/main/` inside the repository checkout;
no `AVTR1_LOCAL_STORAGE` variable is needed. If you set it, point it at a parent
directory whose child is `main` containing the same layout.

The shipped default uses the sm86 engines. An optional AMPERE_PLUS engine
bundle is included under `artifacts-ampere-plus/main/` (only the seven engine
files are duplicated). Select it before starting Python with
`$env:AVTR1_ENGINE_BUNDLE = "ampere-plus"` or point `AVTR1_ENGINE_DIR` at the
bundle root. Without that setting the sm86 engines are used. AMPERE_PLUS was
validated on the RTX 3080; RTX 40/50 hardware testing is still pending.

Create an isolated Python 3.12 environment and install the AVTR-1 package in
editable mode. Install the packages listed under Requirements with versions
compatible with the baseline above; do not mix another venv or a different
CUDA/TensorRT stack into this process.

```powershell
py -3.12 -m venv .venv
.venv\Scripts\python.exe -m pip install --upgrade pip
# install the dependencies listed above into .venv
.venv\Scripts\python.exe -m pip install --no-deps -e .
```

Verify that the included artifacts load (this must print `PIPELINE_LOAD_OK`):

```powershell
.venv\Scripts\python.exe -c "from avtr1_renderer.pipeline import Pipeline; p,r=Pipeline.from_artifacts(avatar_ids=['maria'],out_size=(720,1280)); print('PIPELINE_LOAD_OK', list(r))"
```

## Generate an offline video

```powershell
.venv\Scripts\python.exe scripts\generate_offline.py --speech example\speaker_1.ogg --avatar maria --bg plain_white --out out\maria.mp4
```

The script uses the included models, all seven TensorRT engines and the
included plugin DLL. It does not download weights.

## Rebuild (optional)

Only needed for a different GPU/TensorRT/CUDA combination or to reproduce the
included engines.

- The plugin source is in `third_party/grid-sample3d-trt-plugin/`. Build it
  with the MSVC x64 developer environment, CMake/Ninja, CUDA 13.5 `nvcc`,
  TensorRT 10.16 headers and `nvinfer_10.lib` (an import library can be
  generated from `nvinfer_10.dll` with `dumpbin /exports` + `lib /def`).
  The local MSVC build output (`build_win/`: DLL, import library, object files,
  Ninja files and CMake logs) is committed intentionally under
  `third_party/grid-sample3d-trt-plugin/build_win/` and is not ignored.
  Place the DLL at
  `artifacts/main/renderer_runtime_artifacts/libgrid_sample_3d_plugin.dll`.
- Engine builders write to the repository artifact layout by default:
  `scripts\build_renderer_engines.py`, `scripts\build_avtr1_engines.py`,
  `scripts\build_hubert_engine.py`. Do not copy Linux `.engine` or `.so` files
  into this repository.
- After a rebuild, put the new engines/plugin DLL into `artifacts/main/` and
  commit them with Git LFS.
