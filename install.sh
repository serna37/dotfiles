#!/bin/bash
set -euo pipefail

BASE="https://raw.githubusercontent.com/serna37/dotfiles/main"

run_remote() {
  /bin/bash -c "$(curl -fsSL "${BASE}/$1")"
}

if [ -n "${CODESPACES:-}" ]; then
  run_remote "os/debian/setup.sh"
  run_remote "shell/bash/setup.sh"
  run_remote "vim/full/setup.sh"
elif [ "$(uname -s)" = "Darwin" ]; then
  run_remote "os/mac/setup.sh"
  run_remote "shell/zsh/setup.sh"
  run_remote "vim/light/setup.sh"
elif [ "$(uname -s)" = "Linux" ]; then
  run_remote "os/debian/setup.sh"
  run_remote "shell/bash/setup.sh"
  run_remote "vim/light/setup.sh"
else
  echo "未対応の環境です" >&2
  exit 1
fi
