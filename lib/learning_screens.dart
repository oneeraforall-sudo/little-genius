import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'app_state.dart';
import 'content.dart';
import 'kid_widgets.dart';
import 'learning_content.dart';

class LearningHubScreen extends StatelessWidget {
  const LearningHubScreen({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(18),
        children: [
          KidCard(
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Learning Garden',
                    style: TextStyle(fontSize: 26, color: Colors.white, fontWeight: FontWeight.w900),
                  ),
                ),
                Text('🌱', style: const TextStyle(fontSize: 48)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SectionHeading(
            'Little lessons for ${ageLabel(state.ageGroup)}',
            subtitle: 'Every activity changes with your selected age.',
            emoji: '🎨',
          ),
          _HubTile(
            title: 'Flashcards & Phonics',
            subtitle: 'Hindi + English words and sounds',
            emoji: '🔤',
            color: ForestColors.sky,
            onTap: () => _push(context, FlashcardScreen(state: state)),
          ),
          _HubTile(
            title: 'Trace Letters',
            subtitle: 'A–Z, Hindi vowels and consonants',
            emoji: '✍️',
            color: ForestColors.peach,
            onTap: () => _push(context, TracingScreen(state: state)),
          ),
          _HubTile(
            title: 'Word Builder',
            subtitle: 'Put the letters in the right order',
            emoji: '🧩',
            color: ForestColors.mint,
            onTap: () => _push(context, WordBuilderScreen(state: state)),
          ),
          _HubTile(
            title: 'Bubble Pop',
            subtitle: 'Listen, look, and pop the answer',
            emoji: '🫧',
            color: ForestColors.lilac,
            onTap: () => _push(context, BubbleGameScreen(state: state)),
          ),
          _HubTile(
            title: 'Line Matching',
            subtitle: 'Connect sounds, shapes, and friends',
            emoji: '🔗',
            color: const Color(0xFFFFE6BE),
            onTap: () => _push(context, MatchGameScreen(state: state)),
          ),
          _HubTile(
            title: 'Panchatantra Storybook',
            subtitle: '12 illustrated stories with read-aloud',
            emoji: '📚',
            color: const Color(0xFFE9E0FF),
            onTap: () => _push(context, MoralStoriesScreen(state: state)),
          ),
          _HubTile(
            title: 'Daily Discovery Garden',
            subtitle: '12 age-friendly wonder cards',
            emoji: '💡',
            color: const Color(0xFFFFF1C7),
            onTap: () => _push(context, DiscoveryGalleryScreen(state: state)),
          ),
          _HubTile(
            title: 'Speak & Learn / बोलना सीखें',
            subtitle: 'First words or magic manners for your age',
            emoji: '🗣️',
            color: const Color(0xFFFFD6E0),
            onTap: () => _push(context, SpeakLearnScreen(state: state)),
          ),
          if (state.learningModules.any(
            (module) =>
                module.visible &&
                (module.age == state.ageGroup || module.age == 'all'),
          )) ...[
            const SizedBox(height: 10),
            const SectionHeading(
              'More Learning / नए फीचर्स',
              subtitle: 'More activities made by your grown-up.',
              emoji: '✨',
            ),
            ...state.learningModules
                .where((module) =>
                    module.visible &&
                    (module.age == state.ageGroup || module.age == 'all'))
                .map((module) => _HubTile(
                      title: module.title,
                      subtitle: module.hindiTitle,
                      emoji: module.emoji,
                      color: Color(module.colorValue),
                      onTap: () => Navigator.push<void>(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              _CustomModuleScreen(state: state, module: module),
                        ),
                      ),
                    )),
          ],
          ..._customActivityTiles(context),
        ],
      );

  void _push(BuildContext context, Widget page) {
    Navigator.push<void>(context, MaterialPageRoute(builder: (_) => page));
  }

  List<Widget> _customActivityTiles(BuildContext context) {
    final moduleIds = state.learningModules.map((module) => module.id).toSet();
    final categories = state.adminActivities
        .where((item) =>
            item.visible &&
            item.age == state.ageGroup &&
            !moduleIds.contains(item.module))
        .map((item) => item.module)
        .toSet();
    final hasVisibleModule = state.learningModules.any((module) =>
        module.visible &&
        (module.age == state.ageGroup || module.age == 'all'));
    return [
      if (categories.isNotEmpty && !hasVisibleModule) ...[
        const SizedBox(height: 10),
        const SectionHeading(
          'More Learning / नए फीचर्स',
          subtitle: 'More activities made by your grown-up.',
          emoji: '✨',
        ),
      ],
      for (final category in categories)
        _HubTile(
          title: category,
          subtitle: state.adminActivities
              .firstWhere((item) =>
                  item.module == category &&
                  item.visible &&
                  item.age == state.ageGroup)
              .title,
          emoji: state.adminActivities
              .firstWhere((item) =>
                  item.module == category &&
                  item.visible &&
                  item.age == state.ageGroup)
              .emoji,
          color: const Color(0xFFFFE6BE),
          onTap: () => Navigator.push<void>(
            context,
            MaterialPageRoute(
              builder: (_) => _CustomActivitiesScreen(
                state: state,
                moduleName: category,
              ),
            ),
          ),
        ),
    ];
  }
}

class _CustomActivitiesScreen extends StatelessWidget {
  const _CustomActivitiesScreen({
    required this.state,
    required this.moduleName,
  });

