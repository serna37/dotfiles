#!/bin/bash
set -euo pipefail

# Mac用のセットアップ
# 基本的にリモートVM上で作業するため、MacにはGUI系ユーティリティのみ導入

if ! xcode-select -p >/dev/null 2>&1; then
  echo "xcodeが未インストールです。以下コマンドを実行してください"
  echo "xcode-select --install"
  exit 0
fi
echo "xcodeはインストール済みです"

# 1. Homebrewのセットアップ
if ! command -v brew >/dev/null 2>&1; then
  NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

if [ -x /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [ -x /usr/local/bin/brew ]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

# 2. パッケージのインストール
REPOS=(
  vim
  git
  gh
)

CASK_REPOS=(
  google-drive
  vorssaint
)

MAS_IDS=(
  #1429033973 # RunCat EOS
  #6757801838 # RunCat Neo
)

for pkg in "${REPOS[@]}"; do
  brew install "$pkg"
done

for cask in "${CASK_REPOS[@]}"; do
  brew install --cask "$cask"
done

if [ "${#MAS_IDS[@]}" -gt 0 ]; then
  brew install mas
  for app_id in "${MAS_IDS[@]}"; do
    mas install "$app_id"
  done
fi

# 3. Mac固有設定

# Finderのキルを有効化
defaults write com.apple.finder QuitMenuItem -boolean true

# Finderが.DS_Sotreを作らない
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true

# Finderがデフォルトで隠しファイルを表示
defaults write com.apple.finder AppleShowAllFiles -bool true

# Finder再起動
killall Finder 2>/dev/null || true
