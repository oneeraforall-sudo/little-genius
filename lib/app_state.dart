import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'content.dart';

class AppState extends ChangeNotifier {
  AppState._(this._preferences);

  static const _storageKey = 'little-genius-local-v2';
  final SharedPreferences _preferences;
  final FlutterTts _tts = FlutterTts();

  String childName = 'Mia';
  String ageGroup = '4-5';
  String avatarId = 'avatar-fox';
  String themeId = 'theme-forest';
  int coins = 20;
  int totalStars = 0;
  final Set<String> claimedMissions = {};
  final Set<String> checkIns = {};
  final Set<String> wonderDays = {};
  final Set<String> unlockedItems = {'avatar-fox', 'avatar-rabbit'};
  final Set<String> pausedContent = {};
  final Map<String, int> pointsByDay = {};

  static Future<AppState> load() async {
    final preferences = await SharedPreferences.getInstance();
    final state = AppState._(preferences);
    final raw = preferences.getString(_storageKey);
    if (raw != null) {
      state._restore(jsonDecode(raw) as Map<String, dynamic>);
    }
    return state;
  }

  String get avatarEmoji => switch (avatarId) {
        'avatar-rabbit' => '🐰',
        'avatar-bear' => '🐻',
        'avatar-owl' => '🦉',
        'avatar-hero' => '🦸',
        'avatar-unicorn' => '🦄',
        _ => '🦊',
      };

  List<Mission> get missions {
    final available = <Mission>[...missionsByAge[ageGroup]!];
    for (final packId in bonusMissions.keys) {
      if (unlockedItems.contains(packId)) {
        available.addAll(bonusMissions[packId]!);
      }
    }
    return available.where((mission) => missionIsActive(ageGroup, mission)).toList();
  }

  List<ShortStory> storiesForAge(String age) => shortStories[age]!
      .where((story) => !pausedContent.contains('short:$age:${story.title}'))
      .toList();

  bool missionIsActive(String age, Mission mission) =>
      !pausedContent.contains('mission:$age:${mission.id}');

  bool shortIsActive(String age, ShortStory story) =>
      !pausedContent.contains('short:$age:${story.title}');

  Future<void> toggleMission(String age, Mission mission) async {
    final key = 'mission:$age:${mission.id}';
    if (!pausedContent.add(key)) pausedContent.remove(key);
    await _save();
  }

  Future<void> toggleShort(String age, ShortStory story) async {
    final key = 'short:$age:${story.title}';
    if (!pausedContent.add(key)) pausedContent.remove(key);
    await _save();
  }

  int get currentStreak {
    var days = 0;
    var day = _dateKey(DateTime.now());
    while (checkIns.contains(day)) {
      days++;
      final parsed = DateTime.parse(day);
      day = _dateKey(parsed.subtract(const Duration(days: 1)));
    }
    return days;
  }

  int get thisWeekPoints {
    final now = DateTime.now();
    final monday = DateTime(now.year, now.month, now.day)
        .subtract(Duration(days: now.weekday - DateTime.monday));
    return pointsByDay.entries
        .where((entry) => !DateTime.parse(entry.key).isBefore(monday))
        .fold(0, (total, entry) => total + entry.value);
  }

  int get thisWeekCheckIns {
    final now = DateTime.now();
    final monday = DateTime(now.year, now.month, now.day)
        .subtract(Duration(days: now.weekday - DateTime.monday));
    return checkIns.where((key) => !DateTime.parse(key).isBefore(monday)).length;
  }

  bool get checkedInToday => checkIns.contains(_dateKey(DateTime.now()));
  bool get discoveredWonderToday => wonderDays.contains(_dateKey(DateTime.now()));

  Future<void> speak(String text) async {
    await _tts.setSpeechRate(0.43);
    await _tts.setPitch(1.08);
    await _tts.awaitSpeakCompletion(true);
    await _tts.speak(text);
  }

  Future<void> speakBilingual(
    String english,
    String hindi, {
    String romanHindi = '',
  }) async {
    await _tts.setSpeechRate(0.43);
    await _tts.setPitch(1.08);
    await _tts.awaitSpeakCompletion(true);
    await _tts.setLanguage('en-US');
    await _tts.speak(english);
    final hindiAvailable = await _tts.isLanguageAvailable('hi-IN') == true;
    if (hindiAvailable) await _tts.setLanguage('hi-IN');
    await _tts.speak(hindi);
    if (romanHindi.isNotEmpty) {
      await _tts.setLanguage('en-US');
      await _tts.speak(romanHindi);
    }
    await _tts.setLanguage('en-US');
  }

