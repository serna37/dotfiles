#!/bin/bash
set -euo pipefail

BASE="https://raw.githubusercontent.com/serna37/dotfiles/main"
tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT

install_file() {
  mkdir -p "$(dirname "$2")"
  curl -fSsL -o "$tmp" "${BASE}/$1"
  mv "$tmp" "$2"
}

install_file "shell/zsh/.gitconfig"  "$HOME/.gitconfig"
install_file "shell/zsh/.p10k.zsh"   "$HOME/.p10k.zsh"
install_file "shell/zsh/.zshrc"      "$HOME/.zshrc"
install_file "shell/zsh/config.toml" "$HOME/.config/mise/config.toml"
install_file "shell/zsh/yazi.toml"   "$HOME/.config/yazi/yazi.toml"