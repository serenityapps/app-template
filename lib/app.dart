import 'package:app_template/app_dependencies.dart';
import 'package:app_template/l10n/app_localizations.dart';
import 'package:app_template/routing/routes.dart';
import 'package:flutter/widgets.dart';
import 'package:serenity_core/serenity_core.dart';

/// The app's root: core's [SerenityShell] (Settings → Appearance, core's
/// strings, the Back label) with the app's strings in en, pt and es and
/// [AppDependencies] in an [AppScope]. Rename `ExampleApp` on first use.
class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key, required this.dependencies, this.locale});

  final AppDependencies dependencies;

  /// Fixed locale (tests, screenshots); null follows the device.
  final Locale? locale;

  @override
  Widget build(BuildContext context) => AppScope<AppDependencies>(
    dependencies: dependencies,
    child: SerenityShell(
      title: 'Example',
      appearance: dependencies.appearance,
      locale: locale,
      localizationsDelegates: const [AppLocalizations.delegate],
      home: Routes.home(),
    ),
  );
}
