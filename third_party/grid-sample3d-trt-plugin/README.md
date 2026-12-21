## TensorRT plugin for 3D GridSample Operator

At current stage, TensorRT(up to version 8.6.1) does not support 3D GridSample operator.

This plugin is a custom implementation of the 3D GridSample operator for TensorRT. It is inspired by the [GridSample operator](https://pytorch.org/docs/stable/generated/torch.nn.functional.grid_sample.html) from PyTorch, and the code structure is inspired by project [onnxparser-trt-plugin-sample](https://github.com/TrojanXu/onnxparser-trt-plugin-sample).

### Build (Windows x64)

Open an **x64 Native Tools Command Prompt for Visual Studio** with the MSVC
compiler, CMake, CUDA toolkit and TensorRT headers/libraries available, then
configure and build:

```powershell
cmake -S . -B build -A x64 -DTensorRT_ROOT="C:\path\to\TensorRT"
cmake --build build --config Release
```

For a reproducible build using the headers bundled in this checkout, pass
`-DGRID_SAMPLE_3D_BUILD_TESTS=OFF` to skip the direct CUDA kernel test target
and use `-DCMAKE_CUDA_ARCHITECTURES=<arch>` to select one target architecture.
The default remains tests `ON` and the existing multi-architecture plugin
configuration when that variable is not supplied. From the AVTR-1-win
repository root, `scripts\build_grid_sample_plugin.ps1` — or its command-line
wrapper `scripts\build_libgrid_3d_plugin.cmd` / `.ps1` — automates this
staging build and generates the TensorRT import library from the local DLL
when needed. The wrapper accepts the same parameters; `-Install` is required
to replace the bundled DLL after validation and a backup.

The default Visual Studio generator writes `grid_sample_3d_plugin.dll` under
`build\Release\`; the exact output directory depends on the selected CMake
generator. Use the x64 library matching the installed TensorRT/CUDA ABI.

### Usage

Load the Windows DLL from Python:

```python
import ctypes
success = ctypes.CDLL(
    r"build\Release\grid_sample_3d_plugin.dll",
    mode=ctypes.RTLD_GLOBAL,
)
```

The repository's bundled runtime copy is
`artifacts\main\renderer_runtime_artifacts\libgrid_sample_3d_plugin.dll`.

see [test_grid_sample3d.py](./test/test_grid_sample3d_plugin.py) for more details.