  final AppState state;
  final String moduleName;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: state,
        builder: (context, _) {
          final items = state.adminActivities
              .where((item) =>
                  item.module == moduleName &&
                  item.age == state.ageGroup &&
                  item.visible)
              .toList();
          return Scaffold(
            appBar: AppBar(title: Text(moduleName)),
            body: ListView(
              padding: const EdgeInsets.all(18),
              children: [
                ...items.map((item) => KidCard(
                      color: Colors.white,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${item.emoji}  ${item.title}',
                              style: const TextStyle(
                                  fontSize: 19, fontWeight: FontWeight.w900)),
                          Text(item.hindiTitle),
                          if (item.narration.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Text(item.narration),
                            ),
                          for (var index = 0; index < item.steps.length; index++)
                            Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Text(
                                  'Step ${index + 1}: ${item.steps[index]}'),
                            ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: IconButton(
                              tooltip: 'Listen',
                              onPressed: () => unawaited(state.speak(
                                  item.narration.isEmpty
                                      ? item.title
                                      : item.narration)),
                              icon: const Icon(Icons.volume_up_rounded),
                            ),
                          ),
                        ],
                      ),
                    )),
              ],
            ),
          );
        },
      );
}

class _CustomModuleScreen extends StatelessWidget {
  const _CustomModuleScreen({required this.state, required this.module});

  final AppState state;
  final LearningModule module;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: state,
        builder: (context, _) {
          final activities = state.adminActivities
              .where((item) =>
                  item.module == module.id &&
                  item.visible &&
                  item.age == state.ageGroup)
              .toList();
          return Scaffold(
            appBar: AppBar(title: Text(module.title)),
            body: ListView(
              padding: const EdgeInsets.all(18),
              children: [
                SectionHeading(module.hindiTitle, emoji: module.emoji),
                if (activities.isEmpty)
                  const KidCard(
                    color: Colors.white,
                    child: Text('Ask your grown-up to add a lesson here.'),
                  ),
                ...activities.map((item) => KidCard(
                      color: Colors.white,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${item.emoji}  ${item.title}',
                              style: const TextStyle(
                                  fontSize: 19, fontWeight: FontWeight.w900)),
                          Text(item.hindiTitle),
                          if (item.narration.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Text(item.narration),
                            ),
                          for (var i = 0; i < item.steps.length; i++)
                            Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Text('${i + 1}. ${item.steps[i]}'),
                            ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: IconButton(
                              tooltip: 'Listen',
                              onPressed: () =>
                                  unawaited(state.speak(item.narration.isEmpty
                                      ? item.title
                                      : item.narration)),
                              icon: const Icon(Icons.volume_up_rounded),
                            ),
                          ),
                        ],
                      ),
                    )),
              ],
            ),
          );
        },
      );
}

class _HubTile extends StatelessWidget {
  const _HubTile({
    required this.title,
    required this.subtitle,
    required this.emoji,
    required this.color,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final String emoji;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 11),
        child: KidCard(
          color: color,
          onTap: onTap,
          child: Row(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 36)),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900)),
                    const SizedBox(height: 3),
                    Text(subtitle, style: const TextStyle(fontSize: 13)),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios_rounded, size: 18),
            ],
          ),
        ),
      );
}

class SpeakLearnScreen extends StatefulWidget {
  const SpeakLearnScreen({super.key, required this.state});

  final AppState state;

  @override
  State<SpeakLearnScreen> createState() => _SpeakLearnScreenState();
}

class _SpeakLearnScreenState extends State<SpeakLearnScreen> {
  int index = 0;
  int practiceCount = 0;
  bool clapping = false;
  bool correctAnswer = false;

  bool get toddlers => widget.state.ageGroup == '2-3' || widget.state.ageGroup == '3-4';

  Future<void> _sayWord(FirstWord word) async {
    setState(() {
      clapping = true;
      practiceCount++;
    });
    unawaited(widget.state.speakBilingual(
      '${word.english}. ${word.sentence}',
      '${word.hindi}।',
      romanHindi: word.english,
    ));
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (mounted) setState(() => clapping = false);
  }

