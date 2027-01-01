# v0.19.1 compatibility audit — in progress

- Baseline: `v0.19.1`, `01d992663d7dab0f1df6f64e273762d9d843ae27`.
- Branch: `compat/v0.19.1-macos15-isolated`.
- Existing installation and public Release/Homebrew remain unchanged during validation.

## Preservation

The application retains `org.sequoiacast.test`, its fixed project signing identity,
URL scheme, executable name and data roots. Settings runs the same executable with
`--role=settings`; it does not create a second application identity. The clipboard
and AI chat SQL schema strings are unchanged from v0.12.11. This is a source audit,
not proof of every runtime upgrade path. No private user database is used as a fixture.

## Compatibility changes

- Preserve upstream localized-resource caching and binary strings output/auditing.
- Preserve macOS 15 material fallbacks, adding the redesigned onboarding buttons.
- Retain Foundation Models and Translation availability gates and network/notification/spawn backports.
- Disable iCloud sync as requested: no entitlement, no enabled coordinator, no sidebar,
  search or settings deep-link entry. Local storage remains available. No cloud data is deleted.
- Keep automatic upstream updates disabled for both compatibility identities.
- Preserve upstream Quick Look and other non-widget v0.19.1 functionality, subject to validation.

## Build and tests

The new upstream tests use a hosted Swift Testing target, replacing standalone harnesses.
CI is adapted to `xcodebuild test`; old ten-harness results do not validate this version.
The optional validation archive currently contains only a notice, not runnable tests.
Local lint, settings-search and localization checks pass. Compatibility policy tests
cover disabled iCloud entry points and disabled upstream update channels.

The first run stopped before compilation because local XcodeGen 2.46.0 differed from
hosted XcodeGen output. Local XcodeGen was upgraded to 2.49.0 and the project regenerated.
The runner reports Xcode 26.6 / SDK 26.5 / Swift 6.3.3. Application compilation,
cloud tests, nested binary audit and macOS 15 GUI/performance validation remain pending.
