#!/usr/bin/env bash
#
#
# Setup Just command runner for the current user
#   - Installs Just, more info at https://github.com/casey/just
#   - Requires Homebrew (Linux or macOS) to be installed first - https://brew.sh/
#   - Creates a symlink at '~/justfile' to the 'justfile' in this dir
#   - When using my custom Bash Profile (setup via linux/bash/bash.sh), you can run 'hjust' from any dir
#
#

source "$HOME/Dotfiles/utils.sh"
DIR="$(dir_this)"
REPO="$(dir_repo)"
OS="$(os)"
cd "$REPO"

if [[ "$OS" == "Windows" ]]; then
  error 'Linux or macOS is required'
  exit 0
fi

if command -v brew > /dev/null 2>&1 ; then
  info 'Just: Installing via Homebrew'

  brew reinstall fzf --force > /dev/null 2>&1
  brew reinstall just --force > /dev/null 2>&1
else
  echo 'Just: Please install Just manually - https://github.com/casey/just#installation'
  exit 0
fi

if [ -f "$HOME/justfile" ]; then
  info "Just: Moving '$HOME/justfile' to '$HOME/justfile.old'"
  mv "$HOME/justfile" "$HOME/justfile.old"
fi

info "Just: Adding symlink - '$HOME/justfile' > '$DIR/justfile'"
ln -s "$DIR/justfile" "$HOME/justfile"

info "Just: Setup the 'hjust' alias for running 'just' with '~/justfile'"
echo 'alias hjust="just --justfile $HOME/justfile"' >> "$HOME/.bashrc"

warn 'Reloading shell to apply changes'
source "$HOME/.bashrc"
