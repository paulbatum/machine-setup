#!/usr/bin/env bash
# Set up this machine from this repo.
#
#   Fresh machine:  git clone <repo-url> ~/vibes/machine-setup && ~/vibes/machine-setup/bootstrap.sh
#   Re-apply:       chezmoi apply   (or just re-run this script)
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
bin_dir="$HOME/.local/bin"

if ! command -v chezmoi >/dev/null 2>&1 && [ ! -x "$bin_dir/chezmoi" ]; then
  echo "==> Installing chezmoi to $bin_dir"
  sh -c "$(curl -fsLS get.chezmoi.io)" -- -b "$bin_dir"
fi
export PATH="$bin_dir:$PATH"

# Cache sudo credentials up front so the apt step doesn't prompt mid-run.
sudo -v

chezmoi init --apply --source "$repo_dir"

echo
echo "Done. Open a new shell (or run: exec bash -l) to pick up PATH changes."
echo "Then authenticate GitHub:  gh auth login"
