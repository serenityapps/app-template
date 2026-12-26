import 'package:serenity_core/serenity_core.dart';

/// The sample counter's storage. Replace with the app's own repositories.
abstract interface class TallyRepository {
  int get count;

  Future<Result<void>> save(int count);
}

/// [TallyRepository] on backed-up prefs: `<app>.v1.tally`.
class PrefsTallyRepository implements TallyRepository {
  PrefsTallyRepository(this._prefs);

  static const key = PrefKey<int>(
    'tally',
    version: 1,
    fallback: 0,
    codec: PrefCodec.integer,
  );

  final Prefs _prefs;

  @override
  int get count => _prefs.read(key);

  @override
  Future<Result<void>> save(int count) => _prefs.write(key, count);
}
