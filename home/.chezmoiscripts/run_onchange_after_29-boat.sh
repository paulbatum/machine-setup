#!/usr/bin/env bash
# boat CLI via its installer (to ~/.ascii/bin, linked into ~/.local/bin), then its
# interactive onboarding. SHELL=sh stops the installer editing ~/.zshrc and ~/.zshenv,
# which chezmoi manages: the `boat` shell function lives in home/dot_zshrc instead.
set -euo pipefail
if [ ! -x "$HOME/.ascii/bin/boat" ]; then
  echo "==> Installing boat"
  curl -fsSL https://boat.dev/install | SHELL=/bin/sh sh \
    || echo "boat setup did not finish; run 'boat onboard' to retry onboarding."
  [ -x "$HOME/.ascii/bin/boat" ]
fi
