#!/usr/bin/env bash
# Log gh in to GitHub (with the scope to register SSH keys) when run from a terminal.
# Runs on every apply; does nothing once logged in with the scope.
set -euo pipefail
export PATH="$HOME/.local/share/mise/shims:$HOME/.local/bin:$PATH"
command -v gh >/dev/null 2>&1 || exit 0

# gh logged in by a token from the environment (boat, CI, codespaces): whatever set it
# owns it, so gh can't add scopes to it. Git uses it over HTTPS instead.
if [ -n "${GH_TOKEN:-}${GITHUB_TOKEN:-}" ]; then
  exit 0
fi

if gh auth status -h github.com >/dev/null 2>&1; then
  gh auth status -h github.com 2>&1 | grep -q "admin:public_key" && exit 0
  action=(gh auth refresh -h github.com -s admin:public_key)
else
  action=(gh auth login -h github.com -p https -w -s admin:public_key)
fi

# Needs a person at a terminal; agent shells have none.
if ! { : </dev/tty; } 2>/dev/null; then
  echo "!! gh needs logging in (with admin:public_key). In a terminal run: ${action[*]} && chezmoi apply"
  exit 0
fi
echo "==> GitHub login for gh (approve in the browser)"
"${action[@]}" </dev/tty
