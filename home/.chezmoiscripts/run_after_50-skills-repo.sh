#!/usr/bin/env bash
# Clone the skills repo (own + vendored third-party skills) to ~/.agents/skills.
# Runs on every apply; does nothing once cloned. Never pulls: update it with git yourself.
set -euo pipefail

dir="$HOME/.agents/skills"
[ -d "$dir/.git" ] && exit 0

mkdir -p "$(dirname "$dir")"
if git clone -q git@github.com:paulbatum/skills.git "$dir" 2>/dev/null; then
  echo "==> Cloned skills repo to $dir"
else
  echo "!! Could not clone paulbatum/skills (private; needs the SSH key on GitHub)."
  echo "   Run: gh auth login && chezmoi apply"
fi
