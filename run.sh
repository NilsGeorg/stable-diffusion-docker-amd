#!/bin/bash

docker run -it --rm \
  --name stable-diffusion-amd \
  --device=/dev/kfd \
  --device=/dev/dri \
  --group-add video \
  --cap-add=SYS_PTRACE \
  --security-opt seccomp=unconfined \
  --network=host \
  -v "$(pwd)/webui/models:/webui/models" \
  -v "$(pwd)/webui/outputs:/webui/outputs" \
  -v "$(pwd)/webui/extensions:/webui/extensions" \
  stable-diffusion-amd
