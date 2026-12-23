#!/bin/bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
UPSTREAM="$ROOT/Vendor/AltStore-Upstream"
WORKSPACE="$UPSTREAM/AltStore.xcworkspace"
DERIVED="$ROOT/build/DerivedData"

if [ ! -d "$WORKSPACE" ]; then
  echo "ERROR: Workspace missing. Run scripts/prepare-upstream.command first."
  exit 1
fi
if ! command -v xcodebuild >/dev/null 2>&1; then
  echo "ERROR: xcodebuild is unavailable. Install/open Xcode first."
  exit 1
fi

echo "Checking available schemes..."
SCHEMES_JSON="$(xcodebuild -list -json -workspace "$WORKSPACE")"
printf '%s\n' "$SCHEMES_JSON"
SCHEMES="$(printf '%s' "$SCHEMES_JSON" | python3 -c 'import json,sys; d=json.load(sys.stdin); print("\\n".join(d.get("workspace",{}).get("schemes",[])))')"

require_scheme() {
  local required="$1"
  if ! printf '%s\n' "$SCHEMES" | grep -Fxq "$required"; then
    echo "ERROR: Required scheme '$required' was not found in AltStore.xcworkspace."
    echo "Available schemes:"
    printf '%s\n' "$SCHEMES"
    exit 1
  fi
}

require_scheme "AltStore"
require_scheme "AltServer"

mkdir -p "$DERIVED"

echo
echo "Building iOS app (unsigned validation only)..."
xcodebuild -workspace "$WORKSPACE" -scheme AltStore -configuration Debug \
  -destination 'generic/platform=iOS' -derivedDataPath "$DERIVED/iOS" \
  CODE_SIGNING_ALLOWED=NO build

echo
echo "Building Mac companion (unsigned validation only)..."
xcodebuild -workspace "$WORKSPACE" -scheme AltServer -configuration Debug \
  -destination 'generic/platform=macOS' -derivedDataPath "$DERIVED/macOS" \
  CODE_SIGNING_ALLOWED=NO build

echo
echo "Both unsigned builds completed. This does NOT sign, package, or install apps on a physical iPhone."
