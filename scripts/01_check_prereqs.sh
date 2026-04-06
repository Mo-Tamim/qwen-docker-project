#!/bin/bash

echo "===== SYSTEM INFO ====="
lsb_release -a 2>/dev/null || cat /etc/os-release

echo ""
echo "===== KERNEL ====="
uname -r

echo ""
echo "===== NVIDIA-SMI ====="
nvidia-smi || echo "nvidia-smi not found"

echo ""
echo "===== DOCKER ====="
docker --version || echo "Docker not installed"

echo ""
echo "===== NVIDIA CONTAINER TOOLKIT ====="
dpkg -l | grep -i nvidia-container-toolkit || echo "Not installed"

echo ""
echo "===== DONE ====="
