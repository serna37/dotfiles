#!/bin/bash
set -euo pipefail

# swapファイルを作成し、ディスクのうち2GiBをメモリ退避用として割当
if [ ! -f /swapfile ]; then
  fallocate -l 2G /swapfile
  chmod 600 /swapfile
  mkswap /swapfile
  swapon /swapfile
  echo '/swapfile none swap sw 0 0' >> /etc/fstab
  sysctl vm.swappiness=10
  echo 'vm.swappiness=10' >> /etc/sysctl.conf
fi

# ユーザを作成しdotfilesを適用
# ユーザはVM作成後の初回SSH接続時に作成されるため、startup-script時点で作っておく必要がある
TARGET_USER="g37serna37serna37serna"
if ! id "$TARGET_USER" >/dev/null 2>&1; then
  useradd -m -s /bin/bash "$TARGET_USER"
fi
# sudoer追加
usermod -aG sudo "$TARGET_USER"
echo "${TARGET_USER} ALL=(ALL) NOPASSWD:ALL" > "/etc/sudoers.d/90-${TARGET_USER}"
chmod 440 "/etc/sudoers.d/90-${TARGET_USER}"
visudo -cf "/etc/sudoers.d/90-${TARGET_USER}"
# dotfiles導入
su - "$TARGET_USER" -c 'curl -fSsL https://raw.githubusercontent.com/serna37/dotfiles/main/install.sh | sh'
