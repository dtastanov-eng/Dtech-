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

echo "Checking available schemes..."
xcodebuild -list -workspace "$WORKSPACE"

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
echo "Both unsigned builds completed. This does NOT install apps on a physical iPhone."
