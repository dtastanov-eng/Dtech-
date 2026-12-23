# DTech Sideload

DTech Sideload is a macOS + iOS sideloading project using the official AltStore/AltServer implementation as the upstream installation engine, with DTech-owned catalog and UI work.

## Current repository status

This branch now includes:
- DTech SwiftUI starter screens for macOS and iOS.
- An iOS AltStore-compatible source catalog reader (HTTPS JSON source, app list, version and IPA download links).
- A macOS setup script that downloads the official AltStore source and its submodules into `Vendor/AltStore-Upstream`.
- Shared DTech visual tokens.

**It is not yet a complete DTech-branded IPA installer.** The source catalog can browse and open IPA download links, but it does not install IPA files. Device pairing, signing, installation, wireless refresh, and branded Xcode target integration still need implementation and physical-device testing.

## Connect the real upstream installation engine

On your Mac:
1. Download this repository branch as a ZIP and extract it, or clone it with Git.
2. Open `DTechSideload/scripts/prepare-upstream.command` in Finder. If macOS blocks it, right-click → Open.
3. The script clones the official `altstoreio/AltStore` `marketplace` branch, initializes all Git submodules (including AltSign), and opens `AltStore.xcworkspace` in Xcode.
4. In Xcode, inspect the upstream schemes and signing settings before building. Use your own Apple Developer team and bundle identifiers.

The script does not copy or silently rebrand upstream binaries. The upstream project and dependencies retain their original licenses and notices.

## Upstream architecture

AltStore's documented design uses:
- AltStore (iOS) for app browsing, signing workflow and app management.
- AltServer (macOS) for device installation and refresh transport.
- AltKit for shared communication.
- AltSign for signing-related Apple account operations.

AltSign alone is not an installer. JIT support is optional and is not required for ordinary IPA installation.

## Apple platform constraints

An ordinary iOS app cannot silently install arbitrary IPA files. Installation must go through supported Apple mechanisms and valid signing credentials. Free signing has restrictions and provisioning expires. DTech cannot remove Apple's limits or promise unlimited free sideloading.

## Requirements

- Mac with Xcode installed and opened at least once.
- Git (included with Xcode Command Line Tools).
- Internet connection to fetch upstream code and submodules.
- iPhone and a data-capable cable for initial device setup.
- Apple signing credentials appropriate to the selected workflow.

## License

The upstream AltStore repository is AGPL-3.0 and contains dependencies with their own licenses. Review and preserve all notices before distributing a modified build. DTech-specific starter files in this repository do not replace upstream license obligations.

## Roadmap

1. Confirm upstream workspace builds on the target Mac.
2. Create DTech-branded iOS and macOS targets based on the upstream targets.
3. Integrate the DTech catalog into the real AltStore app-management flow.
4. Verify USB pairing and IPA installation on a physical iPhone.
5. Verify Wi-Fi refresh and update behavior.
