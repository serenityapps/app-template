# serenityapps app template

Every [serenityapps](https://github.com/serenityapps) app starts from this repo.

> Utility apps that just work. Free, open source (Apache 2.0), no ads,
> no tracking and no account.

## What you get
- A Flutter app for Android and iOS on the kit ([serenityapps/kit](https://github.com/serenityapps/kit)): `serenity_ui` (design system, no Material) and `serenity_core` (storage, commands, links, logging), every `serenity_*` dependency at one kit SHA.
- The layout of ENGINEERING §3: composition root, typed routes, a sample screen with its view model and repository, fakes, a golden and an integration test.
- Strings in English, Portuguese (Brazil) and Spanish (Latin America) from `l10n/*.arb`.
- `serenity.yaml`, the app's contract with the platform, with every switch listed.
- Managed files written by `serenity_tool sync` (CI workflow, analysis options, l10n config, Android SDK block, manifest blocks, Info.plist block, privacy manifest).
- No permissions, no network, no dependabot (kit bumps move every version at once).
- Docs: product spec, status, plans, ADRs, performance, accessibility, store answers, device protocol, release checklist; a store listing skeleton.

## Start a new app
`serenity_tool new-app` (PLT-14c) copies this template into the new repo and renames ids. Until then:
1. Rename `name` in `pubspec.yaml`, `id` in `serenity.yaml`, `appKey` in `lib/app_dependencies.dart`, the Android `applicationId` and `namespace`, the iOS bundle id (`org.serenityapps.<app>`), `ExampleApp` and `appTitle` in the ARB files.
2. Run `dart run serenity_tool sync` and `dart run serenity_tool check`.
3. Fill in `docs/PRODUCT.md` and work through `docs/plans/`.

## Selling the supporter purchase
The template sells nothing: `AppDependencies.create` uses core's `NoStoreSupporterStore`, so the app has no store
library, no `BILLING`/`INTERNET` permission, no supporter card, and Settings → Support and rate shows one calm line
(PLATFORM §7.5, kit ADR 0008). An app that sells the optional one-time purchase opts in, in its own PR:
1. Add `serenity_billing` to `dependencies` (kit git dependency, same `ref` as the other `serenity_*` packages).
2. In `lib/main.dart`, pass `store: InAppPurchaseSupporterStore(appId: appId)` (`package:serenity_billing/serenity_billing.dart`; product `<appId>.supporter`). Tests keep `FakeSupporterStore`.
3. Run `dart run serenity_tool sync` (adds `BILLING`, `INTERNET` and `ACCESS_NETWORK_STATE` to the managed manifest block) and `dart run serenity_tool store` (the Play listing's org block then says the purchase goes through Google Play), and update `docs/store-answers.md` (Data safety) and the size budget.

## Moving to a newer kit
`dart run serenity_tool sync --kit <sha of kit main>`, then `flutter pub get` and `dart run serenity_tool check`.

## License
Apache License 2.0. See [LICENSE](LICENSE).
