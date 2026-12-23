#!/bin/bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
UPSTREAM="$ROOT/Vendor/AltStore-Upstream"
IOS_PLIST="$UPSTREAM/AltStore/Info.plist"
MAC_PLIST="$UPSTREAM/AltServer/Info.plist"

if [ ! -f "$IOS_PLIST" ] || [ ! -f "$MAC_PLIST" ]; then
  echo "ERROR: AltStore checkout not found. Run scripts/prepare-upstream.command first."
  exit 1
fi

set_display_name() {
  local plist="$1"
  local value="$2"
  if /usr/libexec/PlistBuddy -c "Print :CFBundleDisplayName" "$plist" >/dev/null 2>&1; then
    /usr/libexec/PlistBuddy -c "Set :CFBundleDisplayName $value" "$plist"
  else
    /usr/libexec/PlistBuddy -c "Add :CFBundleDisplayName string $value" "$plist"
  fi
}

set_display_name "$IOS_PLIST" "DTech Sideload"
set_display_name "$MAC_PLIST" "DTech Sideload"

echo "Brand applied:"
echo "  iPhone app: DTech Sideload"
echo "  Mac app:    DTech Sideload"
echo
echo "Core bundle IDs, URL schemes, app groups, entitlements and Bonjour identifiers were left unchanged."
echo "This keeps AltStore/AltServer pairing and signing code intact."
