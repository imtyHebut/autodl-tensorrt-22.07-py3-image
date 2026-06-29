# AutoDL TensorRT 22.07 Py3 Image

This repository is for publishing an AutoDL.Art image based on the official NVIDIA NGC image:

```text
nvcr.io/nvidia/tensorrt:22.07-py3
```

It is intended for legacy YOLOv5 TensorRT engine deployment that requires TensorRT 8.4.1.5.

## Why This Image

The Gaojing YOLOv5 TensorRT engines were validated with TensorRT 8.4.1.5 on Ampere / RTX 30-series hardware. Newer TensorRT 8.5 and 8.6 runtimes failed to deserialize the plan files.

## Contents

- `Dockerfile`: uses `nvcr.io/nvidia/tensorrt:22.07-py3` as the official base image.
- `scripts/check_env.py`: minimal runtime check for Python, TensorRT, NumPy, Pillow and trtexec.

The actual `.engine` files are intentionally not committed to this repository. They should be mounted or copied separately when deploying.

## Build

```bash
docker build -t autodl-tensorrt-22.07-py3:latest .
```

## Smoke Test

```bash
docker run --rm --gpus all autodl-tensorrt-22.07-py3:latest
```

Expected ending:

```text
ENV_CHECK_OK
```

## AutoDL.Art Publishing Notes

Use this GitHub project when publishing an AutoDL.Art image. The review requirement says the image should contain the corresponding GitHub code repository under `/root`; this Dockerfile copies the repository to:

```text
/root/autodl-tensorrt-22.07-py3-image
```

