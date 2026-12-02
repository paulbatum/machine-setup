#!/usr/bin/env bash
# Codex CLI via OpenAI's standalone installer (not mise): `codex update` and the
# app-server daemon's own update path understand this install method. It updates
# itself, so this only installs. Keep CODEX_HOME and CODEX_CLI_PATH unset (see docs/agent-config/codex.md).
set -euo pipefail
export PATH="$HOME/.local/bin:$PATH"
if ! command -v codex >/dev/null 2>&1; then
  echo "==> Installing Codex CLI"
  curl -fsSL https://chatgpt.com/codex/install.sh | sh
fi
