import 'package:app_template/ui/home/view_models/home_view_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:serenity_test/serenity_test.dart';

import '../../../testing/fakes/fake_tally_repository.dart';

void main() {
  test('starts from the saved count, adds and resets', () async {
    final tally = FakeTallyRepository(2);
    final viewModel = HomeViewModel(tally: tally, clock: FakeClock());
    addTearDown(viewModel.dispose);
    expect(viewModel.count, 2);
    await viewModel.add.execute();
    expect(viewModel.count, 3);
    expect(tally.count, 3);
    await viewModel.reset.execute();
    expect(viewModel.count, 0);
    expect(viewModel.saveFailed, isFalse);
  });

  test('a failed save keeps the count and reports it', () async {
    final tally = FakeTallyRepository(1)..error = Exception('disk full');
    final viewModel = HomeViewModel(tally: tally, clock: FakeClock());
    addTearDown(viewModel.dispose);
    await viewModel.add.execute();
    expect(viewModel.count, 1);
    expect(viewModel.saveFailed, isTrue);
  });

  test('is idle 2 s after it opens or after the last tap', () {
    final clock = FakeClock();
    final viewModel = HomeViewModel(tally: FakeTallyRepository(), clock: clock);
    expect(viewModel.idle.value, isFalse);
    clock.elapse(const Duration(milliseconds: 1999));
    expect(viewModel.idle.value, isFalse);
    clock.elapse(const Duration(milliseconds: 1));
    expect(viewModel.idle.value, isTrue);
    viewModel.touched();
    expect(viewModel.idle.value, isFalse);
    clock.elapse(const Duration(seconds: 1));
    viewModel.touched();
    clock.elapse(const Duration(seconds: 1));
    expect(viewModel.idle.value, isFalse);
    clock.elapse(HomeViewModel.idleAfter);
    expect(viewModel.idle.value, isTrue);
    viewModel
      ..touched()
      ..dispose();
    // The timer died with the view model.
    clock.elapse(HomeViewModel.idleAfter);
  });
}
