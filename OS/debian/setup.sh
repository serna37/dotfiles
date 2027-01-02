#!/bin/bash
set -euo pipefail

sudo apt update
sudo apt install -y vim tmux git gh tig

if ! sudo apt install -y neofetch; then
  echo "warn: neofetch のインストールに失敗したためスキップします" >&2
fi