import 'package:app_template/app_dependencies.dart';
import 'package:app_template/l10n/app_localizations.dart';
import 'package:app_template/ui/home/view_models/home_view_model.dart';
import 'package:app_template/ui/home/widgets/home_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:serenity_core/serenity_core.dart';

/// Typed route factories (Navigator 1.0, ENGINEERING §8). Each builds its
/// screen's view model from [AppDependencies]; [ViewModelHost] disposes it
/// with the route.
abstract final class Routes {
  /// The home screen, as the app's first page: the Settings gear and the
  /// supporter card slot below the counter (PLATFORM §6, §7.5).
  static Widget home() => ViewModelHost<HomeViewModel>(
    create: (context) {
      final d = AppScope.of<AppDependencies>(context);
      return HomeViewModel(tally: d.tally, clock: d.clock);
    },
    builder: (context, viewModel) {
      final d = AppScope.of<AppDependencies>(context);
      final appName = AppLocalizations.of(context).appTitle;
      return HomeScreen(
        viewModel: viewModel,
        onOpenSettings: () => Navigator.of(context).push(settings(d, appName)),
        supportSlot: SupportPromptSlot(
          policy: d.supportPolicy,
          supporter: d.supporter,
          isIdle: viewModel.idle,
          about: d.about(appName),
          launcher: d.launcher,
        ),
      );
    },
  );

  /// Core's Settings screen; the app adds no rows yet (at most 8).
  static Route<void> settings(AppDependencies d, String appName) =>
      SettingsScreen.route(services: d.shell(appName));
}
