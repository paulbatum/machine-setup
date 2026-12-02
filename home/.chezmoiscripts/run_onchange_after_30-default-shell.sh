#!/usr/bin/env bash
# Make zsh the login shell.
set -euo pipefail
zsh_path="$(command -v zsh)"
current="$(getent passwd "$USER" | cut -d: -f7)"
if [ "$current" != "$zsh_path" ]; then
  echo "==> Changing login shell to $zsh_path"
  sudo chsh -s "$zsh_path" "$USER"
fi
