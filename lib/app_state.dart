import 'dart:convert';
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'content.dart';
import 'shorts_content.dart';

class AdminActivity {
  const AdminActivity({
    required this.id,
    required this.module,
    required this.age,
    required this.title,
    required this.hindiTitle,
    required this.narration,
    required this.steps,
    required this.emoji,
    this.visible = true,
  });

  final String id;
  final String module;
  final String age;
  final String title;
  final String hindiTitle;
  final String narration;
  final List<String> steps;
  final String emoji;
  final bool visible;

  Map<String, Object> toJson() => {
        'id': id,
        'module': module,
        'age': age,
        'title': title,
        'hindiTitle': hindiTitle,
        'narration': narration,
        'steps': steps,
        'emoji': emoji,
        'visible': visible,
      };

  factory AdminActivity.fromJson(Map<String, dynamic> json) {
    final steps = json['steps'] ?? const [];
    if (json['id'] is! String ||
        json['module'] is! String ||
        json['age'] is! String ||
        json['title'] is! String ||
        (json['hindiTitle'] != null && json['hindiTitle'] is! String) ||
        (json['narration'] != null && json['narration'] is! String) ||
        (json['emoji'] != null && json['emoji'] is! String) ||
        (json['visible'] != null && json['visible'] is! bool) ||
        steps is! List ||
        steps.any((step) => step is! String)) {
      throw const FormatException('The backup contains an invalid activity.');
    }
    return AdminActivity(
      id: json['id'] as String,
      module: json['module'] as String,
      age: json['age'] as String,
      title: json['title'] as String,
      hindiTitle: json['hindiTitle'] as String? ?? '',
      narration: json['narration'] as String? ?? '',
      steps: steps.cast<String>(),
      emoji: json['emoji'] as String? ?? '🌟',
      visible: json['visible'] as bool? ?? true,
    );
  }
}

class LearningModule {
  const LearningModule({
    required this.id,
    required this.title,
    required this.hindiTitle,
    required this.age,
    required this.emoji,
    required this.colorValue,
    this.visible = true,
  });

  final String id;
  final String title;
  final String hindiTitle;
  final String age;
  final String emoji;
  final int colorValue;
  final bool visible;

  Map<String, Object> toJson() => {
        'id': id,
        'title': title,
        'hindiTitle': hindiTitle,
        'age': age,
        'emoji': emoji,
        'colorValue': colorValue,
        'visible': visible,
      };

  factory LearningModule.fromJson(Map<String, dynamic> json) {
    if (json['id'] is! String ||
        json['title'] is! String ||
        (json['hindiTitle'] != null && json['hindiTitle'] is! String) ||
        (json['age'] != null && json['age'] is! String) ||
        (json['emoji'] != null && json['emoji'] is! String) ||
        (json['visible'] != null && json['visible'] is! bool) ||
        (json['colorValue'] != null && json['colorValue'] is! int)) {
      throw const FormatException('The backup contains an invalid module.');
    }
    return LearningModule(
      id: json['id'] as String,
      title: json['title'] as String,
      hindiTitle: json['hindiTitle'] as String? ?? '',
      age: json['age'] as String? ?? '4-5',
      emoji: json['emoji'] as String? ?? '🌟',
      colorValue: json['colorValue'] as int? ?? 0xFFFFE6BE,
      visible: json['visible'] as bool? ?? true,
    );
  }
}

class AppState extends ChangeNotifier {
  AppState._(this._preferences);

  static const _storageKey = 'little-genius-local-v2';
  final SharedPreferences _preferences;
  final FlutterTts _tts = FlutterTts();

