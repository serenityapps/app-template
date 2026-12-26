import 'package:flutter/widgets.dart';
import 'package:serenity_core/serenity_core.dart';

import '../app_dependencies.dart';
import '../ui/home/view_models/home_view_model.dart';
import '../ui/home/widgets/home_screen.dart';

/// Typed route factories (Navigator 1.0, ENGINEERING §8). Each builds its
/// screen's view model from [AppDependencies]; [ViewModelHost] disposes it
/// with the route.
abstract final class Routes {
  /// The home screen, as the app's first page.
  static Widget home() => ViewModelHost<HomeViewModel>(
    create: (context) =>
        HomeViewModel(tally: AppScope.of<AppDependencies>(context).tally),
    builder: (context, viewModel) => HomeScreen(viewModel: viewModel),
  );
}
