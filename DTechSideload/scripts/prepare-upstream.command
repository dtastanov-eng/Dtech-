#!/bin/bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
VENDOR="$ROOT/Vendor"
DEST="$VENDOR/AltStore-Upstream"

echo "DTech Sideload — upstream setup"
echo "Downloads the official AltStore source and required submodules."

if ! command -v git >/dev/null 2>&1; then
  echo "ERROR: Git is missing. Install Xcode Command Line Tools first."
  exit 1
fi
if ! xcode-select -p >/dev/null 2>&1; then
  echo "ERROR: Xcode is not configured. Install Xcode and open it once."
  exit 1
fi

mkdir -p "$VENDOR"
if [ -d "$DEST/.git" ]; then
  echo "Refreshing generated upstream checkout from the official marketplace branch..."
  git -C "$DEST" fetch origin marketplace
  git -C "$DEST" checkout marketplace
  git -C "$DEST" reset --hard origin/marketplace
else
  echo "Cloning official AltStore source..."
  git clone --branch marketplace --recurse-submodules https://github.com/altstoreio/AltStore.git "$DEST"
fi

git -C "$DEST" submodule update --init --recursive

echo "Applying DTech display branding..."
"$ROOT/scripts/brand-upstream.command"
bash "$ROOT/scripts/integrate-dtech-ui.command"
bash "$ROOT/scripts/verify-install-engine.command"

echo
echo "Upstream workspace:"
echo "$DEST/AltStore.xcworkspace"
echo "Opening Xcode workspace..."
open "$DEST/AltStore.xcworkspace"