  String childName = 'Mia';
  String ageGroup = '4-5';
  int childAge = 5;
  String avatarId = 'avatar-fox';
  String themeId = 'theme-forest';
  String parentName = '';
  String parentEmail = '';
  String preferredLanguage = 'English + हिन्दी';
  final Set<String> favoriteInterests = {};
  int coins = 20;
  int totalStars = 0;
  final Set<String> claimedMissions = {};
  final Set<String> checkIns = {};
  final Set<String> wonderDays = {};
  final Set<String> unlockedItems = {'avatar-fox', 'avatar-rabbit'};
  final Set<String> pausedContent = {};
  final Map<String, int> pointsByDay = {};
  final List<AdminActivity> adminActivities = [];
  final List<LearningModule> learningModules = [];
  final List<KidShort> kidShorts = [
    for (var index = 0; index < builtInKidShorts.length; index++)
      builtInKidShorts[index].copyWith(order: index),
  ];
  final Set<String> shortClaps = {};
  String adminPin = '1234';
  bool slowVoice = true;
  String screenTimeLimit = 'Off';
  int _dailyScreenMinutes = 0;
  String _usageDate = '';
  Timer? _screenTimeTimer;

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
    await _tts.setSpeechRate(slowVoice ? 0.32 : 0.43);
    await _tts.setPitch(1.08);
    await _tts.awaitSpeakCompletion(true);
    await _tts.speak(text);
  }

  Future<void> speakBilingual(
    String english,
    String hindi, {
    String romanHindi = '',
  }) async {
    await _tts.setSpeechRate(slowVoice ? 0.32 : 0.43);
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
    int? childAge,
    String? avatar,
  }) async {
    if (name != null && name.trim().isNotEmpty) childName = name.trim();
    if (age != null && ageBands.contains(age)) {
      ageGroup = age;
      if (childAge == null && _ageBandFor(this.childAge) != age) {
        this.childAge = switch (age) {
          '2-3' => 3,
          '3-4' => 4,
          '4-5' => 5,
          _ => 6,
        };
      }
    }
    if (childAge != null && childAge >= 2 && childAge <= 10) {
      this.childAge = childAge;
      ageGroup = switch (childAge) {
        <= 3 => '2-3',
        4 => '3-4',
        5 => '4-5',
        _ => '5-6',
      };
    }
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

  Future<void> saveAdminActivity(AdminActivity activity) async {
    final index = adminActivities.indexWhere((item) => item.id == activity.id);
    if (index == -1) {
      adminActivities.add(activity);
    } else {
      adminActivities[index] = activity;
    }
    await _save();
  }

  Future<void> deleteAdminActivity(String id) async {
    adminActivities.removeWhere((item) => item.id == id);
    await _save();
  }

  Future<void> saveKidShort(KidShort short) async {
    final index = kidShorts.indexWhere((item) => item.id == short.id);
    if (index == -1) {
      final order = short.order >= 999
          ? kidShorts.fold<int>(
                  0, (maximum, item) => item.order > maximum ? item.order : maximum) +
              1
          : short.order;
      kidShorts.add(short.copyWith(order: order));
    } else {
      kidShorts[index] = short;
    }
    await _save();
  }

  Future<void> deleteKidShort(String id) async {
    kidShorts.removeWhere((item) => item.id == id);
    await _save();
  }

  Future<void> moveKidShort(String id, int direction) async {
    final ordered = [...kidShorts]
      ..sort((a, b) {
        final featured = (b.featured ? 1 : 0).compareTo(a.featured ? 1 : 0);
        return featured != 0 ? featured : a.order.compareTo(b.order);
      });
    final index = ordered.indexWhere((item) => item.id == id);
    final target = index + direction;
    if (index < 0 || target < 0 || target >= ordered.length) return;
    final current = ordered[index];
    final other = ordered[target];
    ordered[index] = other.copyWith(order: current.order);
    ordered[target] = current.copyWith(order: other.order);
    kidShorts
      ..clear()
      ..addAll(ordered);
    await _save();
  }

  Future<bool> clapForShort(String id) async {
    final claim = '${_dateKey(DateTime.now())}|$id';
    if (!shortClaps.add(claim)) return false;
    totalStars++;
    _awardPoints(_dateKey(DateTime.now()), 1);
    await _save();
    return true;
  }

  Future<void> setActivityVisibility(String id, bool visible) async {
    final index = adminActivities.indexWhere((item) => item.id == id);
    if (index < 0) return;
    final item = adminActivities[index];
    adminActivities[index] = AdminActivity(
      id: item.id,
      module: item.module,
      age: item.age,
      title: item.title,
      hindiTitle: item.hindiTitle,
      narration: item.narration,
      steps: item.steps,
      emoji: item.emoji,
      visible: visible,
    );
    await _save();
  }

  Future<void> saveLearningModule(LearningModule module) async {
    final index = learningModules.indexWhere((item) => item.id == module.id);
    if (index == -1) {
      learningModules.add(module);
    } else {
      learningModules[index] = module;
    }
    await _save();
  }

  Future<void> deleteLearningModule(String id) async {
    learningModules.removeWhere((item) => item.id == id);
    adminActivities.removeWhere((item) => item.module == id);
    await _save();
  }

  Future<void> setAdminPin(String pin) async {
    if (!RegExp(r'^\d{4}$').hasMatch(pin)) {
      throw ArgumentError.value(pin, 'pin', 'Admin PIN must contain four digits.');
    }
    adminPin = pin;
    await _save();
  }

  Future<void> setParentControls({
    bool? slowVoice,
    String? screenTimeLimit,
  }) async {
    if (slowVoice != null) this.slowVoice = slowVoice;
    if (screenTimeLimit != null &&
        const {'Off', '15m', '30m', '45m', '60m'}.contains(screenTimeLimit)) {
      this.screenTimeLimit = screenTimeLimit;
    }
    await _save();
  }

  Future<void> saveParentAccount({
    required String name,
    required String email,
  }) async {
    if (name.trim().isEmpty || !email.trim().contains('@')) {
      throw ArgumentError('A parent name and valid email are required.');
    }
    parentName = name.trim();
    parentEmail = email.trim().toLowerCase();
    await _save();
  }

  Future<void> saveChildSetup({
    required String name,
    required int age,
    required String avatar,
    required Set<String> interests,
    required String language,
    required String screenTimeLimit,
    required String pin,
  }) async {
    if (name.trim().isEmpty || age < 2 || age > 10) {
      throw ArgumentError('Enter a child name and an age from 2 to 10.');
    }
    if (!RegExp(r'^\d{4}$').hasMatch(pin)) {
      throw ArgumentError.value(pin, 'pin', 'Parent PIN must contain four digits.');
    }
    if (!const {'Off', '15m', '30m', '45m', '60m'}.contains(screenTimeLimit)) {
      throw ArgumentError.value(screenTimeLimit, 'screenTimeLimit');
    }
    const avatars = {
      'avatar-fox',
      'avatar-rabbit',
      'avatar-bear',
      'avatar-owl',
      'avatar-hero',
      'avatar-unicorn',
    };
    if (!avatars.contains(avatar)) {
      throw ArgumentError.value(avatar, 'avatar');
    }
    childName = name.trim();
    childAge = age;
    ageGroup = switch (age) {
      <= 3 => '2-3',
      4 => '3-4',
      5 => '4-5',
      _ => '5-6',
    };
    avatarId = avatar;
    unlockedItems.add(avatar);
    favoriteInterests
      ..clear()
      ..addAll(interests);
    preferredLanguage = language;
    this.screenTimeLimit = screenTimeLimit;
    adminPin = pin;
    _dailyScreenMinutes = 0;
    _usageDate = _dateKey(DateTime.now());
    await _save();
  }

  bool parentLoginMatches(String email, String pin) =>
      parentEmail.isNotEmpty &&
      parentEmail == email.trim().toLowerCase() &&
      adminPin == pin;

  int? get remainingMinutes {
    if (screenTimeLimit == 'Off') return null;
    final limit = int.parse(screenTimeLimit.replaceFirst('m', ''));
    final used = _usageDate == _dateKey(DateTime.now()) ? _dailyScreenMinutes : 0;
    return (limit - used).clamp(0, limit).toInt();
  }

  void startChildSession() {
    final today = _dateKey(DateTime.now());
    if (_usageDate != today) {
      _usageDate = today;
      _dailyScreenMinutes = 0;
      unawaited(_save());
    }
    _screenTimeTimer?.cancel();
    _screenTimeTimer = Timer.periodic(const Duration(minutes: 1), (_) {
      if (remainingMinutes == 0) {
        _screenTimeTimer?.cancel();
        _screenTimeTimer = null;
        return;
      }
      _dailyScreenMinutes++;
      if (remainingMinutes == 0) {
        _screenTimeTimer?.cancel();
        _screenTimeTimer = null;
      }
      notifyListeners();
      unawaited(_save());
    });
  }

  void stopChildSession() {
    _screenTimeTimer?.cancel();
    _screenTimeTimer = null;
  }

  String exportAdminData() => const JsonEncoder.withIndent('  ').convert({
        'version': 2,
        'adminPin': adminPin,
        'slowVoice': slowVoice,
        'screenTimeLimit': screenTimeLimit,
        'activities': adminActivities.map((item) => item.toJson()).toList(),
        'modules': learningModules.map((item) => item.toJson()).toList(),
        'shorts': kidShorts.map((item) => item.toJson()).toList(),
        'pausedContent': pausedContent.toList(),
      });

  Future<void> importAdminData(String raw) async {
    final decoded = jsonDecode(raw);
    if (decoded is! Map<String, dynamic> ||
        !const {1, 2}.contains(decoded['version'])) {
      throw const FormatException('This backup is not a supported Little Genius backup.');
    }
    final activities = decoded['activities'];
    final modules = decoded['modules'];
    final shorts = decoded['shorts'];
    if (decoded['version'] == 2 && shorts is! List) {
      throw const FormatException('The backup does not include the Kids Shorts library.');
    }
    final paused = decoded['pausedContent'] ?? const [];
    if (activities is! List ||
        modules is! List ||
        paused is! List ||
        (shorts != null && shorts is! List) ||
        activities.any((item) => item is! Map<String, dynamic>) ||
        modules.any((item) => item is! Map<String, dynamic>) ||
        (shorts is List &&
            shorts.any((item) => item is! Map<String, dynamic>)) ||
        paused.any((item) => item is! String)) {
      throw const FormatException(
          'The backup is missing activities, modules, or content settings.');
    }
    final nextActivities = activities
        .map((item) => AdminActivity.fromJson(item as Map<String, dynamic>))
        .toList();
    final nextModules = modules
        .map((item) => LearningModule.fromJson(item as Map<String, dynamic>))
        .toList();
    final nextShorts = shorts is List
        ? shorts
            .map((item) => KidShort.fromJson(item as Map<String, dynamic>))
            .toList()
        : null;
    if (decoded['adminPin'] != null && decoded['adminPin'] is! String) {
      throw const FormatException('The backup contains an invalid Admin PIN.');
    }
    final pin = decoded['adminPin'] as String? ?? adminPin;
    if (!RegExp(r'^\d{4}$').hasMatch(pin)) {
      throw const FormatException('The backup contains an invalid Admin PIN.');
    }
    if (decoded['slowVoice'] != null && decoded['slowVoice'] is! bool) {
      throw const FormatException('The backup contains invalid voice settings.');
    }
    final limit = decoded['screenTimeLimit'];
    if (limit != null &&
        (limit is! String ||
            !const {'Off', '15m', '30m', '45m', '60m'}.contains(limit))) {
      throw const FormatException('The backup contains an invalid screen-time limit.');
    }
    adminActivities
      ..clear()
      ..addAll(nextActivities);
    learningModules
      ..clear()
      ..addAll(nextModules);
    if (nextShorts != null) {
      kidShorts
        ..clear()
        ..addAll(nextShorts);
    }
    pausedContent
      ..clear()
      ..addAll(paused.cast<String>());
    adminPin = pin;
    slowVoice = decoded['slowVoice'] as bool? ?? slowVoice;
    if (limit != null) screenTimeLimit = limit as String;
    await _save();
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
      'childAge': childAge,
      'avatarId': avatarId,
      'themeId': themeId,
      'parentName': parentName,
      'parentEmail': parentEmail,
      'preferredLanguage': preferredLanguage,
      'favoriteInterests': favoriteInterests.toList(),
      'coins': coins,
      'totalStars': totalStars,
      'claimedMissions': claimedMissions.toList(),
      'checkIns': checkIns.toList(),
      'wonderDays': wonderDays.toList(),
      'unlockedItems': unlockedItems.toList(),
      'pausedContent': pausedContent.toList(),
      'pointsByDay': pointsByDay,
      'adminActivities': adminActivities.map((item) => item.toJson()).toList(),
      'learningModules': learningModules.map((item) => item.toJson()).toList(),
      'kidShorts': kidShorts.map((item) => item.toJson()).toList(),
      'shortClaps': shortClaps.toList(),
      'adminPin': adminPin,
      'slowVoice': slowVoice,
      'screenTimeLimit': screenTimeLimit,
      'dailyScreenMinutes': _dailyScreenMinutes,
      'usageDate': _usageDate,
    };
    final saved = await _preferences.setString(_storageKey, jsonEncode(data));
    if (!saved) throw StateError('Could not save Little Genius progress locally.');
    notifyListeners();
  }

  void _restore(Map<String, dynamic> data) {
    childName = data['childName'] as String? ?? childName;
    final storedAge = data['ageGroup'] as String?;
    if (storedAge != null && ageBands.contains(storedAge)) ageGroup = storedAge;
    childAge = data['childAge'] as int? ?? childAge;
    avatarId = data['avatarId'] as String? ?? avatarId;
    themeId = data['themeId'] as String? ?? themeId;
    parentName = data['parentName'] as String? ?? parentName;
    parentEmail = data['parentEmail'] as String? ?? parentEmail;
    preferredLanguage =
        data['preferredLanguage'] as String? ?? preferredLanguage;
    favoriteInterests.addAll(
      (data['favoriteInterests'] as List<dynamic>? ?? const []).cast<String>(),
    );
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
    adminActivities.addAll(
      (data['adminActivities'] as List<dynamic>? ?? const [])
          .map((item) => AdminActivity.fromJson(item as Map<String, dynamic>)),
    );
    learningModules.addAll(
      (data['learningModules'] as List<dynamic>? ?? const [])
          .map((item) => LearningModule.fromJson(item as Map<String, dynamic>)),
    );
    final savedShorts = data['kidShorts'] as List<dynamic>?;
    if (savedShorts != null) {
      kidShorts
        ..clear()
        ..addAll(savedShorts
            .map((item) => KidShort.fromJson(item as Map<String, dynamic>)));
    }
    shortClaps.addAll(
      (data['shortClaps'] as List<dynamic>? ?? const []).cast<String>(),
    );
    final savedPin = data['adminPin'] as String?;
    if (savedPin != null && RegExp(r'^\d{4}$').hasMatch(savedPin)) {
      adminPin = savedPin;
    }
    slowVoice = data['slowVoice'] as bool? ?? slowVoice;
    final savedLimit = data['screenTimeLimit'] as String?;
    if (savedLimit != null &&
        const {'Off', '15m', '30m', '45m', '60m'}.contains(savedLimit)) {
      screenTimeLimit = savedLimit;
    }
    _dailyScreenMinutes = data['dailyScreenMinutes'] as int? ?? 0;
    _usageDate = data['usageDate'] as String? ?? '';
  }

  static String _dateKey(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

  static String _ageBandFor(int age) => switch (age) {
        <= 3 => '2-3',
        4 => '3-4',
        5 => '4-5',
        _ => '5-6',
      };
}
