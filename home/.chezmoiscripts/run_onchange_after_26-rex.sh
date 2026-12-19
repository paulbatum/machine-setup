#!/usr/bin/env bash
# Rex server via its installer, which adds Superlogical's apt repo, so `apt upgrade`
# keeps it current. The Rex app on Windows connects to it over SSH (see README).
# Starts the personal server via systemd (`rex server install`) when available, or as a
# Fly.io Sprite service (`sprite-env services`) on Sprites. Needs sudo: run `chezmoi apply` in a terminal.
set -euo pipefail
if ! dpkg-query -W -f='${Status}' rex 2>/dev/null | grep -q "ok installed" \
   || ! rex version >/dev/null 2>&1; then
  echo "==> Installing Rex"
  curl -fsSL https://pkgs.superlogical.com/rex/install.sh | sh
  if [ -d /run/systemd/system ]; then
    rex server install
  elif command -v sprite-env >/dev/null 2>&1; then
    sprite-env services get rex >/dev/null 2>&1 \
      || sprite-env services create rex --cmd "$(command -v rex)" --args server,run --no-stream
  else
    echo "!! No supported service manager found; start Rex manually with: rex server start"
  fi
fi

# `rex server install` enables only rex.socket, which starts the server on the first local
# connection. Start it at boot too, so other devices can reach it over the tailnet.
# Only enables: starting or restarting here could end running sessions.
if [ -d /run/systemd/system ] && ! systemctl --user is-enabled --quiet rex.service; then
  echo "==> Starting Rex at boot"
  systemctl --user enable rex.service
fi
