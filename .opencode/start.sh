#!/usr/bin/env bash
#
#
# Run the OpenCode CLI tool using config from cli.json
#
#

REPO="$(cd "$(dirname "$0")/.." && pwd)"

# Attempt to install OpenCode if it isn't found
if [ ! "$(command -v opencode)" ]; then
  if [ -f "$HOME/Dotfiles/ai/ai.sh" ]; then
    bash "$HOME/Dotfiles/ai/ai.sh opencode"
  else
    echo 'Install OpenCode first - https://opencode.ai/terminal';
    exit 1;
  fi
fi

CFG=$(cat "$REPO/.opencode/cli.json")

OPENCODE_CLI_CONFIG_CONTENT=$CFG opencode

