#!/usr/bin/env bash
# agent-browser (installed by mise) needs its own Chrome plus the system libraries
# Chrome loads. --with-deps installs those with sudo: run `chezmoi apply` in a terminal.
set -euo pipefail
export PATH="$HOME/.local/share/mise/shims:$HOME/.local/bin:$PATH"
command -v agent-browser >/dev/null 2>&1 || exit 0
chrome=$(ls -d "$HOME"/.agent-browser/browsers/chrome-*/chrome 2>/dev/null | tail -1 || true)
if [ -z "$chrome" ] || ldd "$chrome" | grep -q "not found"; then
  echo "==> Installing agent-browser's Chrome and its system libraries"
  agent-browser install --with-deps
fi
