#!/usr/bin/env bash
set -euo pipefail

MODEL="${1:-qwen3.5:0.8b}"
CONTAINER_NAME="ollama"

echo "===== Pulling model: $MODEL ====="
docker exec -it "$CONTAINER_NAME" ollama pull "$MODEL"

echo
echo "===== Installed models ====="
docker exec -it "$CONTAINER_NAME" ollama list

echo
echo "===== Writing install log ====="
cat << LOGEOF >> INSTALL_LOG.md

## Step 4 - Pull Qwen Model

Commands run:
- docker exec -it ${CONTAINER_NAME} ollama pull ${MODEL}
- docker exec -it ${CONTAINER_NAME} ollama list

Model pulled:
- ${MODEL}

Result:
- Pending user confirmation / pasted output

LOGEOF

echo "Done."
