import 'dart:async';

import 'package:app_template/app.dart';
import 'package:app_template/app_dependencies.dart';
import 'package:flutter/widgets.dart';
import 'package:serenity_core/serenity_core.dart';

/// Composition root only (ENGINEERING §3): opens storage, builds
/// [AppDependencies] with the real supporter store, starts usage tracking
/// and runs the app.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  installErrorHandlers();
  const clock = SystemClock();
  final stores = await KeyValueStoreOpener(now: clock.now).open();
  switch (stores) {
    case Ok(:final value):
      final dependencies = AppDependencies.create(
        prefs: Prefs(appKey: appKey, stores: value),
        clock: clock,
        store: InAppPurchaseSupporterStore(appId: appId),
      );
      unawaited(dependencies.usage.start());
      runApp(ExampleApp(dependencies: dependencies));
    case Error(:final error, :final stackTrace):
      Log.error('Preferences could not be opened', error, stackTrace);
  }
}
