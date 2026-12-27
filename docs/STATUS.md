# Status

Last update: 2026-12-27

## Done
- PLT-14a: template rebuilt on kit `caaff50` (layout, sample screen, en/pt/es, `serenity.yaml`, managed files, docs, store skeleton).
- Kit bump to `b35daa8` (PLT-13): `SerenityShell`, the Settings gear with core's rows, `SupportPromptSlot` below the sample counter (idle after 2 s with no tap), `SupporterController` on `InAppPurchaseSupporterStore` (fake in tests), `UsageTracker` started in `main.dart`.
- Kit bump to `3437da9`: billing is opt in (kit ADR 0008), so the template runs on core's default `NoStoreSupporterStore` (no store library, no permissions, no supporter card, a calm Support and rate); README "Selling the supporter purchase" shows how an app opts in with `serenity_billing`. Managed very_good_analysis options, strict `l10n.yaml`, per-app language and localized app name from sync (`InfoPlist.strings` added to the Runner target); workflows `c229720` build on Java 21, so the Gradle daemon JVM file is gone.

## Next
- PLT-14c `new-app` copies this template.
