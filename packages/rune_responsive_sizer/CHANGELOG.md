# Changelog

All notable changes to `rune_responsive_sizer` are documented here. Format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/); versioning follows
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.0] - Unreleased

### Changed (breaking)

- **Requires Flutter 3.47 and Dart 3.13.** Builds on `package:material_ui`
  and `package:cupertino_ui`, which replace `package:flutter/material.dart`
  and `package:flutter/cupertino.dart` from Flutter 3.47 on. The new
  libraries are separate copies with their own `Theme` and localizations,
  so the host app has to use them too. Apps on the old libraries stay on
  rune 1.x. See `MIGRATION.md` in the rune repository.
- Requires `rune: ^2.0.0`.

## [0.0.1] - 2026-04-18

### Added
- Initial release. `ResponsiveSizerBridge` implements `RuneBridge` and
  registers four property extensions on `RuneConfig.extensions`:
  - `.w`: percentage of screen width (via `MediaQuery.sizeOf`)
  - `.h`: percentage of screen height
  - `.sp`: text-scaled pixels (via `MediaQuery.textScalerOf`)
  - `.dm`: percentage of `min(width, height)`
- Handlers throw `ArgumentError` on non-numeric targets and `StateError`
  when `ctx.flutterContext` is null.
- Seven tests cover registration, per-property math under fixed screen
  sizes, `textScaler` propagation, and both error paths.
- Analyzer-clean under `very_good_analysis ^5.1.0`.
