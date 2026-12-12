#!/usr/bin/env bash
#
#
# Deno setup
# 	- More info at https://deno.com/
# 	- Install commands from https://docs.deno.com/runtime/getting_started/installation/
#   - Dx alias setup command from https://docs.deno.com/runtime/reference/cli/x/
#   - To run this script:
#     - Clone this repo
#     - Open that dir in a new terminal
#     - Run: bash ./setup.sh
#     - Run: bash ./dev/deno.sh
#
#

source "$HOME/Dotfiles/utils.sh"
REPO="$(dir_repo)"
OS="$(os)"
cd "$REPO"

if [[ "$OS" == "Windows" ]]; then
  error 'Please install Deno for Windows manually - https://deno.com/'
  exit 0
fi

info 'Installing Deno'
curl -fsSL https://deno.land/install.sh | sh -s -- -y > /dev/null 2>&1

info "Setup the 'dx' alias for 'deno x'"
echo 'alias dx="deno x"' >> "$HOME/.bashrc"

info "Setup the 'dt' alias for 'deno task'"
echo 'alias dt="deno task"' >> "$HOME/.bashrc"

warn 'Reloading shell to apply changes'

source "$HOME/.bashrc"

success "Installed Deno $(deno --version | awk 'NR==1 {print $2}')"
