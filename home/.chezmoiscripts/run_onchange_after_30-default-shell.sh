#!/usr/bin/env bash
# Make zsh the login shell.
set -euo pipefail
zsh_path="$(command -v zsh)"
user="${USER:-$(id -un)}"
current="$(getent passwd "$user" | cut -d: -f7)"
if [ "$current" != "$zsh_path" ]; then
  echo "==> Changing login shell to $zsh_path"
  sudo chsh -s "$zsh_path" "$user"
fi
