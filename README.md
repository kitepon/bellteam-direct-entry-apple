# BellTeam Direct Entry (Apple)

Standalone AutoFill Credential Provider for iOS, iPadOS and macOS (Mac Catalyst). It is an external client of BellTeam's F26 direct-entry protocol and is **not** part of the public BellTeam app.

It connects to one private WSS ingress (`wss://<host>/api/auth-mediation/provider`, no query, no cookies), pins F26's Ed25519 public key, proves an enrolled device key, and speaks the end-to-end records of the BellTeam auth-mediation module. The operator chooses the offered nonsecret account label in the OS AutoFill sheet; one use is authorized only by a one-use grant held in BellTeam. A person can still take over with 自分で入力する (human handoff, no credential released).

## Layout
- `App/` containing app (instructions only) that embeds the extension
- `Extension/` Credential Provider extension: enrollment (device id, F26 pin, ingress URL), session, UI
- `Shared/DirectEntryProtocol.swift` wire protocol client
- `scripts/interop/` drives the Swift client against the real F26 server module of a BellTeam checkout

## Build
```sh
brew install xcodegen
xcodegen generate
xcodebuild build -project BellTeamDirectEntry.xcodeproj -scheme DirectEntry -destination 'generic/platform=iOS Simulator' CODE_SIGNING_ALLOWED=NO
```
For a signed build set your Team and `DIRECT_ENTRY_APP_BUNDLE_IDENTIFIER` in `project.yml`; the AutoFill Credential Provider entitlement must be enabled for both app ids in your developer account. Then enable the provider in the OS AutoFill settings.

## Interop check
```sh
BELLTEAM_ROOT=/path/to/BellTeam scripts/interop/run.sh
```
Needs `node` and `swiftc`. Expected: `ok select and release`, `ok wrong origin`, `ok domain only`, `ok wrong server pin`, `ok origins`.

## Safety
No secret is stored, logged or shown; the extension keeps only the device key and the enrollment record in its own keychain item. MIT licensed.
