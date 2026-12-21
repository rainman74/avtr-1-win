"""Contract checks for the optional Windows TensorRT grid-sample plugin build."""

from __future__ import annotations

import hashlib
import json
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PLUGIN = ROOT / "third_party" / "grid-sample3d-trt-plugin"


def read(path: Path) -> str:
    return path.read_text(encoding="utf-8")


cmake = read(PLUGIN / "CMakeLists.txt")
assert 'option(GRID_SAMPLE_3D_BUILD_TESTS "Build the direct CUDA kernel test" ON)' in cmake
assert "if(GRID_SAMPLE_3D_BUILD_TESTS)" in cmake
assert "if(NOT DEFINED CMAKE_CUDA_ARCHITECTURES)" in cmake
assert 'set_target_properties(${TEST_GRID_SAMPLE} PROPERTIES CUDA_ARCHITECTURES "89")' in read(
    PLUGIN / "test" / "CMakeLists.txt")

script = read(ROOT / "scripts" / "build_grid_sample_plugin.ps1")
for expected in (
    '"-DGRID_SAMPLE_3D_BUILD_TESTS=OFF"',
    '"-DCMAKE_CUDA_ARCHITECTURES=$CudaArch"',
    "third_party\\tensorrt",
    "Ensure-ImportLibrary",
    "Plugin install failed and was rolled back",
    "Bundled runtime DLL was not modified",
    "Bundled runtime DLL is absent",
):
    assert expected in script, expected
for project_specific in ("Telegram renderer", "1st_install_all", "build_libgrid"):
    assert project_specific not in script
assert "Telegram renderer" not in read(ROOT / "scripts" / "fetch_tensorrt_headers.py")
assert ".windows-build/" in read(ROOT / ".gitignore")
wrapper = ROOT / "scripts" / "build_libgrid_3d_plugin.ps1"
wrapper_cmd = ROOT / "scripts" / "build_libgrid_3d_plugin.cmd"
assert wrapper.is_file() and wrapper_cmd.is_file()
wrapper_text = read(wrapper)
assert 'Join-Path $PSScriptRoot "build_grid_sample_plugin.ps1"' in wrapper_text
assert "@PSBoundParameters" in wrapper_text
assert "build_libgrid_3d_plugin.ps1" in read(wrapper_cmd)

include = ROOT / "third_party" / "tensorrt" / "include"
headers = sorted(path.name for path in include.glob("*.h"))
assert len(headers) == 13 and "NvInfer.h" in headers
version = read(include / "NvInferVersion.h")
assert "#define TRT_PATCH_ENTERPRISE 1" in version
assert "#define TRT_BUILD_ENTERPRISE 11" in version
provenance = json.loads(read(ROOT / "third_party" / "tensorrt" / "PROVENANCE.json"))
assert provenance["version"] == "10.16.1.11"
assert {item["name"] for item in provenance["headers"]} == set(headers)
for item in provenance["headers"]:
    content = (include / item["name"]).read_bytes()
    assert len(content) == item["bytes"] and hashlib.sha256(content).hexdigest() == item["sha256"]

parser = (
    "$files=@('{0}','{1}');foreach($f in $files){{"
    "$t=$null;$e=$null;[System.Management.Automation.Language.Parser]::ParseFile($f,[ref]$t,[ref]$e)|Out-Null;"
    "if($e){{$e|ForEach-Object{{[Console]::Error.WriteLine($_.Message)}};exit 1}}}}"
).format(ROOT / "scripts" / "build_grid_sample_plugin.ps1", wrapper)
result = subprocess.run(["powershell.exe", "-NoProfile", "-Command", parser], capture_output=True, text=True)
assert result.returncode == 0, result.stderr
print("Windows plugin build contract: ok")
