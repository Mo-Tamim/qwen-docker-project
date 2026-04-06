#!/usr/bin/env bash
set -euo pipefail

echo "===== Configuring NVIDIA runtime for Docker ====="
sudo nvidia-ctk runtime configure --runtime=docker

echo
echo "===== Restarting Docker ====="
sudo systemctl restart docker

echo
echo "===== Testing GPU inside Docker ====="
docker run --rm --gpus all nvidia/cuda:12.9.0-base-ubuntu24.04 nvidia-smi

echo
echo "===== Writing install log ====="
cat << 'LOGEOF' >> INSTALL_LOG.md

## Step 2 - Configure Docker GPU Runtime

Commands run:
- `sudo nvidia-ctk runtime configure --runtime=docker`
- `sudo systemctl restart docker`
- `docker run --rm --gpus all nvidia/cuda:12.9.0-base-ubuntu24.04 nvidia-smi`

Result:
- Pending user confirmation / pasted output

LOGEOF

echo "Done."
