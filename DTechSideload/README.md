# DTech Sideload — V1.00.0 foundation

DTech Sideload is a branded derivative/fork workflow built around the upstream AltStore + AltServer codebase. This branch is a development foundation, not a finished sideloading product.

## Current branch contents

- DTech SwiftUI screen source files for iOS and macOS.
- An empty DTech catalog JSON file.
- A script to clone the official AltStore `main` branch and its submodules.
- A branding script that changes the displayed names while preserving upstream identifiers.
- An unsigned build-verification script.
- A GitHub Actions workflow that will attempt unsigned iOS and macOS builds on a macOS runner.
- The existing website on `main` is not modified by this branch.

## Important architecture decision

The real installation engine is the upstream AltStore iOS target plus AltServer on macOS. The upstream iOS app already contains the Apple account/signing workflow, local-network server discovery, app management, and background refresh implementation. AltServer performs the device installation. The current DTech SwiftUI views are separate files and are **not connected to the upstream Xcode targets**. The preparation script injects the DTech Store into the upstream iOS tab bar. Its Install button posts the native import notification consumed by the upstream My Apps importer. The standalone SwiftUI app itself does not contain the signing engine. Do not treat the standalone views as a replacement for the upstream AltStore target.

The upstream app is UIKit/storyboard based with some SwiftUI hosting. The integration script adds the DTech Store view to that existing target and connects its Install action to the native IPA importer.

## Do not casually change bundle identifiers

The upstream app uses bundle identifiers, app groups, URL schemes, entitlements, Bonjour service names, and server/device identifiers as part of its pairing and signing behavior. This branch currently changes only `CFBundleDisplayName` to `DTech Sideload`. The setup uses the classic AltStore `main` branch rather than the Marketplace branch, avoiding the Marketplace-only entitlement that caused the free Personal Team signing error. It intentionally preserves upstream identifiers. A complete identifier migration requires auditing and changing every dependent target, entitlement, shared group, URL scheme, and server-side expectation together; a global text replacement is unsafe.

## Prepare and build on Mac

1. Download this repository branch or clone it.
2. Run `DTechSideload/scripts/prepare-upstream.command`.
3. In Xcode, choose your Apple Development team for the upstream AltStore and required companion targets.
4. For direct Xcode launch, follow the upstream README's instructions for `ALTDeviceID` and `ALTServerID`.
5. Run `DTechSideload/scripts/verify-build.command`.
6. Run `DTechSideload/scripts/verify-install-engine.command` (also run automatically by the preparation script).

The build script verifies that the expected upstream schemes exist, then attempts unsigned Debug builds. Unsigned builds do not create an installable signed IPA/DMG and do not prove physical-device installation.

## DTech catalog status

Catalog file:
`DTechSideload/Source/dtech-source.json`

Hosted raw URL:
`https://raw.githubusercontent.com/dtastanov-eng/Dtech-/dtech-sideload-foundation/DTechSideload/Source/dtech-source.json`

The catalog currently has no app entries. The custom DTech SwiftUI catalog model uses a `versions` array with `downloadURL`; that model has **not** been proven compatible with AltStore's native source decoder. Do not publish it as an AltStore-compatible source or assume that a "Download IPA" link installs an app. Before connecting it to the real marketplace, map and test its schema against the exact upstream `StoreApp` / source decoder in this pinned upstream revision.

## Apple platform constraints

A normal iOS app cannot silently install arbitrary IPA files by itself. The supported workflow requires Apple signing/provisioning and a supported companion installation path. Free Apple developer signing has platform-imposed app-count and validity limits; DTech cannot remove them. Background refresh is opportunistic and iOS does not guarantee that it will run at an exact time.

## Licensing

AltStore is licensed under AGPL-3.0 and dependencies retain their own licenses. Preserve upstream notices and comply with the applicable source-disclosure and license requirements when distributing modified builds.

## Verification status

The DTech Store tab and its Install action are wired into the upstream iOS target by the preparation script. No signed DTech IPA, signed Mac installer, or successful physical-device installation has been produced or verified in this branch yet. GitHub Actions can validate source/build compatibility only; a real installation still requires a Mac, Xcode signing team, Apple account, and a physical iPhone.
