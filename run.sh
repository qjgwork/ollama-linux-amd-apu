#!/bin/bash
set -e
set -x

export DOCKER_BUILDKIT=1

export TARGETARCH=linux/amd64

docker buildx build --network=host \
  --build-arg http_proxy=$http_proxy \
  --build-arg https_proxy=$https_proxy \
  --build-arg all_proxy=$all_proxy \
  --build-arg no_proxy=$no_proxy \
  --build-arg FLAVOR=rocm \
  -t ollama-custom:rocm-latest \
  --load . 2>&1 | tee build.log
