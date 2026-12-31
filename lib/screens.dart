import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'app_state.dart';
import 'content.dart';
import 'kid_widgets.dart';
import 'learning_content.dart';
import 'learning_screens.dart';

class LittleGeniusApp extends StatefulWidget {
  const LittleGeniusApp({super.key, required this.state});

  final AppState state;

  @override
  State<LittleGeniusApp> createState() => _LittleGeniusAppState();
}

class _LittleGeniusAppState extends State<LittleGeniusApp> {
  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: widget.state,
        builder: (context, _) => MaterialApp(
          title: 'Little Genius',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            scaffoldBackgroundColor: pageColorFor(widget.state),
            colorScheme: ColorScheme.fromSeed(
              seedColor: ForestColors.leaf,
              primary: ForestColors.leaf,
              secondary: ForestColors.coral,
              surface: ForestColors.cream,
            ),
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.transparent,
              foregroundColor: ForestColors.ink,
              centerTitle: false,
              titleTextStyle: TextStyle(
                color: ForestColors.ink,
                fontSize: 21,
                fontWeight: FontWeight.w900,
              ),
            ),
            textTheme: const TextTheme(
              headlineMedium: TextStyle(
                color: ForestColors.ink,
                fontWeight: FontWeight.w900,
              ),
              titleLarge: TextStyle(
                color: ForestColors.ink,
                fontWeight: FontWeight.w900,
              ),
              bodyLarge: TextStyle(color: ForestColors.ink),
            ),
          ),
          home: WelcomeScreen(state: widget.state),
        ),
      );
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width > 760;
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFBDEED2), Color(0xFFFFF0BE), Color(0xFFFFD8C8)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 850),
                child: Column(
                  children: [
                    const Text('🦉', style: TextStyle(fontSize: 112)),
                    const SizedBox(height: 4),
                    Text(
                      'Little Genius',
                      style: TextStyle(
                        fontSize: wide ? 54 : 42,
                        fontWeight: FontWeight.w900,
                        color: ForestColors.leaf,
                        letterSpacing: -1,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Big discoveries for little explorers',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 19, color: ForestColors.ink),
                    ),
                    const SizedBox(height: 30),
                    PlayfulButton(
                      label: 'Let’s explore!',
                      icon: Icons.explore_rounded,
                      color: ForestColors.coral,
                      height: 66,
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => RoleSelectScreen(state: state),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'A gentle, screen-light forest adventure for ages 2–6',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: ForestColors.ink, fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class RoleSelectScreen extends StatelessWidget {
  const RoleSelectScreen({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Who is exploring today?')),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const SectionHeading(
                  'Choose your forest path',
                  subtitle: 'Grown-up spaces are protected with a parent check.',
                  emoji: '🌿',
                ),
                _RoleCard(
                  emoji: state.avatarEmoji,
                  title: 'Child explorer',
                  subtitle: 'Stories, missions, discoveries, and rewards',
                  color: ForestColors.coral,
                  onTap: () => Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => KidShell(state: state)),
                  ),
                ),
                const SizedBox(height: 14),
                _RoleCard(
                  emoji: '👨‍👩‍👧',
                  title: 'Parent area',
                  subtitle: 'Choose an age group and manage the profile',
                  color: ForestColors.sky,
                  onTap: () => _openGrownUp(
                    context,
                    state,
                    ParentSettingsScreen(state: state),
                  ),
                ),
                const SizedBox(height: 14),
                _RoleCard(
                  emoji: '🧑‍💻',
                  title: 'Admin panel',
                  subtitle: 'Manage local learning content',
                  color: ForestColors.lilac,
                  onTap: () => _openAdmin(context, state),
                ),
              ],
            ),
          ),
        ),
      );

  Future<void> _openGrownUp(
    BuildContext context,
    AppState state,
    Widget screen,
  ) async {
    if (!await ParentGate.show(context) || !context.mounted) return;
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  Future<void> _openAdmin(BuildContext context, AppState state) async {
    if (!await ParentGate.show(context) || !context.mounted) return;
    final result = await showDialog<_AdminPinResult>(
          context: context,
          barrierDismissible: false,
          builder: (_) => _AdminPinDialog(pin: state.adminPin),
        ) ??
        _AdminPinResult.cancelled;
    if (result != _AdminPinResult.unlocked || !context.mounted) {
      if (result == _AdminPinResult.incorrect && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Incorrect Admin PIN.')),
        );
      }
      return;
    }
    await Navigator.push<void>(
      context,
      MaterialPageRoute(builder: (_) => AdminDemoScreen(state: state)),
    );
  }
}

enum _AdminPinResult { cancelled, incorrect, unlocked }

class _AdminPinDialog extends StatefulWidget {
  const _AdminPinDialog({required this.pin});

  final String pin;

  @override
  State<_AdminPinDialog> createState() => _AdminPinDialogState();
}

class _AdminPinDialogState extends State<_AdminPinDialog> {
  final controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        title: const Text('Admin PIN'),
        content: TextField(
          controller: controller,
          autofocus: true,
          keyboardType: TextInputType.number,
          maxLength: 4,
          obscureText: true,
          decoration: const InputDecoration(labelText: 'Enter 4-digit PIN'),
        ),
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.pop(context, _AdminPinResult.cancelled),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(
              context,
              controller.text == widget.pin
                  ? _AdminPinResult.unlocked
                  : _AdminPinResult.incorrect,
            ),
            child: const Text('Unlock'),
          ),
        ],
      );
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  final String emoji;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => KidCard(
        color: Colors.white,
        onTap: onTap,
        child: Row(
          children: [
            CircleAvatar(
              radius: 32,
              backgroundColor: color.withValues(alpha: .28),
              child: Text(emoji, style: const TextStyle(fontSize: 34)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 4),
                  Text(subtitle, style: const TextStyle(color: ForestColors.ink)),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded, color: ForestColors.leaf),
          ],
        ),
      );
}

class KidShell extends StatefulWidget {
  const KidShell({super.key, required this.state});

  final AppState state;

  @override
  State<KidShell> createState() => _KidShellState();
}

class _KidShellState extends State<KidShell> {
  int index = 0;
  bool gateOpen = false;

  @override
  Widget build(BuildContext context) {
    final pages = [
      ForestHome(
        state: widget.state,
        openShorts: _openShorts,
        openAvatar: _openAvatar,
        openDiy: () => setState(() => index = 1),
        openLearning: _openLearning,
        openSpeakLearn: _openSpeakLearn,
      ),
      DiyScreen(state: widget.state),
      RewardsScreen(state: widget.state),
    ];
    const labels = ['Forest', 'Make', 'Rewards'];
    const icons = [Icons.forest_rounded, Icons.handyman_rounded, Icons.stars_rounded];
    return PopScope<void>(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) unawaited(_exitToRoleSelect());
      },
      child: AnimatedBuilder(
        animation: widget.state,
        builder: (context, _) => Scaffold(
          appBar: AppBar(
            title: Row(
              children: [
                Text(widget.state.avatarEmoji, style: const TextStyle(fontSize: 28)),
                const SizedBox(width: 8),
                Text('Hi, ${widget.state.childName}!'),
              ],
            ),
            actions: [
              Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: ForestColors.lemon,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Text('🪙'),
                    const SizedBox(width: 4),
                    Text('${widget.state.coins}', style: const TextStyle(fontWeight: FontWeight.w900)),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Parent controls',
                onPressed: _openParentSettings,
                icon: const Icon(Icons.lock_outline_rounded),
              ),
            ],
          ),
          body: IndexedStack(index: index, children: pages),
          bottomNavigationBar: NavigationBar(
            selectedIndex: index,
            onDestinationSelected: (value) => setState(() => index = value),
            destinations: List.generate(
              labels.length,
              (i) => NavigationDestination(
                icon: Icon(icons[i]),
                label: labels[i],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openShorts() async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(builder: (_) => ShortsScreen(state: widget.state)),
    );
  }

  Future<void> _openAvatar() async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(builder: (_) => AvatarScreen(state: widget.state)),
    );
  }

