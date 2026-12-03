#!/usr/bin/env bash
# Tailscale inside WSL, as its own node: under WSL's NAT networking, other devices can
# reach dev servers here only through it. Tailscale's installer adds its apt repo, so
# `apt upgrade` keeps it current. Needs sudo: run `chezmoi apply` in a terminal.
set -euo pipefail
if ! command -v tailscale >/dev/null 2>&1; then
  echo "==> Installing Tailscale"
  curl -fsSL https://tailscale.com/install.sh | sh
fi
if ! tailscale status >/dev/null 2>&1; then
  # A WSL node is named after its Windows host plus -wsl (see AGENTS.md).
  name=$(cd /mnt/c 2>/dev/null && hostname.exe | tr -d '\r' | tr 'A-Z_' 'a-z-')-wsl
  echo "!! Tailscale is not logged in. Run: sudo tailscale up --operator=$USER --hostname=$name"
fi
