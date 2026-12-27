import 'package:app_template/app_dependencies.dart';
import 'package:app_template/data/repositories/tally_repository.dart';
import 'package:serenity_core/serenity_core.dart';
import 'package:serenity_test/serenity_test.dart';

/// [AppDependencies] for tests: memory prefs, a [FakeClock], a
/// [FakeSupporterStore] and fake link and clipboard ports; [tally] replaces
/// the prefs-backed counter.
AppDependencies fakeDependencies({
  TallyRepository? tally,
  FakeClock? clock,
  SupporterStore? store,
  Prefs? prefs,
}) {
  final d = AppDependencies.create(
    prefs: prefs ?? memoryPrefs(appKey: appKey),
    clock: clock ?? FakeClock(),
    store: store ?? FakeSupporterStore(),
    launcher: SafeLauncher(port: FakeUrlLauncherPort()),
    clipboard: FakeClipboardService(),
  );
  return AppDependencies(
    tally: tally ?? d.tally,
    clock: d.clock,
    appearance: d.appearance,
    haptics: d.haptics,
    launcher: d.launcher,
    clipboard: d.clipboard,
    supporter: d.supporter,
    supportPolicy: d.supportPolicy,
    usage: d.usage,
  );
}

/// Prefs on which [SupportPromptPolicy] is eligible today ([clock]'s day):
/// 10 minutes of use, three sessions on two days, installed yesterday.
Future<Prefs> eligiblePrefs(FakeClock clock) async {
  final prefs = memoryPrefs(appKey: appKey);
  final yesterday = clock.now().subtract(const Duration(days: 1)).toLocal();
  final day =
      '${yesterday.year.toString().padLeft(4, '0')}-'
      '${yesterday.month.toString().padLeft(2, '0')}-'
      '${yesterday.day.toString().padLeft(2, '0')}';
  await prefs.write(SupportPromptPolicy.usageKey, 10 * 60 * 1000);
  await prefs.write(SupportPromptPolicy.sessionsKey, 3);
  await prefs.write(SupportPromptPolicy.daysKey, 2);
  await prefs.write(SupportPromptPolicy.firstDayKey, day);
  return prefs;
}
