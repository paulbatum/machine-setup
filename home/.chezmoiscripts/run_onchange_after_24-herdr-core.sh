#!/usr/bin/env bash
# herdr-core (hc) via its installer (to ~/.local/bin). The Herdr app on Windows
# connects to it. `hc update` updates it, so this only installs.
set -euo pipefail
export PATH="$HOME/.local/bin:$PATH"
if [ ! -x "$HOME/.local/bin/herdr-core" ]; then
  echo "==> Installing herdr-core"
  curl -fsSL https://releases.herdr.dev/core/install.sh | sh
fi
