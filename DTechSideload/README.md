# DTech Sideload

DTech Sideload is a planned macOS + iOS companion for managing user-provided IPA packages.

## Current status

This branch contains the initial source foundation only. It is **not yet a working IPA installer** and has not been built or tested on a Mac/iPhone.

## Product direction

- macOS companion: device pairing, signing workflow, installation transport and diagnostics.
- iOS companion: app library, IPA/source browsing and update status.
- Shared design language and app metadata models.
- No paid APIs or subscriptions in the initial development phase.

## Important iOS constraints

iOS does not allow an ordinary third-party app to install arbitrary apps silently. Installation and signing must use Apple-supported mechanisms and valid signing credentials. Free Apple developer signing has limits and expires; DTech cannot remove those platform restrictions.

## Architecture decision

Do not implement signing from scratch. Evaluate and integrate the appropriate upstream components:
- AltSign for signing-related functionality, subject to its current API and license.
- AltServer-compatible macOS communication/installation workflow where permitted.
- Keep JIT support optional; it is not required for basic IPA installation.

Before copying or adapting upstream code, preserve its license and notices. This repository currently contains no copied AltStore/AltServer source.

## Build status / next milestones

1. Create and verify native Xcode projects for macOS and iOS.
2. Add device discovery and pairing diagnostics.
3. Integrate the signing and installation workflow.
4. Add IPA import, app metadata and update management.
5. Test on a physical iPhone and supported macOS versions.

## Requirements

- Mac with a current compatible Xcode.
- Physical iPhone and a data-capable cable for initial pairing.
- Apple signing credentials appropriate to the chosen installation workflow.

## Repository layout

- `Shared/`: common models and design tokens.
- `macOS/`: Mac companion app source.
- `iOS/`: iPhone app source.

The current source files are starting points, not a complete installable product.
