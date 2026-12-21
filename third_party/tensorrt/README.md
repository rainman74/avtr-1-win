# TensorRT 10.16.1.11 C++ headers

This directory vendors only the public C++ headers from NVIDIA's official
TensorRT 10.16.1.11 Windows package (CUDA 13.2 archive), so the optional
grid-sample plugin can be rebuilt from the bundled sources without a
system-wide TensorRT installation or a network fetch.

- Upstream project: <https://github.com/NVIDIA/TensorRT>
- Package: `TensorRT-10.16.1.11.Windows.amd64.cuda-13.2.zip`
- Official archive URL, archive size and per-header SHA-256 values:
  [PROVENANCE.json](PROVENANCE.json)
- Header license: Apache License 2.0, see [LICENSE](LICENSE). The headers are
  otherwise unmodified NVIDIA sources.

`scripts\build_grid_sample_plugin.ps1` uses this directory by default; the
repository-root wrapper `scripts\build_libgrid_3d_plugin.ps1` / `.cmd`
forwards the same build parameters. The runtime DLL (`nvinfer_10.dll`) still
comes from the installed TensorRT Python package or a local distribution;
`scripts\fetch_tensorrt_headers.py` exists only to refresh or verify this
header cache against the official archive.
