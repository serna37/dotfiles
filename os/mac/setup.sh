#!/bin/bash
set -euo pipefail

# Xcode
if ! xcode-select -p >/dev/null 2>&1; then
  echo "xcodeが未インストールです。以下コマンドを実行してください"
  echo "xcode-select --install"
  exit 0
fi

# Homebrew
if ! command -v brew >/dev/null 2>&1; then
  NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"

# パッケージ
brew install vim tmux git gh fastfetch
brew install --cask google-drive vorssaint gcloud-cli

MAS_IDS=(
  #1429033973 # RunCat EOS
  #6757801838 # RunCat Neo
)
if [ "${#MAS_IDS[@]}" -gt 0 ]; then
  brew install mas
  for app_id in "${MAS_IDS[@]}"; do
    mas install "$app_id"
  done
fi

# Mac固有設定

# Finderのキルを有効化
defaults write com.apple.finder QuitMenuItem -boolean true
# Finderがデフォルトで隠しファイルを表示
defaults write com.apple.finder AppleShowAllFiles -bool true
# Finderが.DS_Sotreを作らない
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true
# Finder再起動
killall Finder 2>/dev/null || true
