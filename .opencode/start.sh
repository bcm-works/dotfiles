#!/usr/bin/env bash
#
#
# Run the OpenCode CLI tool using config from cli.json
#
#

REPO="$(cd "$(dirname "$0")/.." && pwd)"

if [ ! "$(command -v opencode)" ]; then
  echo 'Install OpenCode first - https://opencode.ai/terminal';
  exit 1;
fi

CFG=$(cat "$REPO/.opencode/cli.json")

OPENCODE_CLI_CONFIG_CONTENT=$CFG opencode

