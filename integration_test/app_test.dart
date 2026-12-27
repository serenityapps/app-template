import 'package:app_template/app.dart';
import 'package:app_template/app_dependencies.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:serenity_core/serenity_core.dart';
import 'package:serenity_core/testing.dart';

/// Runs on a device or emulator (integration-test.yml): real storage, real
/// app. Each feature item adds the integration test for its own ACs here.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('the count survives a restart of the app', (tester) async {
    const clock = SystemClock();
    Future<AppDependencies> open() async {
      final stores = await KeyValueStoreOpener(now: clock.now).open();
      final prefs = Prefs(
        appKey: appKey,
        stores: (stores as Ok<KeyValueStores>).value,
      );
      // The real store needs a Play or App Store account; the fake has a
      // price, so the Settings rows and the card can be reached.
      return AppDependencies.create(
        prefs: prefs,
        clock: clock,
        store: FakeSupporterStore(),
      );
    }

    final first = await open();
    await first.tally.save(0);
    await tester.pumpWidget(
      ExampleApp(dependencies: first, locale: const Locale('en')),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add one'));
    await tester.pumpAndSettle();
    expect(find.text('1 tap'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(
      ExampleApp(dependencies: await open(), locale: const Locale('en')),
    );
    await tester.pumpAndSettle();
    expect(find.text('1 tap'), findsOneWidget);

    // The gear opens core's Settings; its Back button returns.
    await tester.tap(find.bySemanticsLabel('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Support and rate'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Back'));
    await tester.pumpAndSettle();
    expect(find.text('1 tap'), findsOneWidget);
  });
}
