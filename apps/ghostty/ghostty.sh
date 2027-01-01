#!/usr/bin/env bash
#
#
# Setup Ghostty terminal emulator - https://github.com/ghostty-org/ghostty
#
#

source "$HOME/Dotfiles/utils.sh"
REPO="$(dir_repo)"
DIR="$(dir_this)"
OS="$(os)"
cd "$REPO"

CONFIG_DIR="$HOME"
CONFIG_FILE="$DIR/config.linux.ghostty"

if [[ "$OS" == "Windows" ]]; then
  error "This script requires Linux or macOS."
  exit 1
fi

warn 'Requesting sudo'
sudo -v

if [[ "$OS" == "macOS" ]]; then
  CONFIG_DIR="$HOME/Library/Application Support/com.mitchellh.ghostty"

  mkdir -p "$CONFIG_DIR"
  CONFIG_FILE="$DIR/config.macos.ghostty"

  # From https://ghostty.org/docs/install/binary#macos
  info "Installing Ghostty via Homebrew"
  brew install --cask ghostty
else
  if [[ "$OS" == "Fedora Atomic" || "$OS" == "Bazzite" ]]; then
    # From https://ghostty.org/docs/install/binary#atomic-desktops-(silverblue)
    info "Installing Ghostty via rpm-ostree"
    . /etc/os-release
    curl -fsSL "https://copr.fedorainfracloud.org/coprs/scottames/ghostty/repo/fedora-${VERSION_ID}/scottames-ghostty-fedora-${VERSION_ID}.repo" | sudo tee /etc/yum.repos.d/_copr:copr.fedorainfracloud.org:scottames:ghostty.repo > /dev/null
    rpm-ostree refresh-md && rpm-ostree install ghostty
  elif [[ "$OS" == "Fedora" ]]; then
    # From https://ghostty.org/docs/install/binary#fedora
    info "Installing Ghostty via dnf"
    sudo dnf copr enable scottames/ghostty
    sudo dnf install ghostty -y
  elif [ "$(os_arch_based)" ]; then
  	# From https://ghostty.org/docs/install/binary#arch-linux
    info "Installing Ghostty via Pacman"
   	sudo pacman -Syu --noconfirm ghostty
  elif [ "$(os_debian_based)" ]; then
    # From https://ghostty.org/docs/install/binary#ubuntu
    info "Installing Ghostty via Ubuntu install script"
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/mkasberg/ghostty-ubuntu/HEAD/install.sh)"
  fi

  # Otherwise, assume this is a Linux machine that already has Ghostty installed
  # From https://ghostty.org/docs/config
  CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/ghostty"
  mkdir -p "$CONFIG_DIR"
fi

if [ -f "$CONFIG_DIR/config.ghostty" ]; then
  echo "Moving '$CONFIG_DIR/config.ghostty' to '$CONFIG_DIR/config.ghostty.old'"
  [[ -f "$CONFIG_DIR/config.ghostty.old" ]] && rm "$CONFIG_DIR/config.ghostty.old"
  mv "$CONFIG_DIR/config.ghostty" "$CONFIG_DIR/config.ghostty.old"
fi

info "Adding symlink - '$CONFIG_FILE' > '$CONFIG_DIR/config.ghostty'"

ln -s "$CONFIG_FILE" "$CONFIG_DIR/config.ghostty"
