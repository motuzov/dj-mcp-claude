#!/usr/bin/env bash
set -euo pipefail

docker run -d \
  --name jupyter-dev \
  -e JUPYTER_TOKEN="$(cat ~/.config/jupyter-dev/token)" \
  -v "$PWD":/home/jovyan/work \
  -v claude-config:/home/jovyan/.claude \
  -p 127.0.0.1:8888:8888 \
  my-jupyter-dev