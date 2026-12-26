import 'package:flutter/foundation.dart';
import 'package:serenity_core/serenity_core.dart';

import 'data/repositories/tally_repository.dart';

/// Key prefix of this app's preferences: the last segment of the
/// `serenity.yaml` id. `serenity_tool new-app` renames it.
const appKey = 'example';

/// Everything the app's screens need, built once in `main.dart` and reached
/// through [AppScope] (ENGINEERING §4).
@immutable
final class AppDependencies {
  const AppDependencies({required this.tally, required this.clock});

  /// The real dependencies over the app's [prefs].
  factory AppDependencies.create({
    required Prefs prefs,
    required Clock clock,
  }) => AppDependencies(tally: PrefsTallyRepository(prefs), clock: clock);

  final TallyRepository tally;
  final Clock clock;
}
