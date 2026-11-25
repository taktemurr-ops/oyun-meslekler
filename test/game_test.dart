import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_meslekler/oyun_meslekler.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(mesleklerConfig.title.length, 33);
    expect(mesleklerConfig.tagline.length, 33);
    for (final s in mesleklerConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(mesleklerConfig.gameId, mesleklerId);
    expect(mesleklerRules.gameId, mesleklerId);
    expect(mesleklerConfig.kidsMode, isTrue);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(mesleklerRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: mesleklerId, optionalMechanics: mesleklerRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(mesleklerRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
