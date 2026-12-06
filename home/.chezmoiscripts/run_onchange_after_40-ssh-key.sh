#!/usr/bin/env bash
# One SSH key per machine (never copied between machines), registered with GitHub via gh.
# Idempotent: safe to re-run with `chezmoi apply`.
set -euo pipefail
export PATH="$HOME/.local/share/mise/shims:$HOME/.local/bin:$PATH"

# gh logged in by a token from the environment (boat, CI, codespaces): whatever set it
# owns it, so gh can't add scopes to it. Git uses it over HTTPS instead.
if [ -n "${GH_TOKEN:-}${GITHUB_TOKEN:-}" ]; then
  exit 0
fi

key="$HOME/.ssh/id_ed25519"
title="$(whoami)@$(hostname)"

mkdir -p "$HOME/.ssh" && chmod 700 "$HOME/.ssh"

if [ ! -f "$key" ]; then
  echo "==> Generating SSH key $key ($title)"
  ssh-keygen -t ed25519 -C "$title" -f "$key" -N "" -q
fi

# Trust GitHub's host keys, fetched over HTTPS from GitHub's API (no trust-on-first-use).
known="$HOME/.ssh/known_hosts"
if ! grep -q '^github.com ' "$known" 2>/dev/null; then
  echo "==> Adding github.com host keys to $known"
  curl -fsSL https://api.github.com/meta \
    | python3 -c 'import json,sys; [print("github.com", k) for k in json.load(sys.stdin)["ssh_keys"]]' \
    >> "$known"
  chmod 600 "$known"
fi

# Register the public key with GitHub if gh can.
if ! command -v gh >/dev/null 2>&1 || ! gh auth status >/dev/null 2>&1; then
  echo "!! gh not logged in; skipping GitHub key registration. Run: gh auth login, then chezmoi apply"
  exit 0
fi
pub="$(cut -d' ' -f1,2 "$key.pub")"
if gh ssh-key list 2>/dev/null | grep -qF "$(cut -d' ' -f2 <<<"$pub")"; then
  exit 0
fi
if gh ssh-key add "$key.pub" --title "$title" 2>/dev/null; then
  echo "==> Registered SSH key with GitHub as '$title'"
else
  echo "!! Could not register SSH key with GitHub (gh needs the admin:public_key scope)."
  echo "   Run: gh auth refresh -h github.com -s admin:public_key && chezmoi apply"
fi
