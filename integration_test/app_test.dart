import 'package:app_template/app.dart';
import 'package:app_template/app_dependencies.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:serenity_core/serenity_core.dart';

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
      return AppDependencies.create(prefs: prefs, clock: clock);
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
  });
}
