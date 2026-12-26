import 'package:app_template/ui/home/view_models/home_view_model.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../testing/fakes/fake_tally_repository.dart';

void main() {
  test('starts from the saved count, adds and resets', () async {
    final tally = FakeTallyRepository(2);
    final viewModel = HomeViewModel(tally: tally);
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
    final viewModel = HomeViewModel(tally: tally);
    addTearDown(viewModel.dispose);
    await viewModel.add.execute();
    expect(viewModel.count, 1);
    expect(viewModel.saveFailed, isTrue);
  });
}
