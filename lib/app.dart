import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:serenity_core/serenity_core.dart';
import 'package:serenity_ui/serenity_ui.dart';

import 'app_dependencies.dart';
import 'l10n/app_localizations.dart';
import 'routing/routes.dart';

/// The app's root: [SerenityApp] with the app's strings in en, pt and es and
/// [AppDependencies] in an [AppScope]. Rename `ExampleApp` on first use.
///
/// PLT-13 (kit PRs #24, #25) adds core's `SerenityShell`, the Settings gear and
/// `SupportPromptSlot`; the template wires them in the kit bump after those
/// land.
class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key, required this.dependencies, this.locale});

  final AppDependencies dependencies;

  /// Fixed locale (tests, screenshots); null follows the device.
  final Locale? locale;

  @override
  Widget build(BuildContext context) => AppScope<AppDependencies>(
    dependencies: dependencies,
    child: SerenityApp(
      title: 'Example',
      locale: locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: Routes.home(),
    ),
  );
}
