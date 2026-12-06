#!/usr/bin/env bash
# Rex's agent skill and session-start hooks, for every agent on this machine that Rex supports.
# `rex skill setup` writes a small skill stub and merges its hook into each agent's own settings
# file, leaving the rest alone; both defer to the installed rex binary for content. Running it on
# every apply picks up anything a Rex upgrade changes. Prints only what it changed.
set -euo pipefail
command -v rex >/dev/null || exit 0

if ! out="$(rex skill setup --autostart=false --json 2>&1)"; then
  echo "!! rex skill setup failed: $out"
  exit 0
fi
python3 -c '
import json, sys
for s in json.load(sys.stdin).get("steps", []):
    if s.get("change") not in ("unchanged", "skipped"):
        print("==> Rex", s.get("kind"), s.get("change") + ":", s.get("path", ""))
' <<<"$out"
