import 'package:app_template/data/repositories/tally_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:serenity_core/serenity_core.dart';

/// Key prefix of this app's preferences: the last segment of the
/// `serenity.yaml` id. `serenity_tool new-app` renames it.
const appKey = 'example';

/// `serenity.yaml` `id`: the Android package name and the supporter
/// product's prefix (`<appId>.supporter`, PLATFORM §7.5).
const appId = 'org.serenityapps.example';

/// `serenity.yaml` `haptics`: whether Settings shows the Haptics row.
const hasHaptics = false;

/// `serenity.yaml` `supporter.card`: false shows no unrequested card, only
/// the Settings rows (§7.5 e).
const supporterCard = true;

/// The app's source repository, shown in Help and about.
final Uri sourceUrl = Uri.parse('https://github.com/serenityapps/app-template');

/// Everything the app's screens need, built once in `main.dart` and reached
/// through [AppScope] (ENGINEERING §4).
@immutable
final class AppDependencies {
  const AppDependencies({
    required this.tally,
    required this.clock,
    required this.appearance,
    required this.haptics,
    required this.launcher,
    required this.clipboard,
    required this.supporter,
    required this.supportPolicy,
    required this.usage,
  });

  /// The real dependencies over the app's [prefs]. [store] defaults to core's
  /// [NoStoreSupporterStore]: the app sells nothing, so no supporter card and
  /// a calm Support and rate screen (PLATFORM §7.5). An app that sells the
  /// supporter purchase opts in with `serenity_billing` and passes its
  /// `InAppPurchaseSupporterStore(appId: appId)` from `main.dart` (README,
  /// "Selling the supporter purchase"); tests pass a fake.
  factory AppDependencies.create({
    required Prefs prefs,
    required Clock clock,
    SupporterStore store = const NoStoreSupporterStore(),
    SafeLauncher? launcher,
    ClipboardService? clipboard,
    bool cardEnabled = supporterCard,
  }) {
    final policy = SupportPromptPolicy(
      prefs: prefs,
      clock: clock,
      cardEnabled: cardEnabled,
    );
    return AppDependencies(
      tally: PrefsTallyRepository(prefs),
      clock: clock,
      appearance: AppearanceSettings(prefs),
      haptics: SystemHaptics(available: hasHaptics, prefs: prefs),
      launcher: launcher ?? SafeLauncher(),
      clipboard: clipboard ?? SystemClipboardService(),
      supporter: SupporterController(store: store, prefs: prefs, clock: clock),
      supportPolicy: policy,
      usage: UsageTracker(policy, clock: clock),
    );
  }

  final TallyRepository tally;
  final Clock clock;

  /// Settings → Appearance; [SerenityShell] follows it.
  final AppearanceSettings appearance;
  final Haptics haptics;
  final SafeLauncher launcher;
  final ClipboardService clipboard;

  /// The supporter purchase: Settings → Support and rate and the card.
  final SupporterController supporter;

  /// When the unrequested supporter card may show.
  final SupportPromptPolicy supportPolicy;

  /// Counts sessions and foreground time for [supportPolicy]; `main.dart`
  /// starts it.
  final UsageTracker usage;

  /// What core's About, Diagnostics and rating rows say, with the app's
  /// localized [appName].
  AboutInfo about(String appName) =>
      AboutInfo(appName: appName, appId: appId, sourceUrl: sourceUrl);

  /// What core's Settings screens need.
  ShellServices shell(String appName) => ShellServices(
    about: about(appName),
    appearance: appearance,
    haptics: haptics,
    launcher: launcher,
    clipboard: clipboard,
    support: supporter,
  );
}
