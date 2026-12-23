# DTech Sideload — V1.00.0

DTech Sideload is being built as a branded derivative of the real AltStore + AltServer sideloading engine, not as a fake IPA installer.

## What is in this branch
- DTech iOS/macOS SwiftUI interface source files.
- DTech Store source catalog JSON (currently empty; no third-party apps are bundled).
- Upstream setup script that downloads AltStore and its submodules.
- Branding script that changes the displayed names of the iPhone and Mac apps to **DTech Sideload**.
- Build verification script for unsigned iOS and macOS builds.
- The repository's existing website on `main` is untouched.

## Quick setup on Mac
1. Open this branch and download/clone the repository.
2. Run `DTechSideload/scripts/prepare-upstream.command`.
3. In Xcode, select your Apple Development team for the AltStore and required companion targets.
4. For running AltStore directly from Xcode, follow the upstream README's device setup instructions (including ALTDeviceID where applicable).
5. Run `DTechSideload/scripts/verify-build.command` to validate unsigned iOS and Mac builds. This is a build check, not an installation test.

## Actual installation engine
The operational engine is upstream AltStore + AltServer. AltStore handles app download/update and signing workflow; AltServer on macOS performs device installation and supports refresh over the local network. DTech's independent SwiftUI screens are not yet wired into those engine targets, so they are not presented as the working installer UI. The branding script deliberately preserves bundle IDs, app groups, URL schemes, entitlements, and Bonjour service identifiers to avoid breaking pairing and signing.

## DTech source catalog
Hosted JSON:
`https://raw.githubusercontent.com/dtastanov-eng/Dtech-/dtech-sideload-foundation/DTechSideload/Source/dtech-source.json`

The catalog is empty until apps with distribution permission and valid metadata/direct HTTPS IPA links are added. The source schema must be checked against the exact upstream version before publishing app listings.

## Apple platform limits
A normal iOS app cannot silently install arbitrary IPA files. Installation requires Apple's signing/provisioning and a supported installation path. Free developer signing has Apple-imposed limits and expiry. DTech cannot remove those restrictions.

## Licensing
AltStore is licensed under AGPL-3.0; dependencies retain their own licenses. Preserve required notices and comply with the applicable licenses when modifying or distributing builds.

## Important status
The scripts and display-name patch are prepared in this repository, but no signed DTech IPA/DMG or physical-device installation has been produced or verified from this chat. The custom SwiftUI screens are still separate source files, not integrated into the upstream Xcode targets.
