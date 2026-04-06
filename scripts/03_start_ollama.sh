#!/usr/bin/env bash
set -euo pipefail

CONTAINER_NAME="ollama"
PORT="11500"   # changed from 11434
VOLUME_NAME="ollama"

echo "===== Creating Docker volume if needed ====="
docker volume create "$VOLUME_NAME" >/dev/null

echo
echo "===== Removing old container if it exists ====="
if docker ps -a --format '{{.Names}}' | grep -qx "$CONTAINER_NAME"; then
  docker rm -f "$CONTAINER_NAME"
fi

echo
echo "===== Starting Ollama container on port $PORT ====="
docker run -d \
  --name "$CONTAINER_NAME" \
  --restart unless-stopped \
  -p ${PORT}:11434 \
  --gpus all \
  -v ${VOLUME_NAME}:/root/.ollama \
  ollama/ollama

echo
echo "===== Container status ====="
docker ps --filter "name=$CONTAINER_NAME"

echo
echo "===== Writing install log ====="
cat << LOGEOF >> INSTALL_LOG.md

## Step 3 - Start Ollama Container (Port Changed)

Commands run:
- docker run -d --name ollama --restart unless-stopped -p ${PORT}:11434 --gpus all -v ollama:/root/.ollama ollama/ollama

Notes:
- Host port ${PORT} mapped to container port 11434

Result:
- Pending user confirmation

LOGEOF

echo "Done."
