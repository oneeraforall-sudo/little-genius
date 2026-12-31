import 'package:flutter_test/flutter_test.dart';
import 'package:little_genius/app_state.dart';
import 'package:little_genius/content.dart';
import 'package:little_genius/screens.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('each age group has at least ten unique home missions', () {
    for (final age in ageBands) {
      final missions = missionsByAge[age]!;
      expect(missions.length, greaterThanOrEqualTo(10));
      expect(missions.map((mission) => mission.id).toSet().length, missions.length);
    }
  });

  test('mission rewards and unlocked items persist locally', () async {
    final state = await AppState.load();
    final mission = state.missions.first;

    expect(await state.completeMission(mission), isTrue);
    expect(await state.completeMission(mission), isFalse);
    expect(state.coins, 30);

    final bear = storeItems.firstWhere((item) => item.id == 'avatar-bear');
    expect(await state.buy(bear), isTrue);
    expect(state.owns('avatar-bear'), isTrue);

    final restored = await AppState.load();
    expect(restored.coins, 5);
    expect(restored.owns('avatar-bear'), isTrue);
    expect(restored.claimedToday(mission), isTrue);
  });

  testWidgets('child home opens the age-filtered narrated Shorts feed', (tester) async {
    final state = await AppState.load();
    await tester.pumpWidget(LittleGeniusApp(state: state));

    expect(find.text('Little Genius'), findsOneWidget);
    await tester.tap(find.text('Let’s explore!'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Child explorer'));
    await tester.pumpAndSettle();

    expect(find.text('Today’s tiny wonder'), findsOneWidget);
    await tester.tap(find.text('Kids Shorts'));
    await tester.pumpAndSettle();
    expect(find.text('Pip and the Letter P'), findsOneWidget);
    expect(find.text('Little Red Ball'), findsNothing);
    expect(find.text('Play story'), findsOneWidget);
    expect(find.textContaining('ages 4-5'), findsWidgets);
  });
}
