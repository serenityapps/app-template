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

## Moving to a newer kit
`dart run serenity_tool sync --kit <sha of kit main>`, then `flutter pub get` and `dart run serenity_tool check`.

## License
Apache License 2.0. See [LICENSE](LICENSE).
