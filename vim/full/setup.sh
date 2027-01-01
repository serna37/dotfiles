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

install_file "vim/full/coc-settings.json"  "$HOME/.vim/coc-settings.json"
install_file "vim/full/common-settings.vim"   "$HOME/.vim/after/plugin/common-settings.vim"
install_file "vim/full/.vimrc"  "$HOME/.vimrc"

# プラグイン導入用にvim-plug
curl -fSsLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
# 依存プラグインのためにNodeJS(nvm)
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.42.0/install.sh | bash

echo 'vim -c "PlugInstall"  または  vim中でPlugInstallコマンドを実行してください'
