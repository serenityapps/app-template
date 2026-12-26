import 'package:flutter/foundation.dart';
import 'package:serenity_core/serenity_core.dart';

import '../../../data/repositories/tally_repository.dart';

/// The home screen's state: the sample counter. Actions that can fail are
/// [Command0]s (ENGINEERING §4).
class HomeViewModel extends ChangeNotifier {
  HomeViewModel({required TallyRepository tally})
    : _tally = tally,
      _count = tally.count {
    add = Command0(() => _set(_count + 1));
    reset = Command0(() => _set(0));
  }

  final TallyRepository _tally;
  int _count;

  int get count => _count;

  late final Command0<void> add;
  late final Command0<void> reset;

  /// The last add or reset failed to save.
  bool get saveFailed => add.error || reset.error;

  Future<Result<void>> _set(int value) async {
    final saved = await _tally.save(value);
    if (saved is Ok<void>) {
      _count = value;
      notifyListeners();
    }
    return saved;
  }

  @override
  void dispose() {
    add.dispose();
    reset.dispose();
    super.dispose();
  }
}
