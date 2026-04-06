# AGENT_CONTEXT.md

## Purpose
This project sets up a local LLM environment on Ubuntu using Docker, NVIDIA GPU support, Ollama, and Qwen 3.5 models.

This file is intended for an AI agent or future automation system that needs to quickly understand:
- what this project does
- what is already installed
- how to use it
- what choices were made during setup
- when this local model stack should be used

## Project Summary
The machine is an Ubuntu workstation with an NVIDIA GPU.
Docker is installed and GPU passthrough to containers is working.
Ollama is running inside a Docker container.
Qwen 3.5 models were pulled and tested locally.

The current best-performing model on this machine is:

`qwen3.5:4b`

This model was chosen because it gives a good balance of:
- speed
- output quality
- GPU fit

## Host Environment
- OS: Ubuntu 24.04.2 LTS
- GPU: NVIDIA TITAN Xp
- VRAM: 12 GB
- NVIDIA driver works correctly
- Docker works correctly
- nvidia-container-toolkit is installed
- Docker GPU runtime has been configured successfully

## Container Setup
Ollama runs in a Docker container named:

`ollama`

The container uses:
- host port `11500`
- container port `11434`

So the local Ollama endpoint is:

`http://localhost:11500`

The port was changed from 11434 because 11434 was already in use on the host.

## Installed Models
The following models were pulled into Ollama:
- `qwen3.5:0.8b`
- `qwen3.5:2b`
- `qwen3.5:4b`

## Preferred Model
Preferred default model:

`qwen3.5:4b`

Reason:
- noticeably better than 0.8b
- still fast on this GPU
- worked well in testing
- better daily-use choice than 2b

## Important Runtime Note
By default, Qwen 3.5 may show "thinking" or reasoning output.

To disable that behavior, the runtime command must include:

`--think=false`

This is important.

Do not assume the model is broken if it shows long reasoning traces.
Use the no-thinking runtime flag.

## Recommended Run Command
Preferred run command:

```bash
docker exec -it ollama ollama run qwen3.5:4b --think=false
````

## Project Script

A convenience script should be used when available:

```bash
bash scripts/run_qwen_clean.sh
```

If this script exists, it should be preferred over manually typing the full Ollama command.

## When an AI Agent Should Use This Project

Use this local stack when:

* a local LLM is needed
* privacy matters
* offline or local inference is preferred
* GPU-backed local experimentation is needed
* a lightweight alternative to cloud APIs is sufficient
* testing prompts or workflows locally

## When an AI Agent Should Not Prefer This Project

Do not prefer this stack when:

* the task requires very large models
* the task requires state-of-the-art reasoning beyond what 4B can provide
* multimodal features are needed and not already configured
* cloud APIs are explicitly required
* a workflow depends on model features not supported by Ollama/Qwen here

## Operational Assumptions

Before using this project, verify:

1. Docker is running
2. the `ollama` container is running
3. the preferred model is available
4. the run command uses `--think=false`

Useful checks:

```bash
docker ps
docker exec -it ollama ollama list
curl http://localhost:11500
```

Expected curl result:

`Ollama is running`

## Known Decisions Made During Setup

1. Docker GPU runtime was configured using NVIDIA container tooling
2. GPU access inside Docker was verified with `nvidia-smi`
3. Ollama was deployed in Docker rather than directly on the host
4. Host port 11500 was chosen because 11434 was occupied
5. Qwen 3.5 4B was selected as the best practical default model
6. `--think=false` is required for clean responses

## Known Constraints

* GPU is older generation hardware
* VRAM is limited to 12 GB
* very large models are not suitable
* 4B is a practical sweet spot
* 9B and above may be too slow or too memory-heavy for comfortable use

## If Extending This Project

A future agent may add:

* a web UI
* API wrappers
* Python integration
* prompt libraries
* RAG/document ingestion
* startup scripts
* docker-compose support
* systemd automation
* benchmarking scripts

## Safe Default Behavior for Agents

If unsure what to use, do this:

1. ensure Docker is running
2. ensure the `ollama` container is running
3. use `qwen3.5:4b`
4. include `--think=false`
5. test with a simple prompt first

## Human Owner Intent

The owner wants:

* a reproducible local LLM project
* markdown documentation
* reusable scripts
* step-by-step setup
* future maintainability
* a project structure that both humans and AI agents can understand quickly

