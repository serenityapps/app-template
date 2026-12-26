import 'package:app_template/app.dart';
import 'package:app_template/l10n/app_localizations.dart';
import 'package:app_template/ui/home/view_models/home_view_model.dart';
import 'package:app_template/ui/home/widgets/home_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:serenity_core/serenity_core.dart';
import 'package:serenity_test/serenity_test.dart';

import '../../../testing/fakes/fake_dependencies.dart';
import '../../../testing/fakes/fake_tally_repository.dart';

Future<void> _pumpHome(
  WidgetTester tester,
  HomeViewModel viewModel, {
  GoldenVariant variant = GoldenVariant.light,
  Locale locale = const Locale('en'),
  VoidCallback? onOpenSettings,
  Widget supportSlot = const SizedBox.shrink(),
}) async {
  await pumpSerenity(
    tester,
    HomeScreen(
      viewModel: viewModel,
      onOpenSettings: onOpenSettings ?? () {},
      supportSlot: supportSlot,
    ),
    variant: variant,
    locale: locale,
    localizationsDelegates: const [
      AppLocalizations.delegate,
      CoreLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
    ],
    screen: true,
  );
  await tester.pumpAndSettle();
}

HomeViewModel _viewModel(WidgetTester tester, [FakeTallyRepository? tally]) {
  final viewModel = HomeViewModel(
    tally: tally ?? FakeTallyRepository(),
    clock: FakeClock(),
  );
  addTearDown(viewModel.dispose);
  return viewModel;
}

void main() {
  testWidgets('counts, resets and passes the accessibility suite', (
    tester,
  ) async {
    final viewModel = _viewModel(tester);
    await _pumpHome(tester, viewModel);
    expect(find.text('Nothing counted yet'), findsOneWidget);
    await tester.tap(find.text('Add one'));
    await tester.pumpAndSettle();
    expect(find.text('1 tap'), findsOneWidget);
    await tester.tap(find.text('Add one'));
    await tester.pumpAndSettle();
    expect(find.text('2 taps'), findsOneWidget);
    await expectAccessible(tester);
    await tester.tap(find.text('Reset'));
    await tester.pumpAndSettle();
    expect(find.text('Nothing counted yet'), findsOneWidget);
  });

  testWidgets('a failed save says so', (tester) async {
    final viewModel = _viewModel(
      tester,
      FakeTallyRepository()..error = Exception('disk full'),
    );
    await _pumpHome(tester, viewModel);
    await tester.tap(find.text('Add one'));
    await tester.pumpAndSettle();
    expect(find.text('Couldn’t save the count.'), findsOneWidget);
    expect(find.text('Try again.'), findsOneWidget);
  });

  testWidgets('the labelled gear asks to open Settings', (tester) async {
    var opened = 0;
    await _pumpHome(tester, _viewModel(tester), onOpenSettings: () => opened++);
    await tester.tap(find.bySemanticsLabel('Settings'));
    expect(opened, 1);
  });

  for (final (locale, title, add, settings) in [
    ('pt', 'Exemplo', 'Adicionar um', 'Configurações'),
    ('es', 'Ejemplo', 'Agregar uno', 'Configuración'),
  ]) {
    testWidgets('speaks $locale', (tester) async {
      await _pumpHome(
        tester,
        _viewModel(tester, FakeTallyRepository(3)),
        locale: Locale(locale),
      );
      expect(find.text(title), findsOneWidget);
      expect(find.text(add), findsOneWidget);
      expect(find.bySemanticsLabel(settings), findsOneWidget);
    });
  }

  testWidgets('the app opens on the home screen; the gear opens Settings and '
      'Back returns', (tester) async {
    await tester.pumpWidget(
      ExampleApp(
        locale: const Locale('en'),
        dependencies: fakeDependencies(tally: FakeTallyRepository(5)),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Example'), findsOneWidget);
    expect(find.text('5 taps'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Appearance'), findsOneWidget);
    expect(find.text('Support and rate'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Appearance'), findsNothing);
    expect(find.text('5 taps'), findsOneWidget);
  });

  testWidgets('the supporter card shows below the counter once the screen '
      'has had no tap for 2 s, and No thanks retires it', (tester) async {
    final clock = FakeClock(start: DateTime(2026, 6, 15, 12));
    final dependencies = fakeDependencies(
      clock: clock,
      prefs: await eligiblePrefs(clock),
    );
    await tester.pumpWidget(
      ExampleApp(locale: const Locale('en'), dependencies: dependencies),
    );
    await tester.pumpAndSettle();
    expect(find.text('Support this app'), findsNothing);
    clock.elapse(const Duration(seconds: 1));
    await tester.tap(find.text('Add one'));
    await tester.pumpAndSettle();
    clock.elapse(const Duration(milliseconds: 1500));
    await tester.pump();
    expect(find.text('Support this app'), findsNothing);
    clock.elapse(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    expect(find.text('Support this app'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Support this app')).dy,
      greaterThan(tester.getBottomLeft(find.text('Reset')).dy),
    );
    await tester.tap(find.text('No thanks'));
    await tester.pumpAndSettle();
    expect(find.text('Support this app'), findsNothing);
    expect(dependencies.supportPolicy.choice, SupportChoice.declined);
    expect(dependencies.supportPolicy.shown, isTrue);
  });

  testWidgets('no card while the app is not yet eligible', (tester) async {
    final clock = FakeClock();
    await tester.pumpWidget(
      ExampleApp(
        locale: const Locale('en'),
        dependencies: fakeDependencies(clock: clock),
      ),
    );
    await tester.pumpAndSettle();
    clock.elapse(const Duration(seconds: 10));
    await tester.pumpAndSettle();
    expect(find.text('Support this app'), findsNothing);
  });

  final variants = goldenVariants(rtl: true);
  setUpAll(loadSerenityFonts);
  testWidgets(
    'home screen golden',
    (tester) async {
      final variant = variants.currentValue!;
      await _pumpHome(
        tester,
        _viewModel(tester, FakeTallyRepository(3)),
        variant: variant,
      );
      await expectGolden('home', variant);
    },
    variant: variants,
    tags: 'golden',
  );

  testWidgets(
    'home screen golden with the supporter card',
    (tester) async {
      final variant = variants.currentValue!;
      final clock = FakeClock(start: DateTime(2026, 6, 15, 12));
      final d = fakeDependencies(
        clock: clock,
        prefs: await eligiblePrefs(clock),
      );
      final idle = ValueNotifier(true);
      addTearDown(idle.dispose);
      await _pumpHome(
        tester,
        _viewModel(tester, FakeTallyRepository(3)),
        variant: variant,
        supportSlot: SupportPromptSlot(
          policy: d.supportPolicy,
          supporter: d.supporter,
          isIdle: idle,
          about: d.about('Example'),
          launcher: d.launcher,
        ),
      );
      expect(find.text('Support this app'), findsOneWidget);
      await expectGolden('home_support_card', variant);
    },
    variant: variants,
    tags: 'golden',
  );
}
