#!/usr/bin/env bash

# Idempotently symlink dotfiles into $HOME and $XDG_CONFIG_HOME

set -eu

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"
CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"

link_file() {
    local src="$1" dst="$2"
    mkdir -p "$(dirname "$dst")"

    if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
        return 0
    fi

    if [ -e "$dst" ] && [ ! -L "$dst" ]; then
        echo "Backing up existing $dst to $dst.bak"
        mv "$dst" "$dst.bak"
    fi

    ln -sfn "$src" "$dst"
    echo "Linked $dst -> $src"
}

link_file "$DOTFILES_DIR/zsh/.zprofile" "$HOME/.zprofile"
link_file "$DOTFILES_DIR/zsh/.zshrc" "$HOME/.zshrc"
link_file "$DOTFILES_DIR/git/.gitconfig" "$HOME/.gitconfig"
link_file "$DOTFILES_DIR/config/mise/config.toml" "$CONFIG_HOME/mise/config.toml"
link_file "$DOTFILES_DIR/config/ghostty/config" "$CONFIG_HOME/ghostty/config"
link_file "$DOTFILES_DIR/config/zed/settings.json" "$CONFIG_HOME/zed/settings.json"

ZINIT_HOME="${XDG_DATA_HOME:-$HOME/.local/share}/zinit/zinit.git"
if [ ! -d "$ZINIT_HOME" ]; then
    echo "Installing zinit..."
    mkdir -p "$(dirname "$ZINIT_HOME")"
    git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

if command -v mise &> /dev/null; then
    echo "Installing mise toolchains..."
    mise install --yes || echo "WARNING: mise install had errors, re-run 'mise install' later" >&2
fi

echo "All dotfiles linked"
