FROM quay.io/jupyter/scipy-notebook:latest

# curl is needed for the Claude Code installer
USER root
RUN apt-get update && apt-get install -y --no-install-recommends curl \
    && rm -rf /var/lib/apt/lists/*
USER ${NB_UID}

# Real-time collaboration + MCP helper extension, plus uv (provides uvx)
RUN pip install --no-cache-dir jupyter-collaboration jupyter-mcp-tools uv

# Claude Code CLI (native installer, goes to ~/.local/bin)
RUN curl -fsSL https://claude.ai/install.sh | bash
ENV PATH="/home/jovyan/.local/bin:${PATH}"

# Keep all Claude Code config (login + MCP servers) in one folder we can persist
ENV CLAUDE_CONFIG_DIR=/home/jovyan/.claude