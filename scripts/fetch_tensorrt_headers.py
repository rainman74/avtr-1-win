"""Fetch only the official TensorRT 10.16.1.11 C++ headers for a local plugin build.

The headers are Apache-2.0 NVIDIA TensorRT sources extracted with HTTP range
requests from NVIDIA's official Windows zip. Nothing is committed or installed
system-wide; the default target is the ignored local .windows-build cache.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import re
import struct
import sys
import urllib.request
import zlib
from pathlib import Path

URL = (
    "https://developer.download.nvidia.com/compute/machine-learning/tensorrt/10.16.1/"
    "zip/TensorRT-10.16.1.11.Windows.amd64.cuda-13.2.zip"
)
VERSION = "10.16.1.11"
AVTR_ROOT = Path(__file__).resolve().parents[1]
DEFAULT_TARGET = AVTR_ROOT / ".windows-build" / "tensorrt-10.16.1.11"
EXPECTED_HEADERS = {
    "NvInfer.h", "NvInferImpl.h", "NvInferLegacyDims.h", "NvInferPlugin.h",
    "NvInferPluginBase.h", "NvInferPluginUtils.h", "NvInferRuntime.h",
    "NvInferRuntimeBase.h", "NvInferRuntimeCommon.h", "NvInferRuntimePlugin.h",
    "NvInferVersion.h", "NvOnnxConfig.h", "NvOnnxParser.h",
}


def _version_ok(version_text: str) -> bool:
    return all(
        re.search(rf"^#define {macro} {value}\s*$", version_text, re.M)
        for macro, value in (("TRT_PATCH_ENTERPRISE", "1"), ("TRT_BUILD_ENTERPRISE", "11"))
    )


def _cache_is_complete(include: Path) -> bool:
    if not include.is_dir():
        return False
    if {path.name for path in include.glob("*.h")} != EXPECTED_HEADERS:
        return False
    try:
        return _version_ok((include / "NvInferVersion.h").read_text(encoding="utf-8"))
    except OSError:
        return False


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--target", type=Path, default=DEFAULT_TARGET)
    parser.add_argument("--force", action="store_true", help="ignore an existing complete header cache")
    args = parser.parse_args()
    target = args.target.resolve()
    include = target / "include"
    if not args.force and _cache_is_complete(include):
        print(f"TensorRT {VERSION} headers already cached at {include}")
        return 0

    def get_range(start: int, end: int) -> bytes:
        request = urllib.request.Request(
            URL, headers={"User-Agent": "AVTR1-TensorRT-Header-Build/1.0", "Range": f"bytes={start}-{end}"})
        with urllib.request.urlopen(request, timeout=60) as response:
            if response.status != 206:
                raise RuntimeError(f"NVIDIA range request returned HTTP {response.status}")
            data = response.read()
        if len(data) != end - start + 1:
            raise RuntimeError(f"NVIDIA range length mismatch: wanted {end - start + 1}, got {len(data)}")
        return data

    request = urllib.request.Request(URL, method="HEAD", headers={"User-Agent": "AVTR1-TensorRT-Header-Build/1.0"})
    with urllib.request.urlopen(request, timeout=30) as response:
        archive_size = int(response.headers["Content-Length"])
    print(f"Reading TensorRT {VERSION} headers from official NVIDIA archive ({archive_size} bytes)")
    # The archive is below 4 GiB, so classic ZIP fields locate its 13 public headers.
    tail_start = max(0, archive_size - 65557)
    tail = get_range(tail_start, archive_size - 1)
    eocd = tail.rfind(b"PK\x05\x06")
    if eocd < 0:
        raise RuntimeError("ZIP end-of-central-directory not found")
    _, _, _, entries_disk, entries, cd_size, cd_offset, comment_len = struct.unpack_from("<4s4H2IH", tail, eocd)
    if entries_disk != entries or comment_len != len(tail) - eocd - 22:
        raise RuntimeError("unexpected ZIP structure in NVIDIA archive")
    print(f"ZIP entries: {entries}; fetching only include/*.h via range requests")
    directory = get_range(cd_offset, cd_offset + cd_size - 1)
    pos = 0
    headers: dict[str, bytes] = {}
    while pos < len(directory):
        fields = struct.unpack_from("<4s6H3I5H2I", directory, pos)
        if fields[0] != b"PK\x01\x02":
            raise RuntimeError(f"bad ZIP central header at offset {pos}")
        method, compressed_size, uncompressed_size = fields[4], fields[8], fields[9]
        name_len, extra_len, comment_len_entry = fields[10], fields[11], fields[12]
        local_offset = fields[16]
        name = directory[pos + 46:pos + 46 + name_len].decode("utf-8")
        pos += 46 + name_len + extra_len + comment_len_entry
        match = re.fullmatch(r"TensorRT-[^/]+/include/([^/]+\.h)", name)
        if not match:
            continue
        if method not in (0, 8) or uncompressed_size > 5_000_000:
            raise RuntimeError(f"unexpected encoding/size for {name}")
        local = get_range(local_offset, local_offset + 29)
        signature, _, _, _, _, _, _, _, _, local_name_len, local_extra_len = struct.unpack("<4s5H3I2H", local)
        if signature != b"PK\x03\x04":
            raise RuntimeError(f"bad ZIP local header for {name}")
        data_start = local_offset + 30 + local_name_len + local_extra_len
        raw = get_range(data_start, data_start + compressed_size - 1)
        content = raw if method == 0 else zlib.decompress(raw, -15)
        if len(content) != uncompressed_size:
            raise RuntimeError(f"uncompressed size mismatch for {name}")
        headers[match.group(1)] = content
    if set(headers) != EXPECTED_HEADERS:
        raise RuntimeError(f"unexpected TensorRT header set: {sorted(headers)}")
    version_text = headers["NvInferVersion.h"].decode("utf-8")
    if not _version_ok(version_text):
        raise RuntimeError(f"downloaded headers are not TensorRT {VERSION}")

    include.mkdir(parents=True, exist_ok=True)
    manifest = []
    for name, content in sorted(headers.items()):
        (include / name).write_bytes(content)
        manifest.append({"name": name, "bytes": len(content), "sha256": hashlib.sha256(content).hexdigest()})
    (target / "headers-source.json").write_text(json.dumps({
        "url": URL, "archive_bytes": archive_size, "version": VERSION, "headers": manifest,
    }, indent=2) + "\n", encoding="utf-8")
    print(f"TensorRT {VERSION} headers cached at {include}")
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except Exception as exc:  # noqa: BLE001
        print(f"TensorRT header fetch failed: {type(exc).__name__}: {exc}", file=sys.stderr)
        raise SystemExit(1)
