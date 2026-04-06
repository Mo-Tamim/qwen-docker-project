# Installation Log

## Step 1 - Prerequisites Check
- Verified Ubuntu 24.04
- Verified NVIDIA GPU (TITAN Xp, 12GB)
- Verified Docker installed
- Verified nvidia-container-toolkit installed

---

## Step 2 - Configure Docker GPU Runtime
Commands:
- sudo nvidia-ctk runtime configure --runtime=docker
- sudo systemctl restart docker
- docker run --rm --gpus all nvidia/cuda:12.9.0-base-ubuntu24.04 nvidia-smi

Result:
- GPU successfully accessible inside Docker

---

## Step 3 - Start Ollama Container
- Initial attempt failed due to port 11434 already in use
- Fixed by switching to port 11500

Command:
docker run -d \
  --name ollama \
  --restart unless-stopped \
  -p 11500:11434 \
  --gpus all \
  -v ollama:/root/.ollama \
  ollama/ollama

Result:
- Ollama running successfully

---

## Step 4 - Pull Models
Pulled:
- qwen3.5:0.8b
- qwen3.5:2b
- qwen3.5:4b

---

## Step 5 - Initial Test
- Model worked but showed "Thinking..." output (reasoning mode)

---

## Step 6 - Fix Thinking Mode
- Discovered correct fix:
  --think=false (runtime flag)

---

## Step 7 - Model Selection
Test results:

| Model        | Performance | Notes |
|-------------|------------|------|
| 0.8B        | Very fast  | Low quality |
| 2B          | Fast       | Good |
| 4B          | Fast       | Best balance ✅ |
| 9B+         | Not tested | Likely too heavy |

Final choice:
- qwen3.5:4b

---

## Step 8 - Final Setup
Created launcher script:

scripts/run_qwen_clean.sh

Usage:
bash scripts/run_qwen_clean.sh

---

## Final System State
- Docker + GPU working
- Ollama running in container
- Qwen 3.5 4B working smoothly
- Clean inference via script
