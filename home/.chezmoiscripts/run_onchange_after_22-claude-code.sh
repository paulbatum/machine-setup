#!/usr/bin/env bash
# Claude Code via its native installer (to ~/.local/bin). It updates itself, so this only installs.
set -euo pipefail
if [ ! -x "$HOME/.local/bin/claude" ] && ! command -v claude >/dev/null 2>&1; then
  echo "==> Installing Claude Code"
  curl -fsSL https://claude.ai/install.sh | bash
fi
