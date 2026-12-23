#!/bin/bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
UPSTREAM="$ROOT/Vendor/AltStore-Upstream"
IOS_DELEGATE="$UPSTREAM/AltStore/AppDelegate.swift"
IOS_MY_APPS="$UPSTREAM/AltStore/My Apps/MyAppsViewController.swift"
IOS_TABS="$UPSTREAM/AltStore/TabBarController.swift"
IOS_PLIST="$UPSTREAM/AltStore/Info.plist"
MAC_APP="$UPSTREAM/AltServer"

fail() {
  echo "ERROR: $1"
  exit 1
}

[ -f "$IOS_DELEGATE" ] || fail "AltStore AppDelegate.swift is missing."
[ -f "$IOS_MY_APPS" ] || fail "AltStore MyAppsViewController.swift is missing."
[ -f "$IOS_TABS" ] || fail "AltStore TabBarController.swift is missing."
[ -f "$IOS_PLIST" ] || fail "AltStore Info.plist is missing."
[ -d "$MAC_APP" ] || fail "AltServer macOS source directory is missing."

grep -q 'case "install"' "$IOS_DELEGATE" || fail "AltStore install URL handler was not found."
grep -q 'importAppDeepLinkNotification' "$IOS_DELEGATE" || fail "IPA import notification was not found."
grep -q 'sideloadApp(at:' "$IOS_MY_APPS" || fail "Native IPA sideload handler was not found."
grep -q 'BEGIN DTECH SIDeload UI' "$IOS_TABS" || fail "DTech Store tab was not integrated into the iOS app target."
grep -q 'SourceStoreView()' "$IOS_TABS" || fail "DTech Store tab root view was not found."
grep -q 'AppDelegate.importAppDeepLinkNotification' "$IOS_TABS" || fail "DTech Store Install action is not connected to the native IPA importer."
grep -q '<string>altstore</string>' "$IOS_PLIST" || fail "altstore URL scheme is missing."
grep -q '_altserver._tcp' "$IOS_PLIST" || fail "AltServer Bonjour discovery declaration is missing."

echo "PASS: DTech Store tab is embedded in the native AltStore iOS target."
echo "PASS: DTech Store Install action posts the native IPA import notification."
echo "PASS: DTech install bridge reaches the upstream AltStore importer."
echo "PASS: upstream AltStore contains the IPA sideload workflow."
echo "PASS: AltServer source and Bonjour discovery configuration are present."
echo
echo "This is a source-level integration check only. It does not prove a signed build or device installation."
