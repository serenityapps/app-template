# Changelog

All notable changes to this app are documented here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Added
- Core's shell on kit `b35daa8` (PLATFORM §6, §7.5): `SerenityShell` (Settings → Appearance, core's strings), the Settings gear on the home screen opening core's Settings, the supporter card slot below the counter (idle after 2 s with no tap), `SupporterController` (core's `NoStoreSupporterStore` by default since kit `3437da9`; a fake in tests and the integration test), `UsageTracker` started in `main.dart`.

### Changed
- `serenity_tool sync --kit 3437da9`: workflows `c229720` (Java 21; the `gradle-daemon-jvm.properties` workaround is removed), managed `analysis_options.yaml` with very_good_analysis, strict `l10n.yaml`, `locales_config.xml`, localized app name (`strings.xml`, `InfoPlist.strings`, `CFBundleLocalizations`).
- Billing free by default (kit ADR 0008): `AppDependencies.create(store:)` defaults to core's `NoStoreSupporterStore`; no `InAppPurchaseSupporterStore` in `main.dart`, no store library in the APK. README explains the `serenity_billing` opt-in. The Play org block drops "Purchases optional" (`serenity_tool store`).
- `serenity_tool sync --kit b35daa8`: managed `app.yml` on workflows `95c2446` (build-android size, permission, exported-component and forbidden-native checks; emulator integration tests).
- Imports in `lib/` are `package:` imports (very_good_analysis `always_use_package_imports`, ahead of the managed `analysis_options.yaml` that includes it).
- Rebuilt on kit `caaff50` per PLATFORM §6 (PLT-14a): ENGINEERING §3 layout, sample home screen with view model, command and repository, en/pt/es strings, extended `serenity.yaml`, managed files from `serenity_tool sync`, store skeleton and docs.

### Removed
- The old once-only support notice (its "I don't want to support" wording breaks ANTI-FEATURES 10). Core's supporter card and Settings shell come with the PLT-13 kit bump.
- `.github/dependabot.yml` (PLATFORM §3.3 rule 9).
