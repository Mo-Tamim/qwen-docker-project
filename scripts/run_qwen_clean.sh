#!/usr/bin/env bash
set -euo pipefail

MODEL="${1:-qwen3.5:4b}"
CONTAINER_NAME="ollama"

docker exec -it "$CONTAINER_NAME" ollama run "$MODEL" --think=false
