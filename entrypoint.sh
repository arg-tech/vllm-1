#!/bin/sh

set -e
API_KEY=$(cat "/run/secrets/vllm_api_key")
export VLLM_API_KEY="$API_KEY"
export PYTORCH_CUDA_ALLOC_CONF=expandable_segments:True

exec python3 -m vllm.entrypoints.openai.api_server \
  --model Qwen/Qwen3-4B \
  --dtype half \
  --kv-cache-memory 2300000000 \
  --max-model-len 8192 \
  --max-num-seqs 16 \
  --max-num-batched-tokens 2048 \
  --enforce-eager \
  --block-size 16
