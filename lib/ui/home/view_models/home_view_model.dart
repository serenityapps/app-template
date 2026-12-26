import 'dart:async';

import 'package:app_template/data/repositories/tally_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:serenity_core/serenity_core.dart';

/// The home screen's state: the sample counter. Actions that can fail are
/// [Command0]s (ENGINEERING §4).
class HomeViewModel extends ChangeNotifier {
  HomeViewModel({required TallyRepository tally, required this._clock})
    : _tally = tally,
      _count = tally.count {
    add = Command0(() => _set(_count + 1));
    reset = Command0(() => _set(0));
    _restartIdle();
  }

  /// How long the screen goes without a tap before it is idle.
  static const idleAfter = Duration(seconds: 2);

  final TallyRepository _tally;
  final Clock _clock;
  int _count;
  Timer? _idleTimer;
  final _idle = ValueNotifier<bool>(false);

  int get count => _count;

  late final Command0<void> add;
  late final Command0<void> reset;

  /// The last add or reset failed to save.
  bool get saveFailed => add.error || reset.error;

  /// The screen's idle moment for the supporter card (PLATFORM §7.5 a):
  /// [idleAfter] with no tap since it opened or since the last [touched].
  ValueListenable<bool> get idle => _idle;

  /// Any tap on the screen: not idle until [idleAfter] passes again.
  void touched() => _restartIdle();

  void _restartIdle() {
    _idle.value = false;
    _idleTimer?.cancel();
    _idleTimer = _clock.timer(idleAfter, () => _idle.value = true);
  }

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
    _idleTimer?.cancel();
    _idle.dispose();
    add.dispose();
    reset.dispose();
    super.dispose();
  }
}
