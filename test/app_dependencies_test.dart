import 'package:app_template/app_dependencies.dart';
import 'package:app_template/data/repositories/tally_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:serenity_core/serenity_core.dart';
import 'package:serenity_test/serenity_test.dart';
import 'package:serenity_ui/serenity_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('builds the real repositories and services over the prefs', () {
    final clock = FakeClock();
    final dependencies = AppDependencies.create(
      prefs: memoryPrefs(appKey: appKey),
      clock: clock,
      store: FakeSupporterStore(),
    );
    expect(dependencies.tally, isA<PrefsTallyRepository>());
    expect(dependencies.clock, same(clock));
    expect(dependencies.haptics.available, hasHaptics);
    expect(dependencies.supportPolicy.cardEnabled, supporterCard);
    expect(dependencies.launcher, isA<SafeLauncher>());
    expect(dependencies.clipboard, isA<SystemClipboardService>());
    expect(dependencies.appearance.value, SerenityAppearance.system);
    expect(appKey, 'example');
    expect(appId, 'org.serenityapps.example');
  });

  test('about and shell services name the app', () {
    final dependencies = AppDependencies.create(
      prefs: memoryPrefs(appKey: appKey),
      clock: FakeClock(),
      store: FakeSupporterStore(),
    );
    final about = dependencies.about('Example');
    expect(about.appName, 'Example');
    expect(about.appId, appId);
    expect(about.sourceUrl, sourceUrl);
    final shell = dependencies.shell('Example');
    expect(shell.about.appName, 'Example');
    expect(shell.support, same(dependencies.supporter));
    expect(shell.appearance, same(dependencies.appearance));
    expect(shell.haptics, same(dependencies.haptics));
  });
}
