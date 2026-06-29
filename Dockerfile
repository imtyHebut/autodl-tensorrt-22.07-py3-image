FROM nvcr.io/nvidia/tensorrt:22.07-py3

LABEL org.opencontainers.image.title="AutoDL TensorRT 22.07 Py3 for YOLOv5 TensorRT"
LABEL org.opencontainers.image.description="Official NVIDIA TensorRT 22.07 Py3 base image with TensorRT 8.4.1.5 for legacy YOLOv5 TensorRT engine deployment."
LABEL org.opencontainers.image.source="https://github.com/imtyHebut/autodl-tensorrt-22.07-py3-image"

ENV DEBIAN_FRONTEND=noninteractive \
    PYTHONUNBUFFERED=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1

WORKDIR /root/autodl-tensorrt-22.07-py3-image
COPY . /root/autodl-tensorrt-22.07-py3-image

RUN python3 -m pip install --no-cache-dir \
      fastapi==0.115.0 \
      uvicorn[standard]==0.30.6 \
      python-multipart==0.0.9 \
      Pillow==10.4.0 \
      numpy==1.23.3 \
  && python3 /root/autodl-tensorrt-22.07-py3-image/scripts/check_env.py

CMD ["python3", "/root/autodl-tensorrt-22.07-py3-image/scripts/check_env.py"]
