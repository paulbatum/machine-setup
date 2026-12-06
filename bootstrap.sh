#!/usr/bin/env bash
# Set up this machine from this repo: install chezmoi if needed, then apply.
# Asks nothing itself; sign-ins (git identity, gh, Tailscale, boat) are printed as
# follow-up steps. Safe to re-run.
set -euo pipefail
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export PATH="$HOME/.local/bin:$PATH"
if ! command -v chezmoi >/dev/null 2>&1; then
  echo "==> Installing chezmoi"
  sh -c "$(curl -fsLS get.chezmoi.io)" -- -b "$HOME/.local/bin"
fi
# Without a terminal (e.g. a boat setup script) chezmoi can't ask before overwriting
# a managed file that something else changed, so use the repo's version.
force=()
{ : </dev/tty; } 2>/dev/null || force=(--force)
chezmoi init --apply "${force[@]}" --source "$repo"
