# DTech Sideload — real IPA installation path

This branch uses the classic upstream AltStore `main` branch and AltServer installation engine (not the Marketplace branch). This avoids the Marketplace entitlement that is unavailable to a free Personal Team. The DTech catalog UI is injected into the upstream iOS target as a native tab. Its Install button posts the exact import notification consumed by upstream `MyAppsViewController`, passing the direct HTTPS IPA URL. The native My Apps workflow then signs the IPA with the user's Apple development account and sends it to AltServer. External `altstore://install?url=...` links remain supported by the upstream app as well. AltServer performs installation through Apple's supported device synchronization services.

## Required components

1. **DTech Sideload iOS (upstream AltStore target)** — the actual iOS installer/signing UI and engine.
2. **DTech Sideload Mac (upstream AltServer target)** — the companion that must be running on the Mac.
3. **DTech Store tab** — the preparation script embeds this SwiftUI view into the upstream AltStore target on iOS 17 and later. Its Install button hands the IPA URL directly to the existing native My Apps importer.

The standalone app entry points in `iOS/DTechiOSApp.swift` and `macOS/DTechMacApp.swift` are not used by the upstream workspace. The setup script embeds the catalog view into the real iOS target; the real signing/install engine remains upstream AltStore + AltServer.

## Build and first install

1. On the Mac, run `scripts/prepare-upstream.command` from this folder.
2. Open the generated `Vendor/AltStore-Upstream/AltStore.xcworkspace`.
3. Select your Apple Development Team for the AltStore and AltServer targets and any required companion targets.
4. Connect the iPhone by USB, trust the Mac, and run the upstream **AltStore** scheme to install the iOS app. The branding script sets its displayed name to **DTech Sideload** but deliberately keeps the upstream `altstore` URL scheme and internal identifiers.
5. Run the upstream **AltServer** scheme on the Mac. Keep it running and allow local-network access.
6. On iPhone, open the DTech Store tab and tap Install, or use the native My Apps/import workflow for an IPA file.
7. For catalog installations, the IPA URL must be a direct HTTPS download URL. The source must use AltStore-compatible metadata; the IPA must be a valid iOS app package.

## Network and refresh

For Wi-Fi installs and refreshes, pair/sync the iPhone with the Mac in Finder and enable Wi-Fi syncing. Both devices must be on the same local network, and AltServer must be running. iOS background refresh is opportunistic; it is not guaranteed to run at an exact time.

## Important limits

- A valid Apple signing identity/provisioning profile is required. A free Apple ID can be used with Xcode Personal Team signing, subject to Apple's free-signing limits.
- Free developer signing has Apple-imposed validity and app-count limits.
- A normal iOS app cannot silently install arbitrary IPA files without the supported signing and companion workflow.
- This source-level bridge does not prove a signed build or a successful physical-device install. Those still need to be tested on the user's Mac and iPhone.
