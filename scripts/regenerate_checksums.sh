#!/data/data/com.termux/files/usr/bin/sh
set -eu

cd "$(dirname "$0")/.."
version="$(cat version.txt)"
printf '%s\n' "$version" | grep -Eq '^[0-9]+\.[0-9]+\.[0-9]+$' || { echo "Invalid version.txt" >&2; exit 1; }
tmp="$(mktemp checksums.txt.XXXXXX)"
trap 'rm -f "$tmp"' EXIT HUP INT TERM
{
  printf '# version: %s\n' "$version"
  sha256sum auto_reels_launcher.py updater.py
} > "$tmp"
mv "$tmp" checksums.txt
