#!/usr/bin/env bash
#
#
# Vim setup
#
#

source "$HOME/Dotfiles/utils.sh"
REPO="$(dir_repo)"
DIR="$(dir_this)"
BIN="$REPO/bin"
OS="$(os)"
cd "$REPO"

if [[ "$OS" == "macOS" || "$OS" == "Windows" ]]; then
  echo "This script requires Linux."
  exit 0
elif [[ "$OS" == "Ubuntu" ]]; then
  sudo apt -qq --assume-yes install vim > /dev/null 2>&1
  sudo select-editor
  sudo update-alternatives --config editor
elif [[ "$(os_arch_based)" ]]; then
  sudo pacman -Syu --noconfirm vim  > /dev/null 2>&1
  echo 'export EDITOR=vim' >> "$HOME/.bashrc"
fi

mkdir -p "$HOME/.vim/colors"

[[ -f "$HOME/.vimrc" ]] && mv "$HOME/.vimrc" "$HOME/.vimrc.old"

ln -s "$DIR/Tomorrow-Night-Bright.vim" "$HOME/.vim/colors/Tomorrow-Night-Bright.vim"
ln -s "$DIR/.vimrc" "$HOME/.vimrc"
