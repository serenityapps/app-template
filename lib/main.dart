import 'package:flutter/widgets.dart';
import 'package:serenity_core/serenity_core.dart';

import 'app.dart';
import 'app_dependencies.dart';

/// Composition root only (ENGINEERING §3): opens storage, builds
/// [AppDependencies] and runs the app.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  installErrorHandlers();
  const clock = SystemClock();
  final stores = await KeyValueStoreOpener(now: clock.now).open();
  switch (stores) {
    case Ok(:final value):
      runApp(
        ExampleApp(
          dependencies: AppDependencies.create(
            prefs: Prefs(appKey: appKey, stores: value),
            clock: clock,
          ),
        ),
      );
    case Error(:final error, :final stackTrace):
      Log.error('Preferences could not be opened', error, stackTrace);
  }
}