  Future<void> stopSpeaking() => _tts.stop();

  Future<void> setProfile({
    String? name,
    String? age,
    String? avatar,
  }) async {
    if (name != null && name.trim().isNotEmpty) childName = name.trim();
    if (age != null && ageBands.contains(age)) ageGroup = age;
    if (avatar != null &&
        (unlockedItems.contains(avatar) || avatar == 'avatar-rabbit')) {
      avatarId = avatar;
    }
    await _save();
  }

  Future<void> chooseAvatar(String id) async {
    if (unlockedItems.contains(id)) {
      avatarId = id;
      await _save();
    }
  }

  Future<void> checkInToday() async {
    final today = _dateKey(DateTime.now());
    if (!checkIns.add(today)) return;
    _awardPoints(today, 5);
    if (thisWeekCheckIns >= 5 && unlockedItems.add('medal-weekly')) {
      _awardPoints(today, 10);
    }
    await _save();
  }

  Future<bool> completeMission(Mission mission) async {
    final claim = '${_dateKey(DateTime.now())}|$ageGroup|${mission.id}';
    if (!claimedMissions.add(claim)) return false;
    _awardPoints(_dateKey(DateTime.now()), 10);
    await _save();
    return true;
  }

  Future<void> discoverWonderToday() async {
    final today = _dateKey(DateTime.now());
    if (!wonderDays.add(today)) return;
    totalStars++;
    _awardPoints(today, 3);
    await _save();
  }

  Future<bool> buy(StoreItem item) async {
    if (unlockedItems.contains(item.id) || coins < item.price) return false;
    coins -= item.price;
    unlockedItems.add(item.id);
    if (item.kind == 'theme') themeId = item.id;
    await _save();
    return true;
  }

  Future<void> selectTheme(String id) async {
    if (id == 'theme-forest' || unlockedItems.contains(id)) {
      themeId = id;
      await _save();
    }
  }

  bool owns(String id) => unlockedItems.contains(id);
  bool claimedToday(Mission mission) =>
      claimedMissions.contains('${_dateKey(DateTime.now())}|$ageGroup|${mission.id}');

  void _awardPoints(String day, int amount) {
    coins += amount;
    pointsByDay.update(day, (value) => value + amount, ifAbsent: () => amount);
  }

  Future<void> _save() async {
    final data = <String, Object>{
      'childName': childName,
      'ageGroup': ageGroup,
      'avatarId': avatarId,
      'themeId': themeId,
      'coins': coins,
      'totalStars': totalStars,
      'claimedMissions': claimedMissions.toList(),
      'checkIns': checkIns.toList(),
      'wonderDays': wonderDays.toList(),
      'unlockedItems': unlockedItems.toList(),
      'pausedContent': pausedContent.toList(),
      'pointsByDay': pointsByDay,
    };
    final saved = await _preferences.setString(_storageKey, jsonEncode(data));
    if (!saved) throw StateError('Could not save Little Genius progress locally.');
    notifyListeners();
  }

  void _restore(Map<String, dynamic> data) {
    childName = data['childName'] as String? ?? childName;
    final storedAge = data['ageGroup'] as String?;
    if (storedAge != null && ageBands.contains(storedAge)) ageGroup = storedAge;
    avatarId = data['avatarId'] as String? ?? avatarId;
    themeId = data['themeId'] as String? ?? themeId;
    coins = data['coins'] as int? ?? coins;
    totalStars = data['totalStars'] as int? ?? totalStars;
    claimedMissions.addAll(
      (data['claimedMissions'] as List<dynamic>? ?? const []).cast<String>(),
    );
    checkIns.addAll((data['checkIns'] as List<dynamic>? ?? const []).cast<String>());
    wonderDays.addAll((data['wonderDays'] as List<dynamic>? ?? const []).cast<String>());
    unlockedItems.addAll(
      (data['unlockedItems'] as List<dynamic>? ?? const []).cast<String>(),
    );
    pausedContent.addAll(
      (data['pausedContent'] as List<dynamic>? ?? const []).cast<String>(),
    );
    final savedPoints = data['pointsByDay'] as Map<String, dynamic>? ?? const {};
    for (final entry in savedPoints.entries) {
      pointsByDay[entry.key] = entry.value as int;
    }
  }

  static String _dateKey(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
}
