# Performance

Budgets (ENGINEERING, `serenity.yaml`):
- Release APK (arm64-v8a) at most `size_budget_kb.apk_arm64` KB; `build-android` reports the size.
- Cold start to first frame under 1 s on a mid-range phone (profile build, maintainer protocol).
- No dropped frames in the main flow with the performance overlay on (profile build).

| Date | Build | APK arm64 KB | Cold start | Notes |
| --- | --- | --- | --- | --- |
| 2026-12-27 | PR #4 CI, kit 3437da9 | 14,727 | not measured (protocol) | no store library; budget set to measured + 10 % (16,200) |
