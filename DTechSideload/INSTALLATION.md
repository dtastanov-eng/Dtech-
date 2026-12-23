# DTech Sideload — real IPA installation path

This branch uses the upstream AltStore/AltServer installation engine. The DTech catalog UI now sends an IPA download URL into that native engine using the URL format already handled by upstream AltStore:

`altstore://install?url=<percent-encoded-HTTPS-IPA-URL>`

The upstream iOS app handles the `install` URL, forwards the URL to its My Apps import workflow, signs the IPA with the user's Apple development account, and sends it to AltServer. AltServer performs installation through Apple's supported device synchronization services.

## Required components

1. **DTech Sideload iOS (upstream AltStore target)** — the actual iOS installer/signing UI and engine.
2. **DTech Sideload Mac (upstream AltServer target)** — the companion that must be running on the Mac.
3. **DTech catalog UI** — when built as a separate DTech UI target, its Install button hands the HTTPS IPA URL to the installed upstream app through the `altstore` URL scheme.

The independent SwiftUI demo app files in `iOS/` and `macOS/` are not currently members of the upstream Xcode project. The upstream AltStore target is the working installation engine; do not build the standalone SwiftUI demo as if it replaces that engine.

## Build and first install

1. On the Mac, run `scripts/prepare-upstream.command` from this folder.
2. Open the generated `Vendor/AltStore-Upstream/AltStore.xcworkspace`.
3. Select your Apple Development Team for the AltStore and AltServer targets and any required companion targets.
4. Connect the iPhone by USB, trust the Mac, and run the upstream **AltStore** scheme to install the iOS app. The branding script sets its displayed name to **DTech Sideload** but deliberately keeps the upstream `altstore` URL scheme and internal identifiers.
5. Run the upstream **AltServer** scheme on the Mac. Keep it running and allow local-network access.
6. On iPhone, import an IPA into DTech Sideload using the native My Apps/import workflow, or use a catalog Install button that opens the `altstore://install` URL.
7. For catalog installations, the IPA URL must be a direct HTTPS download URL. The source must use AltStore-compatible metadata; the IPA must be a valid iOS app package.

## Network and refresh

For Wi-Fi installs and refreshes, pair/sync the iPhone with the Mac in Finder and enable Wi-Fi syncing. Both devices must be on the same local network, and AltServer must be running. iOS background refresh is opportunistic; it is not guaranteed to run at an exact time.

## Important limits

- A valid Apple signing identity/provisioning profile is required.
- Free developer signing has Apple-imposed validity and app-count limits.
- A normal iOS app cannot silently install arbitrary IPA files without the supported signing and companion workflow.
- This source-level bridge does not prove a signed build or a successful physical-device install. Those still need to be tested on the user's Mac and iPhone.
