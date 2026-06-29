#!/usr/bin/env python3
import os
import shutil
import subprocess
import sys

import numpy
import PIL
import tensorrt as trt

print("Python:", sys.version.split()[0])
print("TensorRT:", trt.__version__)
print("NumPy:", numpy.__version__)
print("Pillow:", PIL.__version__)

candidates = [
    shutil.which("trtexec"),
    "/usr/src/tensorrt/bin/trtexec",
    "/workspace/tensorrt/bin/trtexec",
]
trtexec = next((p for p in candidates if p and os.path.exists(p)), None)
print("trtexec:", trtexec or "not found")
if trtexec:
    out = subprocess.run([trtexec, "--version"], text=True, capture_output=True, timeout=20)
    print(out.stdout.strip() or out.stderr.strip())

expected_prefix = "8.4.1"
if not trt.__version__.startswith(expected_prefix):
    raise SystemExit(f"unexpected TensorRT version: {trt.__version__}, expected {expected_prefix}.x")
print("ENV_CHECK_OK")
