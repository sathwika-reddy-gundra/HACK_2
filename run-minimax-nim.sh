#!/usr/bin/env bash
set -euo pipefail

if [[ -z "${NGC_API_KEY:-}" ]]; then
  echo "NGC_API_KEY is not set." >&2
  echo "Run: export NGC_API_KEY='your-nvidia-key'" >&2
  exit 1
fi

LOCAL_NIM_CACHE="${LOCAL_NIM_CACHE:-$HOME/.cache/nim}"
mkdir -p "$LOCAL_NIM_CACHE"
chmod -R a+w "$LOCAL_NIM_CACHE"

docker run -it --rm \
  --gpus all \
  --shm-size=16GB \
  -e NGC_API_KEY \
  -v "$LOCAL_NIM_CACHE:/opt/nim/.cache" \
  -p 8000:8000 \
  nvcr.io/nim/minimax-ai/minimax-m27:latest
