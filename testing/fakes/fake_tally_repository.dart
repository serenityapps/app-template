import 'package:app_template/data/repositories/tally_repository.dart';
import 'package:serenity_core/serenity_core.dart';

/// An in-memory [TallyRepository]; set [error] to make saves fail.
class FakeTallyRepository implements TallyRepository {
  FakeTallyRepository([this.count = 0]);

  @override
  int count;

  Exception? error;

  @override
  Future<Result<void>> save(int count) async {
    final e = error;
    if (e != null) return Result.error(e);
    this.count = count;
    return const Result.ok(null);
  }
}
