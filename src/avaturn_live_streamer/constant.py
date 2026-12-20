# SPDX-FileCopyrightText: 2026 Goodsize Inc.
# SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0

from fractions import Fraction
import os

RENDERER_SPEECH_SAMPLE_RATE = 16_000

NATIVE_SPEECH_SAMPLE_RATE = 24_000
OPENAI_SPEECH_SAMPLE_RATE = 24_000

def _video_resolution() -> tuple[int, int]:
    """Return (height, width); optional AVTR1_STREAM_OUT_SIZE is WIDTHxHEIGHT."""
    raw = os.environ.get("AVTR1_STREAM_OUT_SIZE", "").strip().lower().replace("×", "x")
    if not raw:
        return (720, 1280)
    try:
        w_text, h_text = raw.split("x", 1)
        width, height = int(w_text), int(h_text)
        if width <= 0 or height <= 0 or width % 2 or height % 2:
            raise ValueError
        return (height, width)
    except Exception:
        return (720, 1280)


VIDEO_RESOLUTION = _video_resolution()
VIDEO_FPS = 25
FRAMES_PER_RENDER_CHUNK = 5
FRAME_DURATION = Fraction(1, VIDEO_FPS)

MAX_STREAM_DURATION = 24 * 60 * 60 - 5  # 24H - 5 seconds to leave time for proper shutdown
