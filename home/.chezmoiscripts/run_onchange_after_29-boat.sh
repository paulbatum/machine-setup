#!/usr/bin/env bash
# boat CLI, installed the way https://boat.dev/install does it, minus its interactive
# onboarding and its edits to ~/.zshrc and ~/.zshenv (chezmoi manages those; the `boat`
# shell function lives in home/dot_zshrc). Sign in separately: `boat login`, or
# `boat login --key-stdin` with an API token on machines without a browser.
# The CLI updates itself, so this only installs.
set -euo pipefail
bin_dir="$HOME/.ascii/bin"
[ -x "$bin_dir/boat" ] && exit 0

case "$(uname -s)-$(uname -m)" in
  Linux-x86_64) platform=linux-x64 ;;
  Linux-aarch64) platform=linux-arm64 ;;
  *) echo "boat: unsupported platform $(uname -s)-$(uname -m)" >&2; exit 1 ;;
esac

echo "==> Installing boat"
url="https://boat.dev/api/boat/cli/download?platform=$platform&channel=prod"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
curl -fsSL "$url&integrity=sha256" -o "$tmp/SHA256SUMS"
curl -fsSL "$url" -o "$tmp/boat-$platform"
(cd "$tmp" && grep -E "^[0-9a-fA-F]{64} [ *]?boat-$platform\$" SHA256SUMS | sha256sum -c --quiet -)

mkdir -p "$bin_dir" "$HOME/.local/bin"
install -m 755 "$tmp/boat-$platform" "$bin_dir/boat"
ln -sfn "$bin_dir/boat" "$HOME/.local/bin/boat"

# The CLI keeps its sign-in token in this file, so only create it.
config="${XDG_CONFIG_HOME:-$HOME/.config}/ascii/boat/config.json"
if [ ! -e "$config" ]; then
  mkdir -p "$(dirname "$config")"
  printf '{\n  "api_url": "https://boat.dev",\n  "channel": "prod"\n}\n' > "$config"
fi
echo "boat installed. Sign in with: boat login"