  Future<void> _openLearning() async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(builder: (_) => LearningHubScreen(state: widget.state)),
    );
  }

  Future<void> _openSpeakLearn() async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(builder: (_) => SpeakLearnScreen(state: widget.state)),
    );
  }

  Future<void> _openParentSettings() async {
    if (!await ParentGate.show(context) || !mounted) return;
    await Navigator.push<void>(
      context,
      MaterialPageRoute(builder: (_) => ParentSettingsScreen(state: widget.state)),
    );
  }

  Future<void> _exitToRoleSelect() async {
    if (gateOpen) return;
    gateOpen = true;
    final allowed = await ParentGate.show(context);
    if (mounted && allowed) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => RoleSelectScreen(state: widget.state)),
        (_) => false,
      );
    }
    gateOpen = false;
  }
}

class ForestHome extends StatelessWidget {
  const ForestHome({
    super.key,
    required this.state,
    required this.openShorts,
    required this.openAvatar,
    required this.openDiy,
    required this.openLearning,
    required this.openSpeakLearn,
  });

  final AppState state;
  final VoidCallback openShorts;
  final VoidCallback openAvatar;
  final VoidCallback openDiy;
  final VoidCallback openLearning;
  final VoidCallback openSpeakLearn;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: state,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 26),
          children: [
            KidCard(
              padding: const EdgeInsets.all(22),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Welcome to the forest, ${state.childName}!',
                            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Colors.white)),
                        const SizedBox(height: 8),
                        Text('${ageLabel(state.ageGroup)} · ${state.currentStreak} day star streak',
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
                        const SizedBox(height: 18),
                        PlayfulButton(
                          label: 'Pick my character',
                          icon: Icons.face_retouching_natural_rounded,
                          color: ForestColors.lemon,
                          textColor: ForestColors.ink,
                          height: 48,
                          onPressed: openAvatar,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(state.avatarEmoji, style: const TextStyle(fontSize: 70)),
                ],
              ),
            ),
            const SizedBox(height: 18),
            KidCard(
              color: const Color(0xFFFFD6E0),
              onTap: openSpeakLearn,
              child: Row(
                children: [
                  const Text('🗣️', style: TextStyle(fontSize: 44)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Speak & Learn / बोलना सीखें',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                        const SizedBox(height: 3),
                        Text(state.ageGroup == '2-3' || state.ageGroup == '3-4'
                            ? 'Say your first family words together'
                            : 'Practice magic words and kind manners'),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios_rounded, size: 18),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const SectionHeading('Choose an adventure', subtitle: 'Little activities, lots of happy discoveries.', emoji: '🗺️'),
            Row(
              children: [
                Expanded(
                  child: _AdventureTile(
                    key: const ValueKey('kids-shorts-tile'),
                    emoji: '📱',
                    title: 'Kids Shorts',
                    subtitle: 'Tiny stories & sounds',
                    color: ForestColors.lilac,
                    onTap: openShorts,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _AdventureTile(
                    emoji: '🔎',
                    title: 'DIY Missions',
                    subtitle: '${state.missions.length} to explore',
                    color: ForestColors.mint,
                    onTap: openDiy,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _AdventureTile(
              emoji: '🌱',
              title: 'Learning Garden',
              subtitle: 'Letters, words, games & stories',
              color: const Color(0xFFFFE6BE),
              onTap: openLearning,
            ),
            const SizedBox(height: 22),
            _DailyWonderCard(state: state),
            const SizedBox(height: 18),
            _WeeklyChallengeCard(state: state),
            const SizedBox(height: 18),
            KidCard(
              color: const Color(0xFFFFE6BE),
              child: Row(
                children: [
                  const Text('🧸', style: TextStyle(fontSize: 42)),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text('A grown-up can help you choose your age, name, and safe play settings.',
                        style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                  IconButton(
                    tooltip: 'Parent settings',
                    onPressed: () async {
                      if (!await ParentGate.show(context) || !context.mounted) return;
                      await Navigator.push<void>(
                        context,
                        MaterialPageRoute(builder: (_) => ParentSettingsScreen(state: state)),
                      );
                    },
                    icon: const Icon(Icons.lock_outline),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
}

class _AdventureTile extends StatelessWidget {
  const _AdventureTile({
    super.key,
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  final String emoji;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => KidCard(
        color: color,
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 38)),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900, color: ForestColors.ink)),
            const SizedBox(height: 3),
            Text(subtitle, style: const TextStyle(fontSize: 12, color: ForestColors.ink)),
          ],
        ),
      );
}

class _DailyWonderCard extends StatefulWidget {
  const _DailyWonderCard({required this.state});

  final AppState state;

  @override
  State<_DailyWonderCard> createState() => _DailyWonderCardState();
}

class _DailyWonderCardState extends State<_DailyWonderCard> {
  bool showFact = false;

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final today = DateTime.now();
    final wonderIndex = today.difference(DateTime(today.year)).inDays % dailyWonders.length;
    final wonder = dailyWonders[wonderIndex];
    return KidCard(
      color: const Color(0xFFFFF1C7),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading('Today’s tiny wonder', subtitle: 'Tap the word to hear it and discover a fun fact.', emoji: '💡'),
          Row(
            children: [
              Text(wonder.emoji, style: const TextStyle(fontSize: 52)),
              const SizedBox(width: 12),
              Expanded(
                child: InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () {
                    final spelling = wonder.word.split('').join(' … ');
                    unawaited(state.speak('${wonder.word.split('').join(' ')}. $spelling.'));
                    setState(() => showFact = true);
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Text(wonder.word, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, decoration: TextDecoration.underline)),
                  ),
                ),
              ),
              IconButton(
                tooltip: 'Speak discovery',
                onPressed: () {
                  final fact = wonder.factForAge[state.ageGroup]!;
                  unawaited(state.speak('${wonder.word.split('').join(' ')}. $fact'));
                  setState(() => showFact = true);
                },
                icon: const Icon(Icons.volume_up_rounded),
              ),
            ],
          ),
          AnimatedCrossFade(
            firstChild: const SizedBox(width: double.infinity),
            secondChild: Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(
                wonder.factForAge[state.ageGroup]!,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
            ),
            crossFadeState: showFact ? CrossFadeState.showSecond : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 260),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Text('⭐ ${state.totalStars} discovery stars', style: const TextStyle(fontWeight: FontWeight.w800)),
              const Spacer(),
              PlayfulButton(
                label: state.discoveredWonderToday ? 'Star earned!' : 'I learned it!',
                icon: Icons.auto_awesome,
                color: ForestColors.coral,
                height: 46,
                onPressed: state.discoveredWonderToday
                    ? null
                    : () async {
                      unawaited(state.speak('You discovered ${wonder.word}! What a wonderful explorer!'));
                        await state.discoverWonderToday();
                        if (!context.mounted) return;
                        await showCelebration(context, title: 'Wonder-full!', message: 'You found today’s tiny wonder!', reward: '⭐');
                      },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _WeeklyChallengeCard extends StatelessWidget {
  const _WeeklyChallengeCard({required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final checkedIn = state.checkedInToday;
    final progress = math.min(state.thisWeekCheckIns, 5) / 5;
    return KidCard(
      color: const Color(0xFFE9E0FF),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading('Weekly forest challenge', subtitle: 'Try a little something on five days this week.', emoji: '🏆'),
          Row(
            children: [
              const Text('🌱', style: TextStyle(fontSize: 40)),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${state.thisWeekCheckIns.clamp(0, 5)} of 5 day check-ins',
                        style: const TextStyle(fontWeight: FontWeight.w900)),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: progress,
                      minHeight: 10,
                      borderRadius: BorderRadius.circular(20),
                      color: ForestColors.leaf,
                      backgroundColor: Colors.white,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              PlayfulButton(
                label: checkedIn ? 'Done today' : 'Check in',
                icon: checkedIn ? Icons.check_circle : Icons.add_task,
                color: ForestColors.lilac,
                textColor: ForestColors.ink,
                height: 48,
                onPressed: checkedIn
                    ? null
                    : () async {
                      unawaited(state.speak('A new leaf for your weekly challenge!'));
                        await state.checkInToday();
                        if (!context.mounted) return;
                        await showCelebration(context, title: 'You showed up!', message: 'A new leaf for your weekly challenge. You earned forest coins!', reward: '🍃');
                      },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class DiyScreen extends StatelessWidget {
  const DiyScreen({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: state,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(18),
          children: [
            KidCard(
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Mission Maker', style: TextStyle(fontSize: 25, color: Colors.white, fontWeight: FontWeight.w900)),
                        SizedBox(height: 5),
                        Text('Explore your home with a grown-up nearby.', style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),
                  const Text('🔎', style: TextStyle(fontSize: 48)),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const SectionHeading(
              'Make, play & discover',
              subtitle: 'Hands-on projects with a grown-up nearby.',
              emoji: '🎨',
            ),
            ...(state.ageGroup == '2-3' || state.ageGroup == '3-4'
                    ? toyActivitiesByAge[state.ageGroup]!
                    : paperCraftsByAge[state.ageGroup]!)
                .map(
              (project) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: KidCard(
                  color: project.craft ? const Color(0xFFE9E0FF) : const Color(0xFFDFF4FF),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => GuidedDiyScreen(state: state, project: project),
                    ),
                  ),
                  child: Row(
                    children: [
                      Text(project.emoji, style: const TextStyle(fontSize: 35)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(project.title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                            Text(project.hindiTitle, style: const TextStyle(color: ForestColors.leaf, fontWeight: FontWeight.w700)),
                            Text(project.craft ? '4 visual craft steps' : '4 guided toy-play steps'),
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios_rounded, size: 18),
                    ],
                  ),
                ),
              ),
            ),
            ...state.adminActivities
                .where((item) =>
                    item.module == 'DIY Tasks' &&
                    item.age == state.ageGroup &&
                    item.visible)
                .map(
              (activity) {
                final diySteps = activity.steps.isEmpty
                    ? [
                        DiyStepData(
                          activity.narration.isEmpty
                              ? activity.title
                              : activity.narration,
                          activity.hindiTitle,
                          '',
                        ),
                      ]
                    : activity.steps
                        .map((step) =>
                            DiyStepData(step, activity.hindiTitle, ''))
                        .toList();
                final project = DiyProject(
                  activity.id,
                  activity.title,
                  activity.hindiTitle,
                  activity.emoji,
                  diySteps,
                );
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: KidCard(
                    color: const Color(0xFFDFF4FF),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            GuidedDiyScreen(state: state, project: project),
                      ),
                    ),
                    child: Row(
                      children: [
                        Text(activity.emoji,
                            style: const TextStyle(fontSize: 35)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(activity.title,
                              style: const TextStyle(
                                  fontWeight: FontWeight.w900, fontSize: 16)),
                        ),
                        const Icon(Icons.arrow_forward_ios_rounded, size: 18),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            SectionHeading('Missions for ages ${state.ageGroup}', subtitle: 'Safe, screen-free adventures around your home.', emoji: '🏠'),
            ...state.missions.map(
              (mission) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: KidCard(
                  color: Colors.white,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => MissionDetailScreen(state: state, mission: mission)),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: ForestColors.peach,
                        child: Text(mission.emoji, style: const TextStyle(fontSize: 28)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(mission.title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                            const SizedBox(height: 3),
                            Text(mission.pack == null ? 'A tiny home adventure' : 'Bonus pack mission',
                                style: const TextStyle(color: ForestColors.ink)),
                          ],
                        ),
                      ),
                      if (state.claimedToday(mission))
                        const Icon(Icons.check_circle, color: ForestColors.leaf)
                      else
                        const Icon(Icons.arrow_forward_ios_rounded, size: 18),
                    ],
                  ),
                ),
              ),
            ),
            KidCard(
              color: const Color(0xFFFFE6BE),
              child: const Text('Grown-up note: stay together, use only large safe objects, and never reach near the stove, medicines, cleaning products, or sharp tools.',
                  style: TextStyle(fontWeight: FontWeight.w700)),
            ),
          ],
        ),
      );
}

class MissionDetailScreen extends StatefulWidget {
  const MissionDetailScreen({super.key, required this.state, required this.mission});

  final AppState state;
  final Mission mission;

  @override
  State<MissionDetailScreen> createState() => _MissionDetailScreenState();
}

class _MissionDetailScreenState extends State<MissionDetailScreen> {
  static const _startingSeconds = 60;
  int secondsLeft = _startingSeconds;
  int encouragementIndex = 0;
  Timer? timer;
  static const _encouragements = [
    'You’re doing great—look carefully!',
    'Take your time, little explorer.',
    'Your grown-up is your adventure buddy!',
    'Every try is a brilliant discovery!',
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(widget.state.speak(widget.mission.instruction));
    });
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (secondsLeft == 0) {
        timer?.cancel();
        return;
      }
      setState(() {
        secondsLeft--;
        if (secondsLeft % 15 == 0) {
          encouragementIndex = (encouragementIndex + 1) % _encouragements.length;
        }
      });
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    unawaited(widget.state.stopSpeaking());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Your mission')),
        body: AnimatedBuilder(
          animation: widget.state,
          builder: (context, _) => Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 620),
                child: Column(
                  children: [
                    Text(widget.mission.emoji, style: const TextStyle(fontSize: 92)),
                    const SizedBox(height: 10),
                    Text(widget.mission.title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: ForestColors.ink)),
                    const SizedBox(height: 18),
                    KidCard(
                      color: Colors.white,
                      child: Column(
                        children: [
                          Text(widget.mission.instruction, textAlign: TextAlign.center, style: const TextStyle(fontSize: 18, height: 1.4)),
                          const SizedBox(height: 12),
                          IconButton.filledTonal(
                            tooltip: 'Hear the instruction again',
                            onPressed: () => unawaited(widget.state.speak(widget.mission.instruction)),
                            icon: const Icon(Icons.volume_up_rounded),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(secondsLeft == 0 ? 'No rush—keep exploring!' : 'Adventure timer · ${secondsLeft ~/ 60}:${(secondsLeft % 60).toString().padLeft(2, '0')}',
                        style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 17)),
                    const SizedBox(height: 8),
                    Text(_encouragements[encouragementIndex], textAlign: TextAlign.center, style: const TextStyle(color: ForestColors.leaf, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 24),
                    PlayfulButton(
                      label: widget.state.claimedToday(widget.mission) ? 'Already found today!' : 'I Found It!',
                      icon: Icons.auto_awesome,
                      color: ForestColors.coral,
                      height: 64,
                      onPressed: widget.state.claimedToday(widget.mission)
                          ? null
                          : () async {
                              final awarded = await widget.state.completeMission(widget.mission);
                              if (!context.mounted) return;
                              if (awarded) {
                                unawaited(widget.state.speak('Wonderful work! You found it and earned ten coins!'));
                                await showCelebration(context, title: 'Mission complete!', message: 'You earned 10 forest coins!', reward: '🪙');
                              }
                              if (context.mounted) Navigator.pop(context);
                            },
                    ),
                    const SizedBox(height: 12),
                    const Text('Do this mission with your grown-up. You can stop whenever you like.',
                        textAlign: TextAlign.center, style: TextStyle(fontSize: 13)),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
}

class ShortsScreen extends StatefulWidget {
  const ShortsScreen({super.key, required this.state});

  final AppState state;

  @override
  State<ShortsScreen> createState() => _ShortsScreenState();
}

class _ShortsScreenState extends State<ShortsScreen> {
  late final PageController controller = PageController();
  int page = 0;
  bool leaving = false;

  List<ShortStory> get stories => widget.state.storiesForAge(widget.state.ageGroup);

  @override
  void dispose() {
    controller.dispose();
    unawaited(widget.state.stopSpeaking());
    super.dispose();
  }

  Future<void> _exit() async {
    if (leaving) return;
    leaving = true;
    final allowed = await ParentGate.show(context);
    if (allowed && mounted) {
      await widget.state.stopSpeaking();
      if (mounted) Navigator.pop(context);
    }
    leaving = false;
  }

  @override
  Widget build(BuildContext context) => PopScope<void>(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) unawaited(_exit());
        },
        child: AnimatedBuilder(
          animation: widget.state,
          builder: (context, _) => Scaffold(
            body: Stack(
              children: [
                PageView.builder(
                  controller: controller,
                  scrollDirection: Axis.vertical,
                  itemCount: stories.isEmpty ? 1 : stories.length,
                  onPageChanged: (value) async {
                    await widget.state.stopSpeaking();
                    if (mounted) setState(() => page = value);
                  },
                  itemBuilder: (context, index) => stories.isEmpty
                      ? const _NoShortsCard()
                      : _ShortCard(
                          key: ValueKey('${widget.state.ageGroup}-$index'),
                          state: widget.state,
                          story: stories[index],
                          index: index,
                          count: stories.length,
                          onNext: () => controller.nextPage(
                            duration: const Duration(milliseconds: 360),
                            curve: Curves.easeOutCubic,
                          ),
                        ),
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    child: Row(
                      children: [
                        _GlassIconButton(
                          icon: Icons.lock_outline,
                          label: 'Grown-up exit',
                          onTap: _exit,
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: .84),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(stories.isEmpty
                              ? '${ageLabel(widget.state.ageGroup)} · no stories'
                              : '${ageLabel(widget.state.ageGroup)} · ${page + 1}/${stories.length}',
                              style: const TextStyle(fontWeight: FontWeight.w900)),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  right: 12,
                  top: MediaQuery.sizeOf(context).height * .43,
                  child: Column(
                    children: [
                      _GlassIconButton(
                        icon: Icons.volume_up_rounded,
                        label: 'Speak page',
                        onTap: stories.isEmpty
                            ? () => ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Ask a grown-up to add a story for this age group.')),
                                )
                            : () => unawaited(widget.state.speak(stories[page].narration)),
                      ),
                      const SizedBox(height: 12),
                      _GlassIconButton(
                        icon: Icons.skip_next_rounded,
                        label: 'Next story',
                        onTap: () {
                          if (stories.isNotEmpty && page + 1 < stories.length) {
                            unawaited(controller.nextPage(
                              duration: const Duration(milliseconds: 360),
                              curve: Curves.easeOutCubic,
                            ));
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
}

class _ShortCard extends StatefulWidget {
  const _ShortCard({
    super.key,
    required this.state,
    required this.story,
    required this.index,
    required this.count,
    required this.onNext,
  });

  final AppState state;
  final ShortStory story;
  final int index;
  final int count;
  final VoidCallback onNext;

  @override
  State<_ShortCard> createState() => _ShortCardState();
}

class _ShortCardState extends State<_ShortCard> with SingleTickerProviderStateMixin {
  late final AnimationController floatController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1900),
  )..forward();
  bool playing = false;

  @override
  void dispose() {
    floatController.dispose();
    super.dispose();
  }

  Future<void> _play() async {
    if (playing) {
      await widget.state.stopSpeaking();
      if (mounted) setState(() => playing = false);
      return;
    }
    setState(() => playing = true);
    await widget.state.speak(widget.story.narration);
    if (mounted) setState(() => playing = false);
  }

  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: widget.story.colors,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 72, 72, 28),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 620),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                      decoration: BoxDecoration(color: Colors.white.withValues(alpha: .75), borderRadius: BorderRadius.circular(18)),
                      child: Text('${widget.story.tag} · ages ${widget.state.ageGroup}',
                          style: const TextStyle(fontWeight: FontWeight.w900)),
                    ),
                    const SizedBox(height: 22),
                    AnimatedBuilder(
                      animation: floatController,
                      builder: (context, child) => Transform.translate(
                        offset: Offset(0, math.sin(floatController.value * math.pi) * -10),
                        child: child,
                      ),
                      child: Container(
                        width: 218,
                        height: 218,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: .78),
                          shape: BoxShape.circle,
                          boxShadow: const [
                            BoxShadow(color: Color(0x333C4560), blurRadius: 22, offset: Offset(0, 10)),
                          ],
                        ),
                        alignment: Alignment.center,
                        child: Text(widget.story.emoji, style: const TextStyle(fontSize: 112)),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(widget.story.title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: ForestColors.ink)),
                    const SizedBox(height: 14),
                    ...widget.story.lines.map(
                      (line) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: () => unawaited(widget.state.speak(line)),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: .65),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(line, textAlign: TextAlign.center, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    PlayfulButton(
                      label: playing ? 'Pause story' : 'Play story',
                      icon: playing ? Icons.pause_rounded : Icons.play_arrow_rounded,
                      color: ForestColors.leaf,
                      height: 60,
                      onPressed: _play,
                    ),
                    const SizedBox(height: 12),
                    Text(widget.story.question, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w800)),
                    const SizedBox(height: 14),
                    PlayfulButton(
                      label: widget.index + 1 == widget.count ? 'Play again' : 'Next little story',
                      icon: Icons.arrow_downward_rounded,
                      color: ForestColors.coral,
                      height: 52,
                      onPressed: widget.index + 1 == widget.count
                          ? () => unawaited(widget.state.speak(widget.story.narration))
                          : widget.onNext,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
}

class _NoShortsCard extends StatelessWidget {
  const _NoShortsCard();

  @override
  Widget build(BuildContext context) => Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFB7C7F7), Color(0xFFE4C8FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: const Center(
          child: Padding(
            padding: EdgeInsets.all(28),
            child: Text(
              'No stories are ready right now. Ask a grown-up to check the story garden.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
            ),
          ),
        ),
      );
}

class _GlassIconButton extends StatelessWidget {
  const _GlassIconButton({required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Tooltip(
        message: label,
        child: Material(
          color: Colors.white.withValues(alpha: .85),
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(13),
              child: Icon(icon, color: ForestColors.ink, size: 25),
            ),
          ),
        ),
      );
}

class RewardsScreen extends StatelessWidget {
    const RewardsScreen({super.key, required this.state});

    final AppState state;

    @override
    Widget build(BuildContext context) => AnimatedBuilder(
          animation: state,
          builder: (context, _) => ListView(
            padding: const EdgeInsets.all(18),
            children: [
              KidCard(
                child: Row(
                  children: [
                    const Text('🪙', style: TextStyle(fontSize: 44)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${state.coins} forest coins', style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w900, color: Colors.white)),
                          Text('${state.thisWeekPoints} practice points this week', style: const TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                    const Text('🌟', style: TextStyle(fontSize: 38)),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              KidCard(
                color: const Color(0xFFFFE6BE),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionHeading('Forest friend board', subtitle: 'A playful age-group scorecard saved on this device.', emoji: '🏆'),
                    Text('${ageLabel(state.ageGroup)} · practice points',
                        style: const TextStyle(fontWeight: FontWeight.w900)),
                    const SizedBox(height: 8),
                    const Text('Storybook animal scores are pretend characters, not real children.',
                        style: TextStyle(fontSize: 12)),
                    const SizedBox(height: 10),
                    ..._boardEntries(state).asMap().entries.map((entry) {
                      final row = entry.value;
                      final rank = entry.key + 1;
                      return Container(
                        margin: const EdgeInsets.only(top: 7),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        decoration: BoxDecoration(
                          color: rank == 1 ? const Color(0xFFFFF1C7) : Colors.white.withValues(alpha: .75),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            Text(rank == 1 ? '👑' : '#$rank', style: const TextStyle(fontWeight: FontWeight.w900)),
                            const SizedBox(width: 10),
                            Text(row.$1, style: const TextStyle(fontSize: 25)),
                            const SizedBox(width: 10),
                            Expanded(child: Text(row.$2, style: const TextStyle(fontWeight: FontWeight.w800))),
                            Text('${row.$3} pts', style: const TextStyle(fontWeight: FontWeight.w900)),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              KidCard(
                color: const Color(0xFFE6DFFF),
                child: Row(
                  children: [
                    Text(state.owns('medal-weekly') ? '🏅' : '🎖️', style: const TextStyle(fontSize: 42)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Weekly kindness medal', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 17)),
                          Text(state.owns('medal-weekly')
                              ? 'Earned for showing up on five days this week!'
                              : '${state.thisWeekCheckIns.clamp(0, 5)}/5 day check-ins to earn it.'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const SectionHeading('Avatar clubhouse', subtitle: 'Choose a cartoon friend—no photos needed.', emoji: '🎨'),
              KidCard(
                color: Colors.white,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => AvatarScreen(state: state)),
                ),
                child: Row(
                  children: [
                    Text(state.avatarEmoji, style: const TextStyle(fontSize: 48)),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Pick or unlock a character', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 17)),
                          Text('Animals, heroes, and storybook friends'),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios_rounded),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const SectionHeading('Little forest shop', subtitle: 'Coins unlock avatars, mission packs, and color themes.', emoji: '🛍️'),
              ...storeItems.map((item) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _StoreItemCard(state: state, item: item),
                  )),
            ],
          ),
        );

    List<(String, String, int)> _boardEntries(AppState state) {
      final mascotScores = switch (state.ageGroup) {
        '2-3' => [('🐰', 'Milo Rabbit', 12), ('🦉', 'Gigi Owl', 8)],
        '3-4' => [('🦊', 'Pip Fox', 18), ('🐻', 'Bibi Bear', 11)],
        '4-5' => [('🦉', 'Gigi Owl', 22), ('🦌', 'Coco Deer', 14)],
        _ => [('🐻', 'Bibi Bear', 28), ('🐰', 'Milo Rabbit', 16)],
      };
      final rows = <(String, String, int)>[
        (state.avatarEmoji, '${state.childName} · you', state.thisWeekPoints),
        ...mascotScores,
      ];
      rows.sort((a, b) => b.$3.compareTo(a.$3));
      return rows;
    }
  }

  class _StoreItemCard extends StatelessWidget {
    const _StoreItemCard({required this.state, required this.item});

    final AppState state;
    final StoreItem item;

    @override
    Widget build(BuildContext context) {
      final owned = state.owns(item.id);
      final active = state.themeId == item.id ||
          (item.kind == 'avatar' && state.avatarId == item.id);
      final canAfford = state.coins >= item.price;
      return KidCard(
        color: Colors.white,
        child: Row(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundColor: item.color?.withValues(alpha: .35) ?? ForestColors.peach,
              child: Text(item.emoji, style: const TextStyle(fontSize: 25)),
            ),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title, style: const TextStyle(fontWeight: FontWeight.w900)),
                  Text(item.description, style: const TextStyle(fontSize: 12)),
                ],
              ),
            ),
            const SizedBox(width: 8),
            PlayfulButton(
              label: active ? 'Using' : owned ? _ownedAction : '${item.price} 🪙',
              color: owned ? ForestColors.mint : ForestColors.lilac,
              textColor: ForestColors.ink,
              height: 44,
              onPressed: active || (!owned && !canAfford)
                  ? null
                  : () => _activateOrBuy(context),
            ),
          ],
        ),
      );
    }

    String get _ownedAction => switch (item.kind) {
          'avatar' => 'Wear',
          'theme' => 'Use theme',
          _ => 'Ready',
        };

    Future<void> _activateOrBuy(BuildContext context) async {
      if (state.owns(item.id)) {
        if (item.kind == 'avatar') await state.chooseAvatar(item.id);
        if (item.kind == 'theme') await state.selectTheme(item.id);
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${item.title} is ready!')));
        return;
      }
      final purchased = await state.buy(item);
      if (!context.mounted) return;
      if (!purchased) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Keep exploring to earn a few more coins!')),
        );
        return;
      }
      if (item.kind == 'avatar') await state.chooseAvatar(item.id);
      if (!context.mounted) return;
      await showCelebration(context, title: 'Unlocked!', message: '${item.title} is yours!', reward: item.emoji);
    }
  }

  class AvatarScreen extends StatelessWidget {
    const AvatarScreen({super.key, required this.state});

    final AppState state;

    @override
    Widget build(BuildContext context) => Scaffold(
          appBar: AppBar(title: const Text('Choose your cartoon explorer')),
          body: AnimatedBuilder(
            animation: state,
            builder: (context, _) => ListView(
              padding: const EdgeInsets.all(18),
              children: [
                KidCard(
                  child: Row(
                    children: [
                      Text(state.avatarEmoji, style: const TextStyle(fontSize: 54)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text('${state.childName}’s forest face',
                            style: const TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.w900)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                const SectionHeading('Pick a character', subtitle: 'All characters are illustrations; no camera or photo upload.', emoji: '🧚'),
                ...[
                  const StoreItem(id: 'avatar-fox', title: 'Pip Fox', description: 'Your friendly forest guide.', emoji: '🦊', price: 0, kind: 'avatar'),
                  const StoreItem(id: 'avatar-rabbit', title: 'Milo Rabbit', description: 'A curious hopping explorer.', emoji: '🐰', price: 0, kind: 'avatar'),
                  ...storeItems.where((item) => item.kind == 'avatar'),
                ].map((item) => Padding(
                      padding: const EdgeInsets.only(bottom: 11),
                      child: _StoreItemCard(state: state, item: item),
                    )),
              ],
            ),
          ),
        );
  }

  class ParentSettingsScreen extends StatefulWidget {
    const ParentSettingsScreen({super.key, required this.state});

    final AppState state;

    @override
    State<ParentSettingsScreen> createState() => _ParentSettingsScreenState();
  }

  class _ParentSettingsScreenState extends State<ParentSettingsScreen> {
    late final TextEditingController nameController =
        TextEditingController(text: widget.state.childName);
    late String selectedAge = widget.state.ageGroup;
    late String selectedAvatar = widget.state.avatarId;

    @override
    void dispose() {
      nameController.dispose();
      super.dispose();
    }

    @override
    Widget build(BuildContext context) => Scaffold(
          appBar: AppBar(title: const Text('Parent forest settings')),
          body: AnimatedBuilder(
            animation: widget.state,
            builder: (context, _) => ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const SectionHeading('Explorer profile', subtitle: 'Choose the right age band to filter missions and Shorts.', emoji: '👨‍👩‍👧'),
                KidCard(
                  color: Colors.white,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextField(
                        controller: nameController,
                        decoration: const InputDecoration(labelText: 'Explorer nickname'),
                      ),
                      const SizedBox(height: 14),
                      const Text('Age group', style: TextStyle(fontWeight: FontWeight.w900)),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children: ageBands.map((age) => ChoiceChip(
                          label: Text('$age years'),
                          selected: selectedAge == age,
                          onSelected: (_) => setState(() => selectedAge = age),
                        )).toList(),
                      ),
                      const SizedBox(height: 14),
                      const Text('Cartoon avatar', style: TextStyle(fontWeight: FontWeight.w900)),
                      Wrap(
                        spacing: 6,
                        children: [
                          ('avatar-fox', '🦊'),
                          ('avatar-rabbit', '🐰'),
                          ('avatar-bear', '🐻'),
                          ('avatar-owl', '🦉'),
                          ('avatar-hero', '🦸'),
                          ('avatar-unicorn', '🦄'),
                        ].map((avatar) {
                          final owned = widget.state.owns(avatar.$1);
                          return ChoiceChip(
                            label: Text(owned ? avatar.$2 : '🔒 ${avatar.$2}'),
                            selected: selectedAvatar == avatar.$1,
                            onSelected: owned ? (_) => setState(() => selectedAvatar = avatar.$1) : null,
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 18),
                      PlayfulButton(
                        label: 'Save explorer profile',
                        icon: Icons.check_rounded,
                        color: ForestColors.leaf,
                        onPressed: () async {
                          await widget.state.setProfile(
                            name: nameController.text,
                            age: selectedAge,
                            avatar: selectedAvatar,
                          );
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Profile saved on this device.')),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                KidCard(
                  color: const Color(0xFFE8F5E9),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Toddler play controls',
                          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Slow voice for toddlers'),
                        subtitle: const Text('Use a gentler narration speed.'),
                        value: widget.state.slowVoice,
                        onChanged: (value) =>
                            widget.state.setParentControls(slowVoice: value),
                      ),
                      const Text('Daily screen-time limit',
                          style: TextStyle(fontWeight: FontWeight.w800)),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children: ['15m', '30m', 'Off']
                            .map((limit) => ChoiceChip(
                                  label: Text(limit),
                                  selected: widget.state.screenTimeLimit == limit,
                                  onSelected: (_) => widget.state
                                      .setParentControls(screenTimeLimit: limit),
                                ))
                            .toList(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                KidCard(
                  color: const Color(0xFFE5F0FF),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Family privacy', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
                      SizedBox(height: 7),
                      Text('Progress, selected age, coins, avatars, and themes stay in local app preferences. The family board shows only storybook characters and this explorer on this device.'),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                const Text('Daily play goal: keep activities short, take breaks, and explore together offline.',
                    style: TextStyle(color: ForestColors.ink)),
              ],
            ),
          ),
        );
  }

  class AdminDemoScreen extends StatefulWidget {
    const AdminDemoScreen({super.key, required this.state});

    final AppState state;

    @override
    State<AdminDemoScreen> createState() => _AdminDemoScreenState();
  }

  class _AdminDemoScreenState extends State<AdminDemoScreen> {
    late String selectedAge = widget.state.ageGroup;
    static const modules = [
      'Shorts',
      'DIY Tasks',
      'Speak & Learn',
      'Daily Discovery Cards',
      'Hindi/English Flashcards',
      'Stories',
      'Quizzes',
      'Weekly Challenges',
      'More Learning',
    ];

    Future<void> _editActivity({
      AdminActivity? activity,
      required String module,
    }) async {
      final result = await showDialog<AdminActivity>(
        context: context,
        builder: (context) => _ActivityEditor(
          activity: activity,
          initialModule: module,
          initialAge: selectedAge,
          moduleOptions: [
            ...modules.where((item) => item != 'More Learning'),
            ...widget.state.learningModules.map((item) => item.id),
          ],
        ),
      );
      if (result != null) await widget.state.saveAdminActivity(result);
    }

    Future<void> _createModule({LearningModule? existing}) async {
      final result = await showDialog<LearningModule>(
        context: context,
        builder: (context) => _ModuleEditor(
          module: existing,
          age: selectedAge,
        ),
      );
      if (result != null) await widget.state.saveLearningModule(result);
    }

    Future<void> _adminSettings() async {
      await showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        builder: (context) => SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.password_rounded),
                title: const Text('Change Admin PIN'),
                onTap: () {
                  Navigator.pop(context);
                  unawaited(_changePin());
                },
              ),
              ListTile(
                leading: const Icon(Icons.backup_rounded),
                title: const Text('Export / Import Data (JSON)'),
                onTap: () {
                  Navigator.pop(context);
                  unawaited(_backupRestore());
                },
              ),
            ],
          ),
        ),
      );
    }

    Future<void> _changePin() async {
      final newPin = await showDialog<String>(
        context: context,
        builder: (_) => _ChangeAdminPinDialog(currentPin: widget.state.adminPin),
      );
      if (newPin != null) await widget.state.setAdminPin(newPin);
      if (!mounted) return;
      if (newPin != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Admin PIN updated.')),
        );
      }
    }

    Future<void> _backupRestore() async {
      final action = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Admin data backup'),
          content: const Text(
              'Export creates a copyable JSON backup. Import replaces Admin activities, modules, and parent controls on this device.'),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context, null),
                child: const Text('Cancel')),
            OutlinedButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Import')),
            FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Export')),
          ],
        ),
      );
      if (action == null || !mounted) return;
      if (action) {
        final json = widget.state.exportAdminData();
        await showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Export JSON backup'),
            content: SizedBox(
              width: 520,
              child: SingleChildScrollView(
                child: SelectableText(json),
              ),
            ),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Done')),
            ],
          ),
        );
      } else {
        final raw = await showDialog<String>(
          context: context,
          builder: (_) => const _BackupImportDialog(),
        );
        if (raw == null || !mounted) return;
        try {
          await widget.state.importAdminData(raw);
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Admin data restored.')),
            );
          }
        } on FormatException catch (error) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(error.message)),
            );
          }
        }
      }
    }

    @override
    Widget build(BuildContext context) => AnimatedBuilder(
          animation: widget.state,
          builder: (context, _) => DefaultTabController(
            key: ValueKey(widget.state.learningModules.length),
            length: modules.length,
            child: Builder(
              builder: (context) => Scaffold(
                appBar: AppBar(
                  title: const Text('Admin · content library'),
                  actions: [
                    IconButton(
                      tooltip: 'Admin settings',
                      onPressed: _adminSettings,
                      icon: const Icon(Icons.settings_outlined),
                    ),
                  ],
                  bottom: TabBar(
                    isScrollable: true,
                    tabs: modules.map((item) => Tab(text: item)).toList(),
                  ),
                ),
                body: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
                      child: Wrap(
                        spacing: 8,
                        children: ageBands
                            .map((age) => ChoiceChip(
                                  label: Text('$age years'),
                                  selected: selectedAge == age,
                                  onSelected: (_) =>
                                      setState(() => selectedAge = age),
                                ))
                            .toList(),
                      ),
                    ),
                    Expanded(
                      child: TabBarView(
                        children: modules
                            .map((module) => _buildModuleTab(module))
                            .toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );

    Widget _buildModuleTab(String module) {
      if (module == 'More Learning') {
        return ListView(
          padding: const EdgeInsets.all(18),
          children: [
            const SectionHeading(
              'More Learning / नए फीचर्स',
              subtitle: 'Create and manage custom learning categories.',
              emoji: '✨',
            ),
            PlayfulButton(
              label: 'Create New Feature / Module',
              icon: Icons.add_circle_outline,
              color: ForestColors.leaf,
              onPressed: () => _createModule(),
            ),
            const SizedBox(height: 12),
            ...widget.state.learningModules.map((module) => KidCard(
                  color: Colors.white,
                  child: Column(
                    children: [
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Text(module.emoji,
                            style: const TextStyle(fontSize: 32)),
                        title: Text(module.title),
                        subtitle: Text(
                            '${module.hindiTitle} · ${module.age} years'),
                        trailing: Switch(
                          value: module.visible,
                          onChanged: (visible) => widget.state.saveLearningModule(
                            LearningModule(
                              id: module.id,
                              title: module.title,
                              hindiTitle: module.hindiTitle,
                              age: module.age,
                              emoji: module.emoji,
                              colorValue: module.colorValue,
                              visible: visible,
                            ),
                          ),
                        ),
                        onTap: () => _createModule(existing: module),
                      ),
                      Row(
                        children: [
                          TextButton.icon(
                            onPressed: () =>
                                _editActivity(module: module.id),
                            icon: const Icon(Icons.add),
                            label: const Text('Add lesson'),
                          ),
                          const Spacer(),
                          IconButton(
                            tooltip: 'Delete module',
                            onPressed: () async {
                              final confirmed = await showDialog<bool>(
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      title: const Text('Delete this module?'),
                                      content: const Text(
                                          'Its custom lessons will also be deleted.'),
                                      actions: [
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(context, false),
                                          child: const Text('Cancel'),
                                        ),
                                        FilledButton(
                                          onPressed: () =>
                                              Navigator.pop(context, true),
                                          child: const Text('Delete'),
                                        ),
                                      ],
                                    ),
                                  ) ??
                                  false;
                              if (confirmed) {
                                await widget.state.deleteLearningModule(module.id);
                              }
                            },
                            icon: const Icon(Icons.delete_outline),
                          ),
                        ],
                      ),
                    ],
                  ),
                )),
          ],
        );
      }
      final items = widget.state.adminActivities
          .where((item) => item.module == module && item.age == selectedAge)
          .toList();
      final legacyMissions = module == 'Weekly Challenges'
          ? <Mission>[...missionsByAge[selectedAge]!]
          : <Mission>[];
      return ListView(
        padding: const EdgeInsets.all(18),
        children: [
          SectionHeading(
            module,
            subtitle:
                'Add, edit, preview, and hide custom ${module.toLowerCase()} for ${ageLabel(selectedAge)}.',
            emoji: '🧑‍💻',
          ),
          PlayfulButton(
            label: 'Add New Activity',
            icon: Icons.add_rounded,
            color: ForestColors.leaf,
            onPressed: () => _editActivity(module: module),
          ),
          if (module == 'Shorts') ...[
            const SizedBox(height: 12),
            const SectionHeading('Bundled Shorts', emoji: '📱'),
            ...shortStories[selectedAge]!.map((story) => KidCard(
                  color: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  child: SwitchListTile(
                    secondary:
                        Text(story.emoji, style: const TextStyle(fontSize: 28)),
                    title: Text(story.title,
                        style: const TextStyle(fontWeight: FontWeight.w800)),
                    subtitle: Text('${ageLabel(selectedAge)} · ${story.tag}'),
                    value: widget.state.shortIsActive(selectedAge, story),
                    onChanged: (_) =>
                        widget.state.toggleShort(selectedAge, story),
                  ),
                )),
          ],
          if (legacyMissions.isNotEmpty) ...[
            const SizedBox(height: 12),
            const SectionHeading('Bundled home missions', emoji: '🔎'),
            ...legacyMissions.map((mission) => KidCard(
                  color: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  child: SwitchListTile(
                    secondary: Text(mission.emoji,
                        style: const TextStyle(fontSize: 28)),
                    title: Text(mission.title),
                    value: widget.state.missionIsActive(selectedAge, mission),
                    onChanged: (_) =>
                        widget.state.toggleMission(selectedAge, mission),
                  ),
                )),
          ],
          const SizedBox(height: 12),
          if (items.isEmpty)
            const KidCard(
              color: Colors.white,
              child: Text('No custom activities yet. Add one to get started.'),
            ),
          ...items.map((item) => KidCard(
                color: Colors.white,
                child: Column(
                  children: [
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Text(item.emoji,
                          style: const TextStyle(fontSize: 30)),
                      title: Text(item.title),
                      subtitle: Text(
                          '${item.hindiTitle} · ${item.steps.length} steps'),
                      trailing: Switch(
                        value: item.visible,
                        onChanged: (visible) =>
                            widget.state.setActivityVisibility(item.id, visible),
                      ),
                      onTap: () => _editActivity(
                        activity: item,
                        module: module,
                      ),
                    ),
                    Row(
                      children: [
                        TextButton.icon(
                          onPressed: () => unawaited(widget.state.speak(
                              item.narration.isEmpty
                                  ? item.title
                                  : item.narration)),
                          icon: const Icon(Icons.play_arrow_rounded),
                          label: const Text('Preview as Kid'),
                        ),
                        const Spacer(),
                        IconButton(
                          tooltip: 'Edit activity',
                          onPressed: () => _editActivity(
                            activity: item,
                            module: module,
                          ),
                          icon: const Icon(Icons.edit_outlined),
                        ),
                        IconButton(
                          tooltip: 'Delete activity',
                          onPressed: () async {
                            final confirmed = await showDialog<bool>(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                    title: const Text('Delete this activity?'),
                                    content: Text('“${item.title}” will be removed.'),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(context, false),
                                        child: const Text('Cancel'),
                                      ),
                                      FilledButton(
                                        onPressed: () =>
                                            Navigator.pop(context, true),
                                        child: const Text('Delete'),
                                      ),
                                    ],
                                  ),
                                ) ??
                                false;
                            if (confirmed) {
                              await widget.state.deleteAdminActivity(item.id);
                            }
                          },
                          icon: const Icon(Icons.delete_outline),
                        ),
                      ],
                    ),
                  ],
                ),
              )),
        ],
      );
    }
  }

  class _ActivityEditor extends StatefulWidget {
    const _ActivityEditor({
      required this.activity,
      required this.initialModule,
      required this.initialAge,
      required this.moduleOptions,
    });

    final AdminActivity? activity;
    final String initialModule;
    final String initialAge;
    final List<String> moduleOptions;

    @override
    State<_ActivityEditor> createState() => _ActivityEditorState();
  }

  class _ActivityEditorState extends State<_ActivityEditor> {
    late final title = TextEditingController(text: widget.activity?.title ?? '');
    late final hindi = TextEditingController(text: widget.activity?.hindiTitle ?? '');
    late final narration =
        TextEditingController(text: widget.activity?.narration ?? '');
    late final steps = TextEditingController(
        text: widget.activity?.steps.join('\n') ?? '');
    late final emoji = TextEditingController(text: widget.activity?.emoji ?? '🌟');
    late String module =
        widget.activity?.module ?? widget.initialModule;
    late String age = widget.activity?.age ?? widget.initialAge;

    @override
    void dispose() {
      title.dispose();
      hindi.dispose();
      narration.dispose();
      steps.dispose();
      emoji.dispose();
      super.dispose();
    }

    @override
    Widget build(BuildContext context) => AlertDialog(
          title: Text(widget.activity == null ? 'Add activity' : 'Edit activity'),
          content: SizedBox(
            width: 520,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DropdownButtonFormField<String>(
                    initialValue: module,
                    decoration: const InputDecoration(labelText: 'Module'),
                    items: widget.moduleOptions
                        .map((item) => DropdownMenuItem(
                              value: item,
                              child: Text(item),
                            ))
                        .toList(),
                    onChanged: (value) =>
                        setState(() => module = value ?? module),
                  ),
                  DropdownButtonFormField<String>(
                    initialValue: age,
                    decoration: const InputDecoration(labelText: 'Age group'),
                    items: ageBands
                        .map((item) => DropdownMenuItem(
                              value: item,
                              child: Text('$item years'),
                            ))
                        .toList(),
                    onChanged: (value) => setState(() => age = value ?? age),
                  ),
                  TextField(
                    controller: title,
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(labelText: 'Title in English'),
                  ),
                  TextField(
                    controller: hindi,
                    decoration: const InputDecoration(labelText: 'Title in Hindi'),
                  ),
                  TextField(
                    controller: emoji,
                    decoration: const InputDecoration(
                        labelText: 'Activity icon / visual (emoji)'),
                  ),
                  TextField(
                    controller: narration,
                    minLines: 2,
                    maxLines: 4,
                    decoration:
                        const InputDecoration(labelText: 'Voice narration'),
                  ),
                  TextField(
                    controller: steps,
                    minLines: 3,
                    maxLines: 8,
                    decoration: const InputDecoration(
                        labelText: 'Step-by-step instructions (one per line)'),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel')),
            FilledButton(
              onPressed: title.text.trim().isEmpty
                  ? null
                  : () => Navigator.pop(
                        context,
                        AdminActivity(
                          id: widget.activity?.id ??
                              'activity-${DateTime.now().microsecondsSinceEpoch}',
                          module: module,
                          age: age,
                          title: title.text.trim(),
                          hindiTitle: hindi.text.trim(),
                          narration: narration.text.trim(),
                          steps: steps.text
                              .split('\n')
                              .map((item) => item.trim())
                              .where((item) => item.isNotEmpty)
                              .toList(),
                          emoji: emoji.text.trim().isEmpty
                              ? '🌟'
                              : emoji.text.trim(),
                          visible: widget.activity?.visible ?? true,
                        ),
                      ),
              child: const Text('Save'),
            ),
          ],
        );
  }

  class _ModuleEditor extends StatefulWidget {
    const _ModuleEditor({required this.module, required this.age});

    final LearningModule? module;
    final String age;

    @override
    State<_ModuleEditor> createState() => _ModuleEditorState();
  }

  class _ModuleEditorState extends State<_ModuleEditor> {
    late final title = TextEditingController(text: widget.module?.title ?? '');
    late final hindi =
        TextEditingController(text: widget.module?.hindiTitle ?? '');
    late final emoji = TextEditingController(text: widget.module?.emoji ?? '✨');
    late String age = widget.module?.age ?? widget.age;
    late int color = widget.module?.colorValue ?? 0xFFFFE6BE;
    static const colors = [
      0xFFFFE6BE,
      0xFFDFF4FF,
      0xFFE9E0FF,
      0xFFDFF2D8,
      0xFFFFD6E0,
      0xFFFFF1C7,
    ];

    @override
    void dispose() {
      title.dispose();
      hindi.dispose();
      emoji.dispose();
      super.dispose();
    }

    @override
    Widget build(BuildContext context) => AlertDialog(
          title: Text(widget.module == null ? 'Create learning module' : 'Edit module'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                    controller: title,
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(
                        labelText: 'Module title in English')),
                TextField(
                    controller: hindi,
                    decoration:
                        const InputDecoration(labelText: 'Module title in Hindi')),
                TextField(
                    controller: emoji,
                    decoration:
                        const InputDecoration(labelText: 'Module icon / emoji')),
                DropdownButtonFormField<String>(
                  initialValue: age,
                  decoration:
                      const InputDecoration(labelText: 'Target age group'),
                  items: [
                    ...ageBands.map((item) => DropdownMenuItem(
                          value: item,
                          child: Text('$item years'),
                        )),
                    const DropdownMenuItem(value: 'all', child: Text('All ages')),
                  ],
                  onChanged: (value) => setState(() => age = value ?? age),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: colors
                      .map((value) => InkWell(
                            onTap: () => setState(() => color = value),
                            child: CircleAvatar(
                              backgroundColor: Color(value),
                              child: color == value
                                  ? const Icon(Icons.check)
                                  : null,
                            ),
                          ))
                      .toList(),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel')),
            FilledButton(
              onPressed: title.text.trim().isEmpty
                  ? null
                  : () => Navigator.pop(
                        context,
                        LearningModule(
                          id: widget.module?.id ??
                              'module-${DateTime.now().microsecondsSinceEpoch}',
                          title: title.text.trim(),
                          hindiTitle: hindi.text.trim(),
                          age: age,
                          emoji: emoji.text.trim().isEmpty
                              ? '✨'
                              : emoji.text.trim(),
                          colorValue: color,
                          visible: widget.module?.visible ?? true,
                        ),
                      ),
              child: const Text('Save'),
            ),
          ],
        );
  }

  class _ChangeAdminPinDialog extends StatefulWidget {
    const _ChangeAdminPinDialog({required this.currentPin});

    final String currentPin;

    @override
    State<_ChangeAdminPinDialog> createState() => _ChangeAdminPinDialogState();
  }

  class _ChangeAdminPinDialogState extends State<_ChangeAdminPinDialog> {
    final current = TextEditingController();
    final next = TextEditingController();
    String? error;

    @override
    void dispose() {
      current.dispose();
      next.dispose();
      super.dispose();
    }

    @override
    Widget build(BuildContext context) => AlertDialog(
          title: const Text('Change Admin PIN'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: current,
                obscureText: true,
                keyboardType: TextInputType.number,
                maxLength: 4,
                decoration: const InputDecoration(labelText: 'Current PIN'),
              ),
              TextField(
                controller: next,
                obscureText: true,
                keyboardType: TextInputType.number,
                maxLength: 4,
                decoration: const InputDecoration(labelText: 'New 4-digit PIN'),
              ),
              if (error != null)
                Text(error!, style: const TextStyle(color: Colors.red)),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                if (current.text != widget.currentPin ||
                    !RegExp(r'^\d{4}$').hasMatch(next.text)) {
                  setState(() => error =
                      'Enter the current PIN and a new 4-digit PIN.');
                  return;
                }
                Navigator.pop(context, next.text);
              },
              child: const Text('Save PIN'),
            ),
          ],
        );
  }

  class _BackupImportDialog extends StatefulWidget {
    const _BackupImportDialog();

    @override
    State<_BackupImportDialog> createState() => _BackupImportDialogState();
  }

  class _BackupImportDialogState extends State<_BackupImportDialog> {
    final controller = TextEditingController();

    @override
    void dispose() {
      controller.dispose();
      super.dispose();
    }

    @override
    Widget build(BuildContext context) => AlertDialog(
          title: const Text('Import JSON backup'),
          content: TextField(
            controller: controller,
            minLines: 5,
            maxLines: 10,
            decoration:
                const InputDecoration(hintText: 'Paste a Little Genius backup'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () =>
                  Navigator.pop(context, controller.text.trim()),
              child: const Text('Restore'),
            ),
          ],
        );
  }

