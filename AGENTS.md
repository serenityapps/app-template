# Working on this repo (humans and AI agents)

This is the serenityapps app template. Apps are created from it: free, open source (Apache 2.0), ad-free,
tracking-free, account-free utility apps.

## Non-negotiable rules
- No analytics, ads, crash reporting, or any SDK that collects data. No network calls.
- Request no permission the feature does not strictly need.
- UI uses only components from `serenity_ui` (serenityapps/kit, every `serenity_*` dependency at one kit SHA). No Material widgets in app code.
- Layout per ENGINEERING §3: `main.dart` is the composition root only; `app.dart`; `routing/routes.dart`; `ui/<feature>/view_models|widgets`; `domain/`; `data/repositories|services`; fakes in `testing/fakes/`.
- Files marked "managed" (the workflow, analysis options, l10n.yaml, .gitignore, the delimited Android and iOS blocks, `PrivacyInfo.xcprivacy`) are written by `serenity_tool sync`: change the kit templates, never the app.
- `dart run serenity_tool check` passes before a PR.
- Every user-facing string lives in `l10n/*.arb`. Never hard-code text.
- Every interactive widget has a semantic label; a11y guideline tests must pass.
- Every change ships with tests. Line coverage stays at 95% or more (CI gate); each feature item writes the integration test for its acceptance criteria.
- Strings in en, pt (Brazilian) and es (Latin American) in the same PR, each with an `@` description.
- `flutter analyze` with zero warnings and `dart format` clean before a PR.
- Conventional Commits. Small PRs. One plan item per PR.

## How work is organized
- `docs/PRODUCT.md`: what the app is and is not.
- `docs/plans/`: one file per phase with a checklist. Pick the next unchecked item.
- `docs/STATUS.md`: where the last session stopped and what is next. Update it at the end of every session.
- `docs/decisions/`: ADRs for any non-obvious choice.

## When you need the maintainer
Open an issue labeled `needs-vitor` and move on to an item that does not depend on it.
