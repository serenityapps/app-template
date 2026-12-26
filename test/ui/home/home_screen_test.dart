import 'package:app_template/app.dart';
import 'package:app_template/app_dependencies.dart';
import 'package:app_template/l10n/app_localizations.dart';
import 'package:app_template/ui/home/view_models/home_view_model.dart';
import 'package:app_template/ui/home/widgets/home_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:serenity_test/serenity_test.dart';

import '../../../testing/fakes/fake_tally_repository.dart';

Future<void> _pumpHome(
  WidgetTester tester,
  HomeViewModel viewModel, {
  GoldenVariant variant = GoldenVariant.light,
  Locale locale = const Locale('en'),
}) async {
  await pumpSerenity(
    tester,
    HomeScreen(viewModel: viewModel),
    variant: variant,
    locale: locale,
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
    ],
    screen: true,
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('counts, resets and passes the accessibility suite', (
    tester,
  ) async {
    final viewModel = HomeViewModel(tally: FakeTallyRepository());
    addTearDown(viewModel.dispose);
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
    final tally = FakeTallyRepository()..error = Exception('disk full');
    final viewModel = HomeViewModel(tally: tally);
    addTearDown(viewModel.dispose);
    await _pumpHome(tester, viewModel);
    await tester.tap(find.text('Add one'));
    await tester.pumpAndSettle();
    expect(find.text('Couldn’t save the count.'), findsOneWidget);
    expect(find.text('Try again.'), findsOneWidget);
  });

  for (final (locale, title, add) in [
    ('pt', 'Exemplo', 'Adicionar um'),
    ('es', 'Ejemplo', 'Agregar uno'),
  ]) {
    testWidgets('speaks $locale', (tester) async {
      final viewModel = HomeViewModel(tally: FakeTallyRepository(3));
      addTearDown(viewModel.dispose);
      await _pumpHome(tester, viewModel, locale: Locale(locale));
      expect(find.text(title), findsOneWidget);
      expect(find.text(add), findsOneWidget);
    });
  }

  testWidgets('the app opens on the home screen', (tester) async {
    await tester.pumpWidget(
      ExampleApp(
        locale: const Locale('en'),
        dependencies: AppDependencies(
          tally: FakeTallyRepository(5),
          clock: FakeClock(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Example'), findsOneWidget);
    expect(find.text('5 taps'), findsOneWidget);
  });

  final variants = goldenVariants(rtl: true);
  setUpAll(loadSerenityFonts);
  testWidgets(
    'home screen golden',
    (tester) async {
      final variant = variants.currentValue!;
      final viewModel = HomeViewModel(tally: FakeTallyRepository(3));
      addTearDown(viewModel.dispose);
      await _pumpHome(tester, viewModel, variant: variant);
      await expectGolden('home', variant);
    },
    variant: variants,
    tags: 'golden',
  );
}
