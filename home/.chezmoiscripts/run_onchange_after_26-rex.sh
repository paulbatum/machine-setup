#!/usr/bin/env bash
# Rex server via its installer, which adds Superlogical's apt repo, so `apt upgrade`
# keeps it current. The Rex app on Windows connects to it over SSH (see README).
# Then `rex server install` starts the personal server from a systemd user socket,
# with lingering so sessions survive logout. Needs sudo: run `chezmoi apply` in a terminal.
set -euo pipefail
if ! dpkg-query -W -f='${Status}' rex 2>/dev/null | grep -q "ok installed" \
   || ! rex version >/dev/null 2>&1; then
  echo "==> Installing Rex"
  curl -fsSL https://pkgs.superlogical.com/rex/install.sh | sh
  if [ -d /run/systemd/system ]; then
    rex server install
  else
    echo "!! systemd is not running; start Rex manually with: rex server start"
  fi
fi
