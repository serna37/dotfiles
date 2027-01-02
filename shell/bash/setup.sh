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

install_file "shell/.aliases"  "$HOME/.aliases"
install_file "shell/bash/.bashrc"  "$HOME/.bashrc"