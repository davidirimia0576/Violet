# Violet

Violet is an original iOS utility-app prototype for device information, diagnostics, and future research integrations.

## Current status

This repository currently contains the app interface and a GitHub Actions build workflow. It is **not a jailbreak** and does not contain an exploit, privilege-escalation method, bootstrap, loader, package manager, or tweak injector.

## Build

The project uses XcodeGen. On a Mac with Xcode installed:

```sh
brew install xcodegen
xcodegen generate
xcodebuild -project Violet.xcodeproj -scheme Violet -sdk iphoneos -configuration Release CODE_SIGNING_ALLOWED=NO
```

A GitHub Actions workflow is provided at `.github/workflows/ios-build.yml`. It builds an unsigned app and publishes an artifact. An unsigned IPA must be signed with a trusted signing method before it can be installed.

## Safety

- Treat unofficial jailbreak binaries and dylibs as untrusted until independently reviewed.
- Back up the device before testing.
- Do not commit Apple credentials, signing certificates, provisioning profiles, pairing files, device identifiers, or private binaries to this public repository.
- Keep experimental binaries out of the repository unless their provenance and safety have been assessed.

Violet is an independent project and is not affiliated with Dopamine or Apple.
