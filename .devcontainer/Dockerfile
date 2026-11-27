FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

ARG NVIM_VERSION=v0.12.5
ARG TREE_SITTER_VERSION=v0.26.8

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        bat build-essential fd-find fzf jq ripgrep tmux unzip zsh \
    && ln -s /usr/bin/batcat /usr/local/bin/bat \
    && ln -s /usr/bin/fdfind /usr/local/bin/fd \
    && rm -rf /var/lib/apt/lists/*

RUN set -eu; \
    case "$(dpkg --print-architecture)" in \
        amd64) nvim_arch=x86_64; tree_sitter_arch=x64 ;; \
        arm64) nvim_arch=arm64; tree_sitter_arch=arm64 ;; \
        *) echo "Unsupported architecture for Neovim and Tree-sitter" >&2; exit 1 ;; \
    esac; \
    curl -fsSL "https://github.com/neovim/neovim/releases/download/${NVIM_VERSION}/nvim-linux-${nvim_arch}.tar.gz" -o /tmp/nvim.tar.gz; \
    mkdir -p /opt/nvim; \
    tar -xzf /tmp/nvim.tar.gz -C /opt/nvim --strip-components=1; \
    rm /tmp/nvim.tar.gz; \
    ln -s /opt/nvim/bin/nvim /usr/local/bin/nvim; \
    curl -fsSL "https://github.com/tree-sitter/tree-sitter/releases/download/${TREE_SITTER_VERSION}/tree-sitter-linux-${tree_sitter_arch}.gz" -o /tmp/tree-sitter.gz; \
    gzip -dc /tmp/tree-sitter.gz > /usr/local/bin/tree-sitter; \
    chmod 0755 /usr/local/bin/tree-sitter; \
    rm /tmp/tree-sitter.gz
