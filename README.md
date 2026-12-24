# serenityapps app template

Every [serenityapps](https://github.com/serenityapps) app starts from this repo.

> Utility apps that just work. Free, open source (Apache 2.0), no ads,
> no tracking and no account.

## What you get
- Flutter app for Android and iOS on `serenity_ui` (design system) and `serenity_core` (support notice, usage tracking, store links). No Material.
- The one-time support notice wired in: shows once after 10 minutes of use.
- No permissions in the Android manifest.
- CI on every PR: format, analyze, tests, Android debug build, iOS build without signing.
- Agent rules (`CLAUDE.md` / `AGENTS.md`), plans and status docs.

## Start a new app
1. Create the repo from this template.
2. Rename: `name` in `pubspec.yaml`, the Android `applicationId` and `namespace`, the iOS bundle id (`org.serenityapps.<app>`), and `TemplateApp` / the title in `lib/main.dart`.
3. Fill in `docs/PRODUCT.md` and work through `docs/plans/`.

## License
Apache License 2.0. See [LICENSE](LICENSE).
