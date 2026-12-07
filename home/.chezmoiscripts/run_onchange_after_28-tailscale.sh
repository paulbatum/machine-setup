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
  hostname_flag=""
  if [ -d /mnt/c ] && command -v hostname.exe >/dev/null 2>&1; then
    hostname_flag=" --hostname=$(cd /mnt/c && hostname.exe | tr -d '\r' | tr 'A-Z_' 'a-z-')-wsl"
  fi
  user="${USER:-$(id -un)}"
  echo "!! Tailscale is not logged in. Run: sudo tailscale up --operator=$user$hostname_flag"
fi
