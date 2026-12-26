import 'package:app_template/data/repositories/tally_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:serenity_test/serenity_test.dart';

void main() {
  test('the tally key keeps its contract', () async {
    await expectPrefKeyContract(
      PrefsTallyRepository.key,
      samples: [0, 1, 9999],
      corrupt: ['many'],
    );
  });

  test('reads and saves the count', () async {
    final prefs = memoryPrefs(appKey: 'example');
    final repository = PrefsTallyRepository(prefs);
    expect(repository.count, 0);
    await repository.save(3);
    expect(PrefsTallyRepository(prefs).count, 3);
  });
}
