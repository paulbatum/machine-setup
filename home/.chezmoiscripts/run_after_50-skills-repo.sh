#!/usr/bin/env bash
# Clone the skills repo (own + vendored third-party skills) to ~/.agents/skills.
# Runs on every apply; does nothing once cloned. Never pulls: update it with git yourself.
set -euo pipefail
export PATH="$HOME/.local/share/mise/shims:$HOME/.local/bin:$PATH"

dir="$HOME/.agents/skills"
[ -d "$dir/.git" ] && exit 0

mkdir -p "$(dirname "$dir")"
# Clone into a staging dir first so pre-existing entries (e.g. rex/ from 65-rex-skill.sh
# on a pass before gh login) don't make git clone refuse a non-empty target.
tmp="$(mktemp -d "${dir}.clone.XXXXXX")"
trap 'rm -rf "$tmp"' EXIT

# SSH where this machine's key is on GitHub; otherwise HTTPS through gh's login
# (e.g. a boat sandbox, whose GitHub token can't register SSH keys).
if git clone -q git@github.com:paulbatum/skills.git "$tmp/repo" 2>/dev/null \
   || git clone -q https://github.com/paulbatum/skills.git "$tmp/repo" 2>/dev/null; then
  mkdir -p "$dir"
  cp -a "$tmp/repo/." "$dir/"
  echo "==> Cloned skills repo to $dir"
else
  echo "!! Could not clone paulbatum/skills (private; needs GitHub access over SSH or gh)."
  echo "   Run: gh auth login && chezmoi apply"
fi
