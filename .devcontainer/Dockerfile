FROM mcr.microsoft.com/devcontainers/cpp:1-ubuntu-24.04

# Tooling, OpenGL/GLU headers for glew, and SDL3's Linux build deps (see deps/SDL/docs/README-linux.md)
RUN apt-get update \
    && export DEBIAN_FRONTEND=noninteractive \
    && apt-get install -y --no-install-recommends \
        ninja-build pkg-config clangd clang-format clang-tidy \
        libgl-dev libglu1-mesa-dev libegl-dev libgles-dev \
        libx11-dev libxext-dev libxrandr-dev libxcursor-dev libxfixes-dev libxi-dev \
        libxss-dev libxtst-dev libxkbcommon-dev libwayland-dev wayland-protocols \
        libdecor-0-dev libdrm-dev libgbm-dev \
        libasound2-dev libpulse-dev libpipewire-0.3-dev \
        libudev-dev libdbus-1-dev libibus-1.0-dev \
        libgl1-mesa-dri libglx-mesa0 mesa-utils x11-utils \
    && rm -rf /var/lib/apt/lists/*

USER vscode

# Claude Code (native installer); login/config live in a volume mounted at CLAUDE_CONFIG_DIR
ENV CLAUDE_CONFIG_DIR=/home/vscode/.claude
ENV PATH=/home/vscode/.local/bin:$PATH
RUN mkdir -p "$CLAUDE_CONFIG_DIR" \
    && curl -fsSL https://claude.ai/install.sh | bash
