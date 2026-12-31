import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:little_genius/app_state.dart';
import 'package:little_genius/content.dart';
import 'package:little_genius/learning_content.dart';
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

  test('every learning module has ten or more items for each age group', () {
    for (final age in ageBands) {
      expect(shortStories[age]!.length, greaterThanOrEqualTo(10), reason: 'Shorts for $age');
      expect(flashcardsByAge[age]!.length, greaterThanOrEqualTo(10), reason: 'Flashcards for $age');
      expect(tracingForAge(age).length, greaterThanOrEqualTo(10), reason: 'Tracing for $age');
      expect(wordPuzzlesByAge[age]!.length, greaterThanOrEqualTo(10), reason: 'Word puzzles for $age');
      expect(bubbleLevelsByAge[age]!.length, greaterThanOrEqualTo(10), reason: 'Bubble levels for $age');
      expect(matchLevelsByAge[age]!.length, greaterThanOrEqualTo(10), reason: 'Match levels for $age');
      expect(moralStoriesByAge[age]!.length, greaterThanOrEqualTo(10), reason: 'Moral stories for $age');
      expect(dailyWonders.where((wonder) => wonder.factForAge.containsKey(age)).length,
          greaterThanOrEqualTo(10), reason: 'Daily discoveries for $age');
    }

    expect(firstWords.length, greaterThanOrEqualTo(10));
    expect(mannersScenarios.length, greaterThanOrEqualTo(10));
    for (final age in ['2-3', '3-4']) {
      expect(toyActivitiesByAge[age]!.length, greaterThanOrEqualTo(10));
    }
    for (final age in ['4-5', '5-6']) {
      expect(paperCraftsByAge[age]!.length, greaterThanOrEqualTo(10));
    }
  });

  test('paper water boat instructions have one illustrated step per stage', () {
    for (final age in ['4-5', '5-6']) {
      final boat = paperCraftsByAge[age]!
          .firstWhere((project) => project.id == 'boat');
      expect(boat.steps, hasLength(4));
      expect(boat.steps[0].english, contains('Fold the paper in half'));
      expect(boat.steps[1].english, contains('top corners inward'));
      expect(boat.steps[2].english, contains('diamond'));
      expect(boat.steps[3].english, contains('finished boat'));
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

  test('admin content, modules, PIN, and parent controls persist locally', () async {
    final state = await AppState.load();
    await state.setAdminPin('2468');
    await state.setParentControls(slowVoice: false, screenTimeLimit: '15m');
    await state.saveAdminActivity(const AdminActivity(
      id: 'custom-diy',
      module: 'DIY Tasks',
      age: '4-5',
      title: 'Paper boat',
      hindiTitle: 'कागज़ की नाव',
      narration: 'Fold the paper.',
      steps: ['Fold the paper', 'Open the boat'],
      emoji: '⛵',
    ));
    await state.saveLearningModule(const LearningModule(
      id: 'module-nature',
      title: 'Nature',
      hindiTitle: 'प्रकृति',
      age: 'all',
      emoji: '🌱',
      colorValue: 0xFFDFF2D8,
    ));

    final restored = await AppState.load();
    expect(restored.adminPin, '2468');
    expect(restored.slowVoice, isFalse);
    expect(restored.screenTimeLimit, '15m');
    expect(restored.adminActivities.single.steps, ['Fold the paper', 'Open the boat']);
    expect(restored.learningModules.single.title, 'Nature');
  });

  test('child setup persists profile and maps supported ages to content bands',
      () async {
    final state = await AppState.load();
    await state.saveParentAccount(name: 'Alex Parent', email: 'alex@example.com');
    await state.saveChildSetup(
      name: 'Sam',
      age: 8,
      avatar: 'avatar-bear',
      interests: {'Science', 'Stories'},
      language: 'English',
      screenTimeLimit: '30m',
      pin: '2580',
    );

    final restored = await AppState.load();
    expect(restored.parentName, 'Alex Parent');
    expect(restored.parentEmail, 'alex@example.com');
    expect(restored.childName, 'Sam');
    expect(restored.childAge, 8);
    expect(restored.ageGroup, '5-6');
    expect(restored.avatarId, 'avatar-bear');
    expect(restored.favoriteInterests, {'Science', 'Stories'});
    expect(restored.preferredLanguage, 'English');
    expect(restored.screenTimeLimit, '30m');
    expect(restored.adminPin, '2580');
  });

  test('Admin JSON backup restores content and rejects unsupported versions', () async {
    final source = await AppState.load();
    await source.saveAdminActivity(const AdminActivity(
      id: 'custom-card',
      module: 'Stories',
      age: '3-4',
      title: 'Little cloud',
      hindiTitle: 'नन्हा बादल',
      narration: 'Hello cloud.',
      steps: ['Look up'],
      emoji: '☁️',
    ));
    final backup = source.exportAdminData();

    final destination = await AppState.load();
    await destination.importAdminData(backup);
    expect(destination.adminActivities.single.title, 'Little cloud');
    await expectLater(
      destination.importAdminData('{"version":2,"activities":[],"modules":[]}'),
      throwsFormatException,
    );
  });

  testWidgets('child home opens the age-filtered narrated Shorts feed', (tester) async {
    final state = await AppState.load();
    await tester.pumpWidget(LittleGeniusApp(state: state));

    expect(find.text('Little Genius'), findsOneWidget);
    final guestTrial = find.text('Try a Guest Adventure');
    await tester.ensureVisible(guestTrial);
    await tester.tap(guestTrial);
    await tester.pumpAndSettle();

    final shortsTile = find.byKey(const ValueKey('kids-shorts-tile'));
    await tester.ensureVisible(shortsTile);
    await tester.pumpAndSettle();
    await tester.tap(shortsTile);
    await tester.pumpAndSettle();
    expect(find.text('Pip and the Letter P'), findsOneWidget);
    expect(find.text('Little Red Ball'), findsNothing);
    expect(find.text('Play story'), findsOneWidget);
    expect(find.textContaining('ages 4-5'), findsWidgets);
  });

  testWidgets('parent signup completes the three-step child setup',
      (tester) async {
    final state = await AppState.load();
    await tester.pumpWidget(LittleGeniusApp(state: state));

    final getStarted = find.text('Get Started');
    await tester.ensureVisible(getStarted);
    await tester.tap(getStarted);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(0), 'Taylor Parent');
    await tester.enterText(find.byType(TextField).at(1), 'taylor@example.com');
    await tester.enterText(find.byType(TextField).at(2), 'StrongPass8');
    final createAccount = find.text('Create Account');
    await tester.ensureVisible(createAccount);
    await tester.tap(createAccount);
    await tester.pumpAndSettle();

    await tester.tap(find.text('8'));
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Make it yours, Mia!'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Set a Parent PIN'), findsOneWidget);

    final consent = find.byType(CheckboxListTile);
    await tester.ensureVisible(consent);
    await tester.tap(consent);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Finish & Start Playing!'));
    await tester.pumpAndSettle();

    expect(find.text('Hi, Mia!'), findsOneWidget);
    expect(state.parentEmail, 'taylor@example.com');
    expect(state.childAge, 8);
    expect(state.ageGroup, '5-6');
    expect(state.adminPin, '1234');
  });

  testWidgets('Admin panel requires parent math and the four-digit PIN',
      (tester) async {
    final state = await AppState.load();
    await tester.pumpWidget(LittleGeniusApp(state: state));

    final adminLogin = find.text('Admin Login');
    await tester.ensureVisible(adminLogin);
    await tester.tap(adminLogin);
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(0), 'admin');
    await tester.enterText(find.byType(TextField).at(1), '1234');
    final submit = find.text('Sign In to Admin Portal');
    await tester.ensureVisible(submit);
    await tester.tap(submit);
    await tester.pumpAndSettle();

    expect(find.text('18 + 24 = ?'), findsOneWidget);
    await tester.enterText(find.byType(TextField).last, '42');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Admin Console'), findsOneWidget);
    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text('Content'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Admin · content library'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(TabBar),
        matching: find.text('Shorts'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byType(TabBar),
        matching: find.text('More Learning'),
      ),
      findsOneWidget,
    );
  });
}