  Future<void> _answer(MannersScenario scenario, bool isCorrect) async {
    setState(() => correctAnswer = isCorrect);
    final response = isCorrect
        ? 'Wonderful choice! ${scenario.correct}'
        : 'Let’s try a kind sentence. ${scenario.correct}';
    await widget.state.speakBilingual(response, scenario.hindi);
    if (!mounted) return;
    if (isCorrect) {
      setState(() => practiceCount++);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Kind words make everyone smile! 🌟')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final heading = toddlers ? 'My First Words / पहले शब्द' : 'Magic Words & Good Manners / अच्छी आदतें';
    return Scaffold(
      appBar: AppBar(title: const Text('Speak & Learn')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          KidCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(heading, style: const TextStyle(fontSize: 23, color: Colors.white, fontWeight: FontWeight.w900)),
                const SizedBox(height: 5),
                Text('${ageLabel(widget.state.ageGroup)} · tap a card to hear it again',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
              ],
            ),
          ),
          const SizedBox(height: 14),
          if (toddlers) _firstWordCard() else _mannersCard(),
          const SizedBox(height: 12),
          Text('Practice stars: $practiceCount ⭐',
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 17)),
        ],
      ),
    );
  }

  Widget _firstWordCard() {
    final word = firstWords[index % firstWords.length];
    return KidCard(
      color: const Color(0xFFFFE6BE),
      child: Column(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(22),
            onTap: () => _sayWord(word),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 260),
              transitionBuilder: (child, animation) =>
                  ScaleTransition(scale: CurvedAnimation(parent: animation, curve: Curves.elasticOut), child: child),
              child: Text(word.emoji, key: ValueKey(word.english), style: const TextStyle(fontSize: 86)),
            ),
          ),
          const SizedBox(height: 4),
          AnimatedContainer(
            duration: const Duration(milliseconds: 230),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 3),
            decoration: BoxDecoration(
              color: clapping ? ForestColors.lemon : Colors.transparent,
              borderRadius: BorderRadius.circular(14),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () => _sayWord(word),
              child: AnimatedScale(
                scale: clapping ? 1.12 : 1,
                duration: const Duration(milliseconds: 240),
                child: Text(word.english, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900)),
              ),
            ),
          ),
          Text(word.hindi, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          Text(clapping ? '👏👏 Yay, let’s say it together! ✨' : word.sentence,
              textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 16),
          PlayfulButton(
            label: 'Say it again!',
            icon: Icons.volume_up_rounded,
            color: ForestColors.coral,
            onPressed: () => _sayWord(word),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton.filledTonal(
                tooltip: 'Previous word',
                onPressed: () => setState(() => index = (index - 1 + firstWords.length) % firstWords.length),
                icon: const Icon(Icons.arrow_back_rounded),
              ),
              const SizedBox(width: 18),
              Text('${index + 1} / ${firstWords.length}', style: const TextStyle(fontWeight: FontWeight.w900)),
              const SizedBox(width: 18),
              IconButton.filledTonal(
                tooltip: 'Next word',
                onPressed: () => setState(() => index = (index + 1) % firstWords.length),
                icon: const Icon(Icons.arrow_forward_rounded),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _mannersCard() {
    final scenario = mannersScenarios[index % mannersScenarios.length];
    return KidCard(
      color: const Color(0xFFE9E0FF),
      child: Column(
        children: [
          Text(scenario.emoji, style: const TextStyle(fontSize: 72)),
          Text(scenario.title, textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
          const SizedBox(height: 10),
          Text(scenario.situation, textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text(scenario.hindi, textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 17, color: ForestColors.leaf, fontWeight: FontWeight.w800)),
          const SizedBox(height: 16),
          PlayfulButton(
            label: scenario.correct,
            icon: correctAnswer ? Icons.check_circle : Icons.touch_app_rounded,
            color: ForestColors.leaf,
            onPressed: () => _answer(scenario, true),
          ),
          const SizedBox(height: 10),
          PlayfulButton(
            label: scenario.other,
            color: ForestColors.coral,
            onPressed: () => _answer(scenario, false),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton.filledTonal(
                tooltip: 'Previous situation',
                onPressed: () => setState(() {
                  index = (index - 1 + mannersScenarios.length) % mannersScenarios.length;
                  correctAnswer = false;
                }),
                icon: const Icon(Icons.arrow_back_rounded),
              ),
              const SizedBox(width: 16),
              Text('${index + 1} / ${mannersScenarios.length}', style: const TextStyle(fontWeight: FontWeight.w900)),
              const SizedBox(width: 16),
              IconButton.filledTonal(
                tooltip: 'Next situation',
                onPressed: () => setState(() {
                  index = (index + 1) % mannersScenarios.length;
                  correctAnswer = false;
                }),
                icon: const Icon(Icons.arrow_forward_rounded),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class FlashcardScreen extends StatefulWidget {
  const FlashcardScreen({super.key, required this.state});

  final AppState state;

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> {
  late final PageController controller = PageController();
  List<BilingualCard> get cards => flashcardsByAge[widget.state.ageGroup]!;

  @override
  void dispose() {
    controller.dispose();
    unawaited(widget.state.stopSpeaking());
    super.dispose();
  }

  Future<void> _speak(BilingualCard card) => widget.state.speakBilingual(
        '${card.english}. ${card.englishSound}',
        '${card.hindi}. ${card.hindiSound}',
        romanHindi: card.romanHindi,
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Flashcards & Phonics')),
        body: PageView.builder(
          controller: controller,
          itemCount: cards.length,
          itemBuilder: (context, cardIndex) {
            final card = cards[cardIndex];
            return Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: KidCard(
                    color: const Color(0xFFDFF4FF),
                    child: Column(
                      children: [
                        Text('${ageLabel(widget.state.ageGroup)} · card ${cardIndex + 1} of ${cards.length}',
                            style: const TextStyle(fontWeight: FontWeight.w800)),
                        const SizedBox(height: 15),
                        Text(card.emoji, style: const TextStyle(fontSize: 92)),
                        InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: () => unawaited(_speak(card)),
                          child: Padding(
                            padding: const EdgeInsets.all(8),
                            child: Text(card.english, style: const TextStyle(fontSize: 33, fontWeight: FontWeight.w900)),
                          ),
                        ),
                        Text(card.hindi, style: const TextStyle(fontSize: 31, fontWeight: FontWeight.w800)),
                        const SizedBox(height: 12),
                        Text(card.englishSound, textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
                        Text(card.hindiSound, textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 19, color: ForestColors.leaf, fontWeight: FontWeight.w900)),
                        const SizedBox(height: 18),
                        PlayfulButton(
                          label: 'Hear both languages',
                          icon: Icons.volume_up_rounded,
                          color: ForestColors.leaf,
                          onPressed: () => unawaited(_speak(card)),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton.filledTonal(
                              onPressed: cardIndex == 0 ? null : () => controller.previousPage(
                                duration: const Duration(milliseconds: 260), curve: Curves.easeOut,
                              ),
                              icon: const Icon(Icons.arrow_back_rounded),
                            ),
                            const SizedBox(width: 24),
                            IconButton.filledTonal(
                              onPressed: cardIndex + 1 == cards.length ? null : () => controller.nextPage(
                                duration: const Duration(milliseconds: 260), curve: Curves.easeOut,
                              ),
                              icon: const Icon(Icons.arrow_forward_rounded),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      );
}

class TracingScreen extends StatefulWidget {
  const TracingScreen({super.key, required this.state});

  final AppState state;

  @override
  State<TracingScreen> createState() => _TracingScreenState();
}

class _TracingScreenState extends State<TracingScreen> {
  int index = 0;
  List<Offset> points = [];
  List<TraceCharacter> get characters => tracingForAge(widget.state.ageGroup);

  TraceCharacter get character => characters[index];

  Future<void> _readCharacter() => widget.state.speakBilingual(
        '${character.symbol}. ${character.example}. ${character.sound}',
        '${character.symbol} से ${character.exampleHindi}। ${character.sound}',
        romanHindi: character.romanHindi,
      );

  void _advance() async {
    await _readCharacter();
    if (!mounted) return;
    setState(() {
      index = (index + 1) % characters.length;
      points = [];
    });
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (mounted) await _readCharacter();
  }

  @override
  void dispose() {
    unawaited(widget.state.stopSpeaking());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Letter Tracing')),
        body: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            SectionHeading(
              'Trace with your finger',
              subtitle: '${ageLabel(widget.state.ageGroup)} · ${index + 1} of ${characters.length}',
              emoji: '✍️',
            ),
            KidCard(
              color: Colors.white,
              padding: EdgeInsets.zero,
              child: GestureDetector(
                onPanStart: (details) => setState(() => points = [details.localPosition]),
                onPanUpdate: (details) => setState(() => points = [...points, details.localPosition]),
                onPanEnd: (_) => setState(() => points = [...points, Offset.infinite]),
                child: SizedBox(
                  height: 300,
                  width: double.infinity,
                  child: CustomPaint(
                    painter: _TracePainter(character.symbol, points),
                    child: const Center(child: Text('Trace the pale letter with your finger')),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text('${character.example} · ${character.exampleHindi}',
                textAlign: TextAlign.center, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
            const SizedBox(height: 6),
            Text(character.sound, textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18, color: ForestColors.leaf, fontWeight: FontWeight.w800)),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                PlayfulButton(
                  label: 'Hear the sound',
                  icon: Icons.volume_up_rounded,
                  color: ForestColors.sky,
                  textColor: ForestColors.ink,
                  onPressed: () => unawaited(_readCharacter()),
                ),
                const SizedBox(width: 10),
                PlayfulButton(
                  label: 'Next letter',
                  icon: Icons.arrow_forward_rounded,
                  color: ForestColors.coral,
                  onPressed: _advance,
                ),
              ],
            ),
          ],
        ),
      );
}

class _TracePainter extends CustomPainter {
  const _TracePainter(this.symbol, this.points);

  final String symbol;
  final List<Offset> points;

  @override
  void paint(Canvas canvas, Size size) {
    final guide = TextPainter(
      text: TextSpan(
        text: symbol,
        style: TextStyle(
          fontSize: math.min(size.width * .58, 210).toDouble(),
          fontWeight: FontWeight.w900,
          foreground: Paint()..color = const Color(0xFFDCE4EC),
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: size.width);
    guide.paint(canvas, Offset((size.width - guide.width) / 2, (size.height - guide.height) / 2));
    final brush = Paint()
      ..color = ForestColors.coral
      ..strokeWidth = 9
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    var segment = Path();
    for (final point in points) {
      if (point == Offset.infinite) {
        canvas.drawPath(segment, brush);
        segment = Path();
      } else if (segment.getBounds().isEmpty) {
        segment.moveTo(point.dx, point.dy);
      } else {
        segment.lineTo(point.dx, point.dy);
      }
    }
    canvas.drawPath(segment, brush);
  }

  @override
  bool shouldRepaint(covariant _TracePainter oldDelegate) =>
      oldDelegate.symbol != symbol || oldDelegate.points != points;
}

class WordBuilderScreen extends StatefulWidget {
  const WordBuilderScreen({super.key, required this.state});

  final AppState state;

  @override
  State<WordBuilderScreen> createState() => _WordBuilderScreenState();
}

class _WordBuilderScreenState extends State<WordBuilderScreen> {
  int index = 0;
  final List<String> picked = [];
  final Set<int> usedChoices = {};
  List<WordPuzzle> get puzzles => wordPuzzlesByAge[widget.state.ageGroup]!;
  WordPuzzle get puzzle => puzzles[index];

  List<String> get letterChoices {
    final letters = puzzle.word.split('').reversed.toList();
    final distractors = <String>['A', 'E', 'I', 'O', 'U', 'R', 'T', 'S'];
    for (final letter in distractors) {
      if (letters.length >= puzzle.word.length + 2) break;
      if (!letters.contains(letter)) letters.add(letter);
    }
    return letters;
  }

  Future<void> _choose(String letter, int choiceIndex) async {
    final expected = puzzle.word[picked.length];
    if (letter != expected) {
      await widget.state.speak('Good try! Listen to the clue and look for the next sound.');
      return;
    }
    setState(() {
      picked.add(letter);
      usedChoices.add(choiceIndex);
    });
    if (picked.length == puzzle.word.length) {
      await widget.state.speakBilingual('You built ${puzzle.word}! Great spelling!', 'बहुत बढ़िया! तुमने ${puzzle.word} बनाया।');
      if (!mounted) return;
      await showCelebration(context, title: 'Word built!', message: '${puzzle.word} is ready!', reward: '🔤');
      if (!mounted) return;
      setState(() {
        index = (index + 1) % puzzles.length;
        picked.clear();
        usedChoices.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Word Builder')),
        body: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            SectionHeading(
              'Build the word',
              subtitle: '${ageLabel(widget.state.ageGroup)} · puzzle ${index + 1} of ${puzzles.length}',
              emoji: '🔤',
            ),
            KidCard(
              color: const Color(0xFFE9E0FF),
              child: Column(
                children: [
                  Text(puzzle.emoji, style: const TextStyle(fontSize: 68)),
                  const SizedBox(height: 8),
                  Text(puzzle.hint, textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 18),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 7,
                    children: List.generate(
                      puzzle.word.length,
                      (slot) => Container(
                        width: 43,
                        height: 50,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(13),
                          border: Border.all(color: ForestColors.leaf, width: 2),
                        ),
                        child: Text(slot < picked.length ? picked[slot] : '·',
                            style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w900)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 9,
              runSpacing: 9,
              children: letterChoices.asMap().entries.map((entry) => ActionChip(
                label: Text(entry.value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
                backgroundColor: ForestColors.lemon,
                onPressed: usedChoices.contains(entry.key) ? null : () => _choose(entry.value, entry.key),
              )).toList(),
            ),
            const SizedBox(height: 14),
            Center(
              child: PlayfulButton(
                label: 'Hear the clue',
                icon: Icons.volume_up_rounded,
                color: ForestColors.sky,
                textColor: ForestColors.ink,
                onPressed: () => unawaited(widget.state.speak('${puzzle.hint} Spell ${puzzle.word.split('').join(', ')}.')),
              ),
            ),
          ],
        ),
      );
}

class BubbleGameScreen extends StatefulWidget {
  const BubbleGameScreen({super.key, required this.state});

  final AppState state;

  @override
  State<BubbleGameScreen> createState() => _BubbleGameScreenState();
}

class _BubbleGameScreenState extends State<BubbleGameScreen> {
  int index = 0;
  bool popping = false;
  List<BubbleLevel> get levels => bubbleLevelsByAge[widget.state.ageGroup]!;
  BubbleLevel get level => levels[index];

  Future<void> _pop(String option) async {
    if (popping) return;
    if (option != level.target) {
      await widget.state.speak('Almost! Look again and choose the one that matches.');
      return;
    }
    setState(() => popping = true);
    await widget.state.speak('Pop! You found it. ${level.prompt}');
    final mission = Mission(
      id: 'bubble-${widget.state.ageGroup}-$index',
      title: 'Bubble pop ${index + 1}',
      instruction: level.prompt,
      emoji: level.emoji,
    );
    await widget.state.completeMission(mission);
    if (!mounted) return;
    await showCelebration(context, title: 'Bubble popped!', message: 'A bright new answer!', reward: '🫧');
    if (!mounted) return;
    setState(() {
      index = (index + 1) % levels.length;
      popping = false;
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Bubble Pop')),
        body: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            SectionHeading(
              'Find the right bubble',
              subtitle: '${ageLabel(widget.state.ageGroup)} · level ${index + 1} of ${levels.length}',
              emoji: '🫧',
            ),
            KidCard(
              color: const Color(0xFFDFF4FF),
              child: Column(
                children: [
                  Text(level.emoji, style: const TextStyle(fontSize: 58)),
                  const SizedBox(height: 8),
                  Text(level.prompt, textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 13,
              runSpacing: 13,
              children: level.options.map((option) => InkWell(
                customBorder: const CircleBorder(),
                onTap: () => _pop(option),
                child: AnimatedScale(
                  scale: popping && option == level.target ? .3 : 1,
                  duration: const Duration(milliseconds: 230),
                  child: CircleAvatar(
                    radius: 45,
                    backgroundColor: [ForestColors.sky, ForestColors.peach, ForestColors.mint, ForestColors.lilac][level.options.indexOf(option)],
                    child: Text(option, style: const TextStyle(fontSize: 33, fontWeight: FontWeight.w900)),
                  ),
                ),
              )).toList(),
            ),
            const SizedBox(height: 12),
            const Text('Tap the bubble that matches the clue.', textAlign: TextAlign.center),
          ],
        ),
      );
}

class MatchGameScreen extends StatefulWidget {
  const MatchGameScreen({super.key, required this.state});

  final AppState state;

  @override
  State<MatchGameScreen> createState() => _MatchGameScreenState();
}

class _MatchGameScreenState extends State<MatchGameScreen> {
  int index = 0;
  int? selectedLeft;
  final Set<int> matchedLeft = {};
  final Set<int> matchedRight = {};
  List<MatchLevel> get levels => matchLevelsByAge[widget.state.ageGroup]!;
  MatchLevel get level => levels[index];

  Future<void> _selectRight(int rightIndex) async {
    final left = selectedLeft;
    if (left == null || matchedRight.contains(rightIndex)) return;
    if (level.pairs[left] == rightIndex) {
      setState(() {
        matchedLeft.add(left);
        matchedRight.add(rightIndex);
        selectedLeft = null;
      });
      if (matchedLeft.length == level.left.length) {
        final mission = Mission(
          id: 'match-${widget.state.ageGroup}-$index',
          title: 'Match level ${index + 1}',
          instruction: level.prompt,
          emoji: '🔗',
        );
        await widget.state.completeMission(mission);
        if (!mounted) return;
        await showCelebration(context, title: 'All matched!', message: 'You made every connection!', reward: '🔗');
        if (!mounted) return;
        setState(() {
          index = (index + 1) % levels.length;
          selectedLeft = null;
          matchedLeft.clear();
          matchedRight.clear();
        });
      }
    } else {
      setState(() => selectedLeft = null);
      await widget.state.speak('Not quite. Try another match.');
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Line Matching')),
        body: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            SectionHeading(
              'Find each pair',
              subtitle: '${ageLabel(widget.state.ageGroup)} · level ${index + 1} of ${levels.length}',
              emoji: '🔗',
            ),
            KidCard(
              color: const Color(0xFFFFE6BE),
              child: Text(level.prompt, textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
            ),
            const SizedBox(height: 15),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: Column(
                  children: List.generate(level.left.length, (i) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _MatchChoice(
                      label: level.left[i],
                      selected: selectedLeft == i,
                      matched: matchedLeft.contains(i),
                      onTap: matchedLeft.contains(i) ? null : () => setState(() => selectedLeft = i),
                    ),
                  )),
                )),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6, vertical: 16),
                  child: Icon(Icons.compare_arrows_rounded, color: ForestColors.leaf, size: 32),
                ),
                Expanded(child: Column(
                  children: List.generate(level.right.length, (i) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _MatchChoice(
                      label: level.right[i],
                      selected: false,
                      matched: matchedRight.contains(i),
                      onTap: () => _selectRight(i),
                    ),
                  )),
                )),
              ],
            ),
          ],
        ),
      );
}

class _MatchChoice extends StatelessWidget {
  const _MatchChoice({
    required this.label,
    required this.selected,
    required this.matched,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool matched;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => SizedBox(
        width: double.infinity,
        child: OutlinedButton(
          style: OutlinedButton.styleFrom(
            backgroundColor: matched ? ForestColors.mint : selected ? ForestColors.lemon : Colors.white,
            minimumSize: const Size.fromHeight(58),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          ),
          onPressed: onTap,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(label, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: ForestColors.ink)),
          ),
        ),
      );
}

class MoralStoriesScreen extends StatefulWidget {
  const MoralStoriesScreen({super.key, required this.state});

  final AppState state;

  @override
  State<MoralStoriesScreen> createState() => _MoralStoriesScreenState();
}

class _MoralStoriesScreenState extends State<MoralStoriesScreen> {
  int storyIndex = 0;
  int pageIndex = 0;
  List<MoralStory> get stories => moralStoriesByAge[widget.state.ageGroup]!;
  MoralStory get story => stories[storyIndex];
  MoralStoryPage get page => story.pages[pageIndex];

  Future<void> _readPage() => widget.state.speakBilingual(
        page.english,
        page.hindi,
        romanHindi: page.romanHindi,
      );

  @override
  void dispose() {
    unawaited(widget.state.stopSpeaking());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Panchatantra Storybook')),
        body: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            KidCard(
              child: Column(
                children: [
                  Text('${ageLabel(widget.state.ageGroup)} · story ${storyIndex + 1} of ${stories.length}',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 7),
                  Text(story.title, textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.w900)),
                ],
              ),
            ),
            const SizedBox(height: 12),
            KidCard(
              color: const Color(0xFFE9E0FF),
              child: Column(
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: Text(page.emoji, key: ValueKey('$storyIndex-$pageIndex'), style: const TextStyle(fontSize: 80)),
                  ),
                  const SizedBox(height: 10),
                  Text('Page ${pageIndex + 1} of ${story.pages.length}',
                      style: const TextStyle(fontWeight: FontWeight.w900)),
                  const SizedBox(height: 9),
                  InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () => unawaited(_readPage()),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text(page.english, textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w800)),
                    ),
                  ),
                  Text(page.hindi, textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 18, color: ForestColors.leaf, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 12),
                  PlayfulButton(
                    label: 'Read this page aloud',
                    icon: Icons.volume_up_rounded,
                    color: ForestColors.leaf,
                    onPressed: () => unawaited(_readPage()),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 8,
                    children: [
                      OutlinedButton.icon(
                        onPressed: pageIndex == 0
                            ? null
                            : () => setState(() => pageIndex--),
                        icon: const Icon(Icons.arrow_back),
                        label: const Text('Back'),
                      ),
                      FilledButton.icon(
                        onPressed: () => setState(() {
                          if (pageIndex + 1 < story.pages.length) {
                            pageIndex++;
                          } else {
                            storyIndex = (storyIndex + 1) % stories.length;
                            pageIndex = 0;
                          }
                        }),
                        icon: const Icon(Icons.arrow_forward),
                        label: Text(pageIndex + 1 == story.pages.length ? 'Next story' : 'Next page'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            KidCard(
              color: const Color(0xFFFFF1C7),
              child: Column(
                children: [
                  const Text('The little lesson', style: TextStyle(fontWeight: FontWeight.w900)),
                  const SizedBox(height: 4),
                  Text(story.moral, textAlign: TextAlign.center),
                  Text(story.moralHindi, textAlign: TextAlign.center,
                      style: const TextStyle(color: ForestColors.leaf, fontWeight: FontWeight.w700)),
                ],
              ),
            ),
          ],
        ),
      );
}

class DiscoveryGalleryScreen extends StatelessWidget {
  const DiscoveryGalleryScreen({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Daily Discovery Garden')),
        body: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            SectionHeading(
              'Wonder cards for ${ageLabel(state.ageGroup)}',
              subtitle: 'Tap a word to hear it spelled and learn a little fact.',
              emoji: '💡',
            ),
            ...dailyWonders.map((wonder) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: KidCard(
                color: const Color(0xFFFFF1C7),
                onTap: () => unawaited(state.speak(
                  '${wonder.word.split('').join(' … ')}. ${wonder.factForAge[state.ageGroup]}',
                )),
                child: Row(
                  children: [
                    Text(wonder.emoji, style: const TextStyle(fontSize: 42)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(wonder.word, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                          const SizedBox(height: 4),
                          Text(wonder.factForAge[state.ageGroup]!),
                        ],
                      ),
                    ),
                    const Icon(Icons.volume_up_rounded),
                  ],
                ),
              ),
            )),
          ],
        ),
      );
}

class GuidedDiyScreen extends StatefulWidget {
  const GuidedDiyScreen({super.key, required this.state, required this.project});

  final AppState state;
  final DiyProject project;

  @override
  State<GuidedDiyScreen> createState() => _GuidedDiyScreenState();
}

class _GuidedDiyScreenState extends State<GuidedDiyScreen> {
  late final PageController controller = PageController();
  int stepIndex = 0;
  bool completing = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(_speakStep(0));
    });
  }

  Future<void> _speakStep(int index) {
    final item = widget.project.steps[index];
    if (item.hindi.isEmpty) {
      return widget.state.speak('Step ${index + 1}. ${item.english}');
    }
    return widget.state.speakBilingual(
      'Step ${index + 1}. ${item.english}',
      'चरण ${index + 1}। ${item.hindi}',
      romanHindi: item.romanHindi,
    );
  }

  @override
  void dispose() {
    controller.dispose();
    unawaited(widget.state.stopSpeaking());
    super.dispose();
  }

  Future<void> _finish() async {
    if (completing) return;
    completing = true;
    final mission = Mission(
      id: 'guided-${widget.state.ageGroup}-${widget.project.id}',
      title: widget.project.title,
      instruction: widget.project.steps.last.english,
      emoji: widget.project.emoji,
    );
    final awarded = await widget.state.completeMission(mission);
    if (!mounted) return;
    if (awarded) {
      await widget.state.speakBilingual('Wonderful work! You finished ${widget.project.title}.', 'बहुत बढ़िया! काम पूरा हुआ।');
      if (!mounted) return;
      await showCelebration(context, title: 'Done! / हो गया!', message: 'You earned 10 forest coins!', reward: '🪙');
    } else {
      await showCelebration(context, title: 'You did it!', message: 'This project is already checked off today.', reward: '⭐');
    }
    if (mounted) Navigator.pop(context);
    completing = false;
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(widget.project.title)),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 8),
              child: KidCard(
                color: const Color(0xFFFFE6BE),
                child: Row(
                  children: [
                    Text(widget.project.emoji, style: const TextStyle(fontSize: 40)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(widget.project.hindiTitle,
                              style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
                          Text('${ageLabel(widget.state.ageGroup)} · adult nearby for every step'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: controller,
                itemCount: widget.project.steps.length,
                onPageChanged: (value) {
                  setState(() => stepIndex = value);
                  unawaited(_speakStep(value));
                },
                itemBuilder: (context, index) {
                  final item = widget.project.steps[index];
                  return ListView(
                    padding: const EdgeInsets.fromLTRB(18, 8, 18, 18),
                    children: [
                      Text('STEP ${index + 1} OF ${widget.project.steps.length}',
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontWeight: FontWeight.w900, color: ForestColors.leaf)),
                      const SizedBox(height: 8),
                      KidCard(
                        color: Colors.white,
                        padding: EdgeInsets.zero,
                        child: SizedBox(
                          height: 228,
                          width: double.infinity,
                          child: CustomPaint(
                            painter: _DiyStepPainter(
                              step: index,
                              craft: widget.project.craft,
                              projectId: widget.project.id,
                            ),
                            child: widget.project.id == 'boat'
                                ? null
                                : Center(
                                    child: Text(widget.project.emoji,
                                        style: const TextStyle(fontSize: 42)),
                                  ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      KidCard(
                        color: const Color(0xFFE9E0FF),
                        child: Column(
                          children: [
                            Text(item.english, textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
                            const SizedBox(height: 8),
                            Text(item.hindi, textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 18, color: ForestColors.leaf, fontWeight: FontWeight.w800)),
                            const SizedBox(height: 12),
                            PlayfulButton(
                              label: 'Hear this step again',
                              icon: Icons.volume_up_rounded,
                              color: ForestColors.sky,
                              textColor: ForestColors.ink,
                              onPressed: () => unawaited(_speakStep(index)),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton.filledTonal(
                            tooltip: 'Previous step',
                            onPressed: index == 0 ? null : () => controller.previousPage(
                              duration: const Duration(milliseconds: 280),
                              curve: Curves.easeOutCubic,
                            ),
                            icon: const Icon(Icons.arrow_back_rounded),
                          ),
                          const SizedBox(width: 14),
                          Text('${index + 1} / ${widget.project.steps.length}',
                              style: const TextStyle(fontWeight: FontWeight.w900)),
                          const SizedBox(width: 14),
                          if (index + 1 < widget.project.steps.length)
                            IconButton.filledTonal(
                              tooltip: 'Next step',
                              onPressed: () => controller.nextPage(
                                duration: const Duration(milliseconds: 280),
                                curve: Curves.easeOutCubic,
                              ),
                              icon: const Icon(Icons.arrow_forward_rounded),
                            )
                          else
                            PlayfulButton(
                              label: widget.project.craft ? 'Done! / हो गया!' : 'I did it!',
                              icon: Icons.check_circle_rounded,
                              color: ForestColors.coral,
                              onPressed: _finish,
                            ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      );
}

class _DiyStepPainter extends CustomPainter {
  const _DiyStepPainter({
    required this.step,
    required this.craft,
    required this.projectId,
  });

  final int step;
  final bool craft;
  final String projectId;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final fill = Paint()..style = PaintingStyle.fill;
    if (projectId == 'boat') {
      final paper = Rect.fromCenter(center: center, width: 150, height: 104);
      final outline = Paint()
        ..color = ForestColors.ink
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3;
      final page = Paint()
        ..color = const Color(0xFFFFF1C7)
        ..style = PaintingStyle.fill;
      final fold = Paint()
        ..color = ForestColors.coral
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round;
      final cx = center.dx;
      final cy = center.dy;
      final left = cx - 72;
      final right = cx + 72;
      final top = cy - 48;
      final bottom = cy + 48;
      if (step == 0) {
        canvas.drawRect(paper, page);
        canvas.drawRect(paper, outline);
        for (var x = left + 8; x < right - 4; x += 14) {
          canvas.drawLine(Offset(x, cy), Offset(x + 7, cy), fold);
        }
        canvas.drawLine(Offset(left + 18, cy - 28), Offset(cx - 8, cy - 28), fold);
        canvas.drawLine(Offset(right - 18, cy + 28), Offset(cx + 8, cy + 28), fold);
        final arrows = Path()
          ..moveTo(cx - 8, cy - 28)
          ..lineTo(cx - 18, cy - 36)
          ..moveTo(cx - 8, cy - 28)
          ..lineTo(cx - 18, cy - 20)
          ..moveTo(cx + 8, cy + 28)
          ..lineTo(cx + 18, cy + 20)
          ..moveTo(cx + 8, cy + 28)
          ..lineTo(cx + 18, cy + 36);
        canvas.drawPath(arrows, fold);
      } else if (step == 1) {
        canvas.drawRect(paper, page);
        canvas.drawRect(paper, outline);
        final roof = Path()
          ..moveTo(left, top)
          ..lineTo(cx, cy + 2)
          ..lineTo(right, top)
          ..close();
        canvas.drawPath(roof, fold);
        canvas.drawLine(Offset(left, top), Offset(cx - 15, top + 22), fold);
        canvas.drawLine(Offset(right, top), Offset(cx + 15, top + 22), fold);
        canvas.drawLine(Offset(left, bottom), Offset(right, bottom), outline);
      } else if (step == 2) {
        final diamond = Path()
          ..moveTo(cx, top - 4)
          ..lineTo(right, cy)
          ..lineTo(cx, bottom + 4)
          ..lineTo(left, cy)
          ..close();
        canvas.drawPath(diamond, page);
        canvas.drawPath(diamond, outline);
        canvas.drawLine(Offset(left, cy), Offset(cx, bottom + 4), fold);
        canvas.drawLine(Offset(right, cy), Offset(cx, bottom + 4), fold);
        canvas.drawLine(Offset(cx, top - 4), Offset(cx, bottom + 4), outline);
      } else {
        final water = Paint()
          ..color = const Color(0xFF8FD9EF)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4;
        final hull = Path()
          ..moveTo(cx - 68, cy + 12)
          ..lineTo(cx + 68, cy + 12)
          ..lineTo(cx + 42, cy + 48)
          ..lineTo(cx - 42, cy + 48)
          ..close();
        canvas.drawPath(hull, page);
        canvas.drawPath(hull, outline);
        canvas.drawLine(Offset(cx, cy - 38), Offset(cx, cy + 11), fold);
        canvas.drawLine(Offset(cx, cy - 38), Offset(cx - 30, cy + 2), fold);
        canvas.drawLine(Offset(cx, cy - 38), Offset(cx + 30, cy + 2), fold);
        for (var offset = -1; offset <= 1; offset++) {
          final waveY = cy + 61 + offset * 9;
          final wave = Path()
            ..moveTo(cx - 75, waveY)
            ..quadraticBezierTo(cx - 58, waveY - 8, cx - 40, waveY)
            ..quadraticBezierTo(cx - 20, waveY + 8, cx, waveY)
            ..quadraticBezierTo(cx + 20, waveY - 8, cx + 40, waveY)
            ..quadraticBezierTo(cx + 58, waveY + 8, cx + 75, waveY);
          canvas.drawPath(wave, water);
        }
      }
    } else if (craft) {
      final paper = Rect.fromCenter(center: center, width: 145, height: 112);
      fill.color = const Color(0xFFFFF1C7);
      canvas.drawRRect(RRect.fromRectAndRadius(paper, const Radius.circular(9)), fill);
      fill
        ..color = const Color(0xFF8FD9EF)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4;
      canvas.drawRRect(RRect.fromRectAndRadius(paper, const Radius.circular(9)), fill);
      final fold = Paint()
        ..color = ForestColors.coral
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round;
      final midX = center.dx;
      final midY = center.dy;
      if (step == 0) {
        canvas.drawLine(Offset(midX - 60, midY), Offset(midX + 60, midY), fold);
      } else if (step == 1) {
        canvas.drawLine(Offset(midX - 70, midY - 46), center, fold);
        canvas.drawLine(Offset(midX + 70, midY - 46), center, fold);
      } else if (step == 2) {
        canvas.drawLine(Offset(midX - 58, midY - 36), Offset(midX + 58, midY + 36), fold);
        canvas.drawLine(Offset(midX + 58, midY - 36), Offset(midX - 58, midY + 36), fold);
      } else {
        canvas.drawOval(Rect.fromCenter(center: center, width: 115, height: 50), fold);
        canvas.drawLine(Offset(midX - 45, midY + 38), Offset(midX + 48, midY + 38), fold);
      }
      final arrow = Path()
        ..moveTo(size.width - 80, 52)
        ..lineTo(size.width - 48, 52)
        ..lineTo(size.width - 58, 42)
        ..moveTo(size.width - 48, 52)
        ..lineTo(size.width - 58, 62);
      canvas.drawPath(arrow, Paint()
        ..color = ForestColors.leaf
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round);
    } else if (projectId == 'shape-holes') {
      fill.color = ForestColors.coral;
      canvas.drawRect(Rect.fromCenter(center: Offset(center.dx - 48, center.dy), width: 52, height: 52), fill);
      fill.color = ForestColors.sky;
      canvas.drawCircle(Offset(center.dx + 48, center.dy), 28, fill);
      fill.color = ForestColors.leaf;
      final triangle = Path()
        ..moveTo(center.dx, center.dy - 54)
        ..lineTo(center.dx - 30, center.dy + 5)
        ..lineTo(center.dx + 30, center.dy + 5)
        ..close();
      canvas.drawPath(triangle, fill);
    } else if (projectId == 'ball-sizes' || projectId == 'roll-ball') {
      fill.color = ForestColors.coral;
      canvas.drawCircle(Offset(center.dx - 42, center.dy), projectId == 'ball-sizes' ? 37 : 28, fill);
      fill.color = ForestColors.sky;
      canvas.drawCircle(Offset(center.dx + 48, center.dy), projectId == 'ball-sizes' ? 22 : 28, fill);
      fill
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3;
      canvas.drawArc(Rect.fromCircle(center: Offset(center.dx - 42, center.dy), radius: 25), 0, math.pi, false, fill);
    } else if (projectId == 'red-yellow') {
      fill.color = ForestColors.coral;
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(center.dx - 42, center.dy), width: 58, height: 58), const Radius.circular(12)), fill);
      fill.color = ForestColors.lemon;
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(center.dx + 42, center.dy), width: 58, height: 58), const Radius.circular(12)), fill);
    } else {
      final colors = [ForestColors.coral, ForestColors.lemon, ForestColors.sky, ForestColors.mint];
      final blockSize = 42.0;
      final baseY = size.height - 32;
      final count = step + 1;
      for (var i = 0; i < count; i++) {
        fill.color = colors[i % colors.length];
        final rect = Rect.fromLTWH(
          center.dx - blockSize / 2,
          baseY - blockSize * (i + 1),
          blockSize - 3,
          blockSize - 3,
        );
        canvas.drawRRect(RRect.fromRectAndRadius(rect, const Radius.circular(8)), fill);
      }
      fill.color = ForestColors.lilac;
      canvas.drawCircle(Offset(size.width * .78, size.height * .58), 25, fill);
      fill.color = const Color(0xFFFFE6BE);
      canvas.drawCircle(Offset(size.width * .2, size.height * .7), 19, fill);
    }
  }

  @override
  bool shouldRepaint(covariant _DiyStepPainter oldDelegate) =>
      oldDelegate.step != step || oldDelegate.craft != craft || oldDelegate.projectId != projectId;
}
