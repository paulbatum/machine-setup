#!/usr/bin/env bash
# Git name and email are per machine and kept out of the repo, in ~/.gitconfig.local
# (included by ~/.gitconfig). Remind until they are set.
if [ -z "$(git config user.name)" ] || [ -z "$(git config user.email)" ]; then
  echo "!! Git name/email not set. Run:"
  echo "   git config --file ~/.gitconfig.local user.name \"Your Name\""
  echo "   git config --file ~/.gitconfig.local user.email you@example.com"
fi
