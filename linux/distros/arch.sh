#!/usr/bin/env bash
#
#
# Arch-based Linux: Setup system
#
#

source "$HOME/Dotfiles/utils.sh"
REPO="$(dir_repo)"
OS="$(os)"
OS_ARCH="$(os_arch_based)"
cd "$REPO"

if [ ! OS_ARCH ]; then
  echo "This script requires an Arch based Linux distro."
  exit 0
fi

warn 'Requesting sudo access'
sudo -v

info 'Install system packages'

sudo pacman -Syu --noconfirm \
  git git-lfs zip \
  bluez bluez-libs bluez-utils \
  wl-clipboard cronie \
  chafa ddcutil fastfetch > /dev/null 2>&1

info 'Update system package cache config'
sudo paccache -rk2 > /dev/null 2>&1

success 'Setup complete, a restart is recommended'
