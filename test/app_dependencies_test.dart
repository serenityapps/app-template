import 'package:app_template/app_dependencies.dart';
import 'package:app_template/data/repositories/tally_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:serenity_test/serenity_test.dart';

void main() {
  test('builds the real repositories over the prefs', () {
    final clock = FakeClock();
    final dependencies = AppDependencies.create(
      prefs: memoryPrefs(appKey: appKey),
      clock: clock,
    );
    expect(dependencies.tally, isA<PrefsTallyRepository>());
    expect(dependencies.clock, same(clock));
    expect(appKey, 'example');
  });
}
