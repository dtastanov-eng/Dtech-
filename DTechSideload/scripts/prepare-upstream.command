#!/bin/bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
VENDOR="$ROOT/Vendor"
DEST="$VENDOR/AltStore-Upstream"

echo "DTech Sideload — upstream setup"
echo "This downloads the official AltStore source and its required submodules."
echo "It does not bypass Apple's signing rules or automatically sign/install apps."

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
  echo "Updating existing upstream checkout..."
  git -C "$DEST" fetch --all --tags
  git -C "$DEST" checkout marketplace
  git -C "$DEST" pull --ff-only origin marketplace
else
  echo "Cloning official AltStore source..."
  git clone --branch marketplace --recurse-submodules https://github.com/altstoreio/AltStore.git "$DEST"
fi

git -C "$DEST" submodule update --init --recursive

echo
echo "Upstream source is ready at:"
echo "$DEST"
echo
echo "Opening the upstream Xcode workspace..."
open "$DEST/AltStore.xcworkspace"
