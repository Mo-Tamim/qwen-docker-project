# Qwen 3.5 Docker Project

## Overview
Run Qwen 3.5 locally using Docker + GPU (NVIDIA).

## Hardware
- GPU: NVIDIA TITAN Xp (12GB)

## Best Model
- qwen3.5:4b (best performance/quality balance)

## How to Run

Start Ollama (if not running):
docker start ollama

Run model:
bash scripts/run_qwen_clean.sh

## Notes
- Uses --think=false to disable reasoning output
- Port: http://localhost:11500

## Project Structure
- scripts/ → automation scripts
- INSTALL_LOG.md → full setup history
- README.md → usage guide
