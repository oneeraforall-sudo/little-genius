import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:video_player/video_player.dart';

import 'app_state.dart';
import 'content.dart';
import 'kid_widgets.dart';
import 'shorts_content.dart';

const _filterLabels = ['All', 'Toddlers', 'Good Habits', 'DIY Craft', 'School Lessons'];
const _ages = ['2-3', '3-4', '4-5', '5-6', 'All Ages'];

class ShortsScreen extends StatefulWidget {
  const ShortsScreen({super.key, required this.state});

  final AppState state;

  @override
  State<ShortsScreen> createState() => _ShortsScreenState();
}

class _ShortsScreenState extends State<ShortsScreen> {
  late final PageController _controller = PageController();
  String _filter = 'All';
  String? _lastAge;
  int _page = 0;
  bool _loop = true;
  bool _leaving = false;

  List<KidShort> _visibleShorts() {
    final age = widget.state.ageGroup;
    final shorts = widget.state.kidShorts.where((short) {
      if (!short.visible || (short.age != 'All Ages' && short.age != age)) {
        return false;
      }
      return switch (_filter) {
        'Toddlers' =>
          short.category == 'Toddler Words & Clapping' ||
              short.category == 'Joyful Rhymes',
        'Good Habits' => short.category == 'Good & Bad Habits',
        'DIY Craft' => short.category == 'Animated DIY',
        'School Lessons' => short.category == 'School Lessons',
        _ => true,
      };
    }).toList()
      ..sort((a, b) {
        final featured = (b.featured ? 1 : 0).compareTo(a.featured ? 1 : 0);
        return featured != 0
            ? featured
            : a.order != b.order
                ? a.order.compareTo(b.order)
                : a.title.compareTo(b.title);
      });
    return shorts;
  }

  @override
  void dispose() {
    _controller.dispose();
    unawaited(widget.state.stopSpeaking());
    super.dispose();
  }

  Future<void> _exit() async {
    if (_leaving) return;
    _leaving = true;
    final allowed = await ParentGate.show(context);
    if (allowed && mounted) {
      await widget.state.stopSpeaking();
      if (mounted) Navigator.pop(context);
    }
    _leaving = false;
  }

  Future<void> _changePage(int value) async {
    if (value == _page) return;
    await widget.state.stopSpeaking();
    if (mounted) setState(() => _page = value);
  }

  Future<void> _selectFilter(String filter) async {
    if (filter == _filter) return;
    await widget.state.stopSpeaking();
    if (!mounted) return;
    setState(() {
      _filter = filter;
      _page = 0;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _controller.hasClients) _controller.jumpToPage(0);
    });
  }

  @override
  Widget build(BuildContext context) => PopScope<void>(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) unawaited(_exit());
        },
        child: AnimatedBuilder(
          animation: widget.state,
          builder: (context, _) {
            final shorts = _visibleShorts();
            if (_lastAge != widget.state.ageGroup) {
              _lastAge = widget.state.ageGroup;
              _page = 0;
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted && _controller.hasClients) {
                  _controller.jumpToPage(0);
                }
              });
            }
            final currentPage = shorts.isEmpty ? 0 : _page.clamp(0, shorts.length - 1).toInt();
            return Scaffold(
              backgroundColor: const Color(0xFF101827),
              body: Stack(
                fit: StackFit.expand,
                children: [
                  if (shorts.isEmpty)
                    const _EmptyShortFeed()
                  else
                    PageView.builder(
                      key: ValueKey('${widget.state.ageGroup}-$_filter'),
                      controller: _controller,
                      scrollDirection: Axis.vertical,
                      itemCount: shorts.length,
                      onPageChanged: (value) => unawaited(_changePage(value)),
                      itemBuilder: (context, index) => _ShortFeedPage(
                        key: ValueKey(shorts[index].id),
                        state: widget.state,
                        short: shorts[index],
                        active: index == currentPage,
                        loop: _loop,
                        onLoopChanged: (value) => setState(() => _loop = value),
                      ),
                    ),
                  SafeArea(
                    bottom: false,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            children: [
                              _FeedCircleButton(
                                icon: Icons.lock_outline_rounded,
                                label: 'Parent-locked exit',
                                onTap: _exit,
                              ),
                              const SizedBox(width: 9),
                              const Expanded(
                                child: Text(
                                  'Little Genius Shorts',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 16,
                                    shadows: [
                                      Shadow(color: Colors.black54, blurRadius: 8),
                                    ],
                                  ),
                                ),
                              ),
                              _AgePill(age: widget.state.ageGroup),
                            ],
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            height: 40,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: _filterLabels.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(width: 7),
                              itemBuilder: (context, index) {
                                final label = _filterLabels[index];
                                return ChoiceChip(
                                  label: Text(label),
                                  selected: _filter == label,
                                  showCheckmark: false,
                                  backgroundColor:
                                      Colors.black.withValues(alpha: .3),
                                  selectedColor: ForestColors.lemon,
                                  labelStyle: TextStyle(
                                    color: _filter == label
                                        ? ForestColors.ink
                                        : Colors.white,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 12,
                                  ),
                                  side: BorderSide(
                                    color: Colors.white.withValues(alpha: .55),
                                  ),
                                  onSelected: (_) => _selectFilter(label),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (shorts.isNotEmpty)
                    Positioned(
                      right: 12,
                      bottom: 45,
                      child: _FeedCircleButton(
                        icon: Icons.format_list_numbered_rounded,
                        label: '${currentPage + 1} of ${shorts.length}',
                        onTap: () {},
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      );
}

class _AgePill extends StatelessWidget {
  const _AgePill({required this.age});

  final String age;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: .92),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text('${ageLabel(age)} · age-matched',
            style: const TextStyle(
                fontSize: 10, fontWeight: FontWeight.w900)),
      );
}

class _FeedCircleButton extends StatelessWidget {
  const _FeedCircleButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Tooltip(
        message: label,
        child: Material(
          color: Colors.black.withValues(alpha: .42),
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: SizedBox(
              width: 46,
              height: 46,
              child: Icon(icon, color: Colors.white, size: 23),
            ),
          ),
        ),
      );
}

class _ShortFeedPage extends StatefulWidget {
  const _ShortFeedPage({
    super.key,
    required this.state,
    required this.short,
    required this.active,
    required this.loop,
    required this.onLoopChanged,
  });

  final AppState state;
  final KidShort short;
  final bool active;
  final bool loop;
  final ValueChanged<bool> onLoopChanged;

  @override
  State<_ShortFeedPage> createState() => _ShortFeedPageState();
}

class _ShortFeedPageState extends State<_ShortFeedPage>
    with TickerProviderStateMixin {
  late final AnimationController _animation = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 8),
  );
  late final AnimationController _cheerAnimation = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  );
  Timer? _subtitleTimer;
  VideoPlayerController? _video;
  int _videoGeneration = 0;
  int _lineIndex = 0;
  bool _playing = false;
  bool _videoFailed = false;
  bool _ttsUnavailable = false;
  bool _cheering = false;
  bool _clapped = false;

  @override
  void initState() {
    super.initState();
    _cheerAnimation.addStatusListener(_onCheerStatus);
    if (widget.active) _activate();
  }

  void _onCheerStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed && mounted && _cheering) {
      setState(() => _cheering = false);
    }
  }

  void _handleVideoUpdate() {
    final video = _video;
    if (!mounted ||
        video == null ||
        !video.value.isInitialized ||
        !video.value.isCompleted ||
        widget.loop) {
      return;
    }
    _subtitleTimer?.cancel();
    _animation.stop();
    setState(() => _playing = false);
  }

  @override
  void didUpdateWidget(covariant _ShortFeedPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.active != widget.active) {
      if (widget.active) {
        _activate();
      } else {
        _deactivate();
      }
    }
    if (oldWidget.loop != widget.loop) {
      final video = _video;
      if (video != null && video.value.isInitialized) {
        unawaited(video.setLooping(widget.loop));
      }
    }
  }

  @override
  void dispose() {
    _subtitleTimer?.cancel();
    _animation.dispose();
    _cheerAnimation.removeStatusListener(_onCheerStatus);
    _cheerAnimation.dispose();
    final video = _video;
    if (video != null) {
      video.removeListener(_handleVideoUpdate);
      unawaited(video.dispose());
    }
    super.dispose();
  }

  Future<void> _activate() async {
    _playing = true;
    _lineIndex = 0;
    _animation.repeat();
    if (mounted) setState(() {});
    if (widget.short.hasVideo) {
      _startVideoSubtitles();
      final currentVideo = _video;
      if (currentVideo != null) {
        if (currentVideo.value.isInitialized) {
          await currentVideo.setLooping(widget.loop);
          await currentVideo.seekTo(Duration.zero);
          await currentVideo.play();
        }
      } else {
        await _initializeVideo();
      }
      if (_videoFailed && mounted && widget.active) {
        unawaited(_narrate());
      }
    } else {
      unawaited(_narrate());
    }
  }

  void _startVideoSubtitles() {
    _subtitleTimer?.cancel();
    _subtitleTimer = Timer.periodic(const Duration(milliseconds: 120), (_) {
      if (!mounted || !widget.active || !_playing) return;
      final video = _video;
      if (video == null || !video.value.isInitialized) return;
      final duration = video.value.duration.inMilliseconds;
      if (duration <= 0) return;
      final lineCount = widget.short.englishLines.length;
      final index = (video.value.position.inMilliseconds / duration * lineCount)
          .floor()
          .clamp(0, lineCount - 1);
      if (index != _lineIndex) setState(() => _lineIndex = index);
    });
  }

  void _deactivate() {
    _subtitleTimer?.cancel();
    _playing = false;
    _animation.stop();
    final video = _video;
    if (video != null) unawaited(video.pause());
  }

  Future<void> _initializeVideo() async {
    final generation = ++_videoGeneration;
    try {
      final VideoPlayerController video;
      if (widget.short.localVideoPath.isNotEmpty) {
        final file = File(widget.short.localVideoPath);
        if (!await file.exists()) {
          _subtitleTimer?.cancel();
          if (mounted) setState(() => _videoFailed = true);
          return;
        }
        video = VideoPlayerController.file(file);
      } else {
        video = VideoPlayerController.networkUrl(
          Uri.parse(widget.short.videoUrl),
        );
      }
      _video = video;
      await video.initialize();
      await video.setLooping(widget.loop);
      if (!mounted || generation != _videoGeneration) {
        await video.dispose();
        return;
      }
      video.addListener(_handleVideoUpdate);
      if (widget.active && _playing) await video.play();
      if (mounted) setState(() {});
    } on PlatformException {
      _subtitleTimer?.cancel();
      if (mounted) setState(() => _videoFailed = true);
    } on MissingPluginException {
      _subtitleTimer?.cancel();
      if (mounted) setState(() => _videoFailed = true);
    } on FileSystemException {
      _subtitleTimer?.cancel();
      if (mounted) setState(() => _videoFailed = true);
    } on FormatException {
      _subtitleTimer?.cancel();
      if (mounted) setState(() => _videoFailed = true);
    }
  }

  Future<void> _narrate() async {
    try {
      while (mounted && widget.active && _playing) {
        for (var index = 0; index < widget.short.englishLines.length; index++) {
          if (!mounted || !widget.active || !_playing) return;
          setState(() => _lineIndex = index);
          final english = widget.short.englishLines[index];
          final hindi = index < widget.short.hindiLines.length
              ? widget.short.hindiLines[index]
              : '';
          await widget.state.speakBilingual(english, hindi);
        }
        if (!widget.loop) {
          if (mounted) setState(() => _playing = false);
          _animation.stop();
          return;
        }
      }
    } on MissingPluginException {
      if (mounted) setState(() => _ttsUnavailable = true);
    } on PlatformException {
      if (mounted) setState(() => _ttsUnavailable = true);
    }
  }

  Future<void> _togglePlayback() async {
    if (_playing) {
      setState(() => _playing = false);
      _subtitleTimer?.cancel();
      _animation.stop();
      await widget.state.stopSpeaking();
      final video = _video;
      if (video != null && video.value.isInitialized) await video.pause();
      return;
    }
    setState(() => _playing = true);
    _animation.repeat();
    if (widget.short.hasVideo) {
      _startVideoSubtitles();
    }
    final video = _video;
    if (video != null && video.value.isInitialized) {
      await video.play();
    } else if (_videoFailed) {
      _subtitleTimer?.cancel();
      unawaited(_narrate());
    } else if (!widget.short.hasVideo) {
      unawaited(_narrate());
    }
  }

  Future<void> _replay() async {
    await widget.state.stopSpeaking();
    if (!mounted) return;
    setState(() {
      _lineIndex = 0;
      _playing = true;
    });
    _animation.repeat();
    final video = _video;
    if (video != null && video.value.isInitialized) {
      _startVideoSubtitles();
      await video.seekTo(Duration.zero);
      await video.play();
    } else if (_videoFailed) {
      _subtitleTimer?.cancel();
      unawaited(_narrate());
    } else if (!widget.short.hasVideo) {
      unawaited(_narrate());
    }
  }

  Future<void> _clap() async {
    final earned = await widget.state.clapForShort(widget.short.id);
    if (!mounted) return;
    setState(() {
      _clapped = true;
      _cheering = true;
    });
    _cheerAnimation.forward(from: 0);
    unawaited(_cheer(earned));
  }

  Future<void> _cheer(bool earned) async {
    try {
      await widget.state.speak(
        earned ? 'Yay! Great clapping! You earned a star!' : 'Yay! Clap along!',
      );
    } on MissingPluginException {
      if (mounted) setState(() => _ttsUnavailable = true);
    } on PlatformException {
      if (mounted) setState(() => _ttsUnavailable = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final video = _video;
    final videoReady = video != null && video.value.isInitialized && !_videoFailed;
    final line = widget.short.englishLines.isEmpty
        ? widget.short.title
        : widget.short.englishLines[
            _lineIndex.clamp(0, widget.short.englishLines.length - 1).toInt()];
    final hindiLine = widget.short.hindiLines.isEmpty
        ? widget.short.hindiTitle
        : widget.short.hindiLines[
            _lineIndex.clamp(0, widget.short.hindiLines.length - 1).toInt()];
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _togglePlayback,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (videoReady)
            FittedBox(
              fit: BoxFit.cover,
              child: SizedBox(
                width: video.value.size.width,
                height: video.value.size.height,
                child: VideoPlayer(video),
              ),
            )
          else
            AnimatedShortStage(
              animation: _animation,
              emoji: widget.short.emoji,
              age: widget.short.age,
              category: widget.short.category,
            ),
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0x55000000),
                    Colors.transparent,
                    Color(0xCC000000),
                  ],
                  stops: [0, .45, 1],
                ),
              ),
            ),
          ),
          Positioned(
            left: 18,
            right: 82,
            bottom: 34,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: .22),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Text(
                    '${widget.short.category} · ${widget.short.age == 'All Ages' ? 'All ages' : ageLabel(widget.short.age)}',
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 11),
                  ),
                ),
                const SizedBox(height: 9),
                Text(
                  widget.short.title,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 23,
                      fontWeight: FontWeight.w900,
                      shadows: [Shadow(color: Colors.black54, blurRadius: 8)]),
                ),
                if (widget.short.hindiTitle.isNotEmpty)
                  Text(widget.short.hindiTitle,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          shadows: [
                            Shadow(color: Colors.black54, blurRadius: 8)
                          ])),
                const SizedBox(height: 12),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: Container(
                    key: ValueKey('$_lineIndex-$line'),
                    width: double.infinity,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                    decoration: BoxDecoration(
                      color: ForestColors.ink.withValues(alpha: .72),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                          color: ForestColors.lemon.withValues(alpha: .8)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(line,
                            style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w900)),
                        if (hindiLine.isNotEmpty)
                          Text(hindiLine,
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 12)),
                      ],
                    ),
                  ),
                ),
                if (_ttsUnavailable)
                  const Padding(
                    padding: EdgeInsets.only(top: 5),
                    child: Text('Voice narration is unavailable on this device.',
                        style: TextStyle(color: Colors.white70, fontSize: 11)),
                  ),
                if (_videoFailed)
                  const Padding(
                    padding: EdgeInsets.only(top: 5),
                    child: Text(
                        'Video unavailable. Showing the illustrated story instead.',
                        style: TextStyle(color: Colors.white, fontSize: 11)),
                  ),
              ],
            ),
          ),
          Positioned(
            right: 13,
            bottom: 42,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _FeedAction(
                  icon: _playing ? Icons.pause_rounded : Icons.play_arrow_rounded,
                  label: _playing ? 'Pause' : 'Play',
                  onTap: _togglePlayback,
                ),
                const SizedBox(height: 13),
                _FeedAction(
                  icon: _clapped
                      ? Icons.favorite_rounded
                      : Icons.celebration_rounded,
                  label: 'Clap / Yay! 👏',
                  selected: _clapped,
                  onTap: _clap,
                ),
                const SizedBox(height: 13),
                _FeedAction(
                  icon: Icons.replay_rounded,
                  label: 'Replay 🔁',
                  onTap: _replay,
                ),
                const SizedBox(height: 13),
                _FeedAction(
                  icon: widget.loop
                      ? Icons.repeat_rounded
                      : Icons.repeat_one_rounded,
                  label: widget.loop ? 'Loop on' : 'Loop off',
                  selected: widget.loop,
                  onTap: () => widget.onLoopChanged(!widget.loop),
                ),
                const SizedBox(height: 8),
                Text('⭐ ${widget.state.totalStars}',
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        shadows: [Shadow(color: Colors.black54, blurRadius: 6)])),
              ],
            ),
          ),
          if (_cheering)
            Positioned.fill(
              child: IgnorePointer(
                child: AnimatedBuilder(
                  animation: _cheerAnimation,
                  builder: (context, _) => CustomPaint(
                    painter: _ConfettiPainter(
                      progress: _cheerAnimation.value,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

}

class AnimatedShortStage extends StatelessWidget {
  const AnimatedShortStage({
    super.key,
    required this.animation,
    required this.emoji,
    required this.age,
    required this.category,
  });

  final Animation<double> animation;
  final String emoji;
  final String age;
  final String category;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: animation,
        builder: (context, _) => Stack(
          fit: StackFit.expand,
          children: [
            CustomPaint(
              painter: _ShortScenePainter(
                progress: animation.value,
                category: category,
              ),
            ),
            Align(
              alignment: Alignment(0, math.sin(animation.value * math.pi * 2) * .17),
              child: Container(
                width: 200,
                height: 200,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: .78),
                  shape: BoxShape.circle,
                  boxShadow: const [
                    BoxShadow(
                        color: Color(0x44556677),
                        blurRadius: 30,
                        offset: Offset(0, 12))
                  ],
                ),
                child: Text(emoji, style: const TextStyle(fontSize: 106)),
              ),
            ),
            Positioned(
              top: MediaQuery.sizeOf(context).height * .28,
              left: 0,
              right: 0,
              child: Text(
                _sceneLabel(category),
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    color: ForestColors.ink,
                    fontSize: 18),
              ),
            ),
          ],
        ),
      );

  String _sceneLabel(String type) => switch (type) {
        'Toddler Words & Clapping' => 'Say it, wave, and smile!',
        'Good & Bad Habits' => 'Little choices make a big difference',
        'Animated DIY' => 'Make something wonderful',
        'School Lessons' => 'Let’s learn together!',
        _ => 'Move, sing, and clap along!',
      };
}

class _ShortScenePainter extends CustomPainter {
  const _ShortScenePainter({required this.progress, required this.category});

  final double progress;
  final String category;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final colors = switch (category) {
      'Toddler Words & Clapping' => [const Color(0xFFFFB5C8), const Color(0xFFFFE2AD)],
      'Good & Bad Habits' => [const Color(0xFF89D9B6), const Color(0xFFDAF5CF)],
      'Animated DIY' => [const Color(0xFF79CFEA), const Color(0xFFDFD3FF)],
      'School Lessons' => [const Color(0xFF9DC8FF), const Color(0xFFFFE4B5)],
      _ => [const Color(0xFFBBA8F3), const Color(0xFFFFC6D8)],
    };
    final paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: colors,
      ).createShader(rect);
    canvas.drawRect(rect, paint);

    final sunPaint = Paint()..color = const Color(0xFFFFD45C);
    final sun = Offset(size.width * .82, size.height * .2);
    canvas.drawCircle(sun, 43, sunPaint);
    final cloudPaint = Paint()..color = Colors.white.withValues(alpha: .8);
    for (final offset in [
      Offset(size.width * .13, size.height * .2),
      Offset(size.width * .76, size.height * .44),
    ]) {
      canvas.drawCircle(offset, 18, cloudPaint);
      canvas.drawCircle(offset.translate(20, -6), 23, cloudPaint);
      canvas.drawCircle(offset.translate(41, 1), 18, cloudPaint);
    }

    final hillPaint = Paint()..color = const Color(0xFF78CC89);
    final hill = Path()
      ..moveTo(0, size.height * .72)
      ..quadraticBezierTo(size.width * .3, size.height * .58,
          size.width * .53, size.height * .73)
      ..quadraticBezierTo(size.width * .75, size.height * .87,
          size.width, size.height * .68)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(hill, hillPaint);
    final wavePaint = Paint()
      ..color = const Color(0xFF5DB5E8).withValues(alpha: .65)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;
    for (var row = 0; row < 3; row++) {
      final y = size.height * (.83 + row * .035);
      final wave = Path()
        ..moveTo(size.width * .1, y)
        ..quadraticBezierTo(size.width * .25, y - 12, size.width * .4, y)
        ..quadraticBezierTo(size.width * .55, y + 12, size.width * .7, y)
        ..quadraticBezierTo(size.width * .82, y - 10, size.width * .94, y);
      canvas.drawPath(wave, wavePaint);
    }

    final sparklePaint = Paint()..color = Colors.white.withValues(alpha: .8);
    for (var index = 0; index < 8; index++) {
      final x = (index * .173 + progress * .1) % 1;
      final y = .1 + ((index * .271) % .38);
      canvas.drawCircle(Offset(size.width * x, size.height * y), 2.4, sparklePaint);
    }
  }

  @override
  bool shouldRepaint(covariant _ShortScenePainter oldDelegate) =>
      progress != oldDelegate.progress || category != oldDelegate.category;
}

class _FeedAction extends StatelessWidget {
  const _FeedAction({
    required this.icon,
    required this.label,
    required this.onTap,
    this.selected = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool selected;

  @override
  Widget build(BuildContext context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Material(
            color: selected
                ? ForestColors.coral
                : Colors.black.withValues(alpha: .42),
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: onTap,
              child: SizedBox(
                width: 54,
                height: 54,
                child: Icon(icon, color: Colors.white, size: 28),
              ),
            ),
          ),
          const SizedBox(height: 4),
          SizedBox(
            width: 68,
            child: Text(label,
                maxLines: 2,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    shadows: [Shadow(color: Colors.black54, blurRadius: 6)])),
          ),
        ],
      );
}

class _ConfettiPainter extends CustomPainter {
  const _ConfettiPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    const colors = [
      ForestColors.coral,
      ForestColors.lemon,
      ForestColors.sky,
      ForestColors.mint,
      Colors.white,
    ];
    for (var index = 0; index < 42; index++) {
      final startX = ((index * 73) % 997) / 997 * size.width;
      final distance = ((index * 41) % 83) / 83;
      final y = distance * size.height + progress * size.height * .22;
      final x = startX + math.sin(index + progress * math.pi * 2) * 26;
      final paint = Paint()
        ..color = colors[index % colors.length].withValues(alpha: .9);
      canvas.save();
      canvas.translate(x, y % size.height);
      canvas.rotate(index * .4);
      canvas.drawRect(const Rect.fromLTWH(-3, -6, 6, 12), paint);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter oldDelegate) =>
      progress != oldDelegate.progress;
}

class _EmptyShortFeed extends StatelessWidget {
  const _EmptyShortFeed();

  @override
  Widget build(BuildContext context) => const ColoredBox(
        color: Color(0xFF253751),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(32),
            child: Text(
              'No Shorts are available for this age and category yet. Ask a grown-up to check the Shorts Manager.',
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w900),
            ),
          ),
        ),
      );
}

class KidsShortsManagerScreen extends StatefulWidget {
  const KidsShortsManagerScreen({super.key, required this.state});

  final AppState state;

  @override
  State<KidsShortsManagerScreen> createState() => _KidsShortsManagerScreenState();
}

class _KidsShortsManagerScreenState extends State<KidsShortsManagerScreen> {
  String _age = 'All Ages';
  String _category = 'All';

  Future<void> _edit({KidShort? short}) async {
    final result = await showDialog<KidShort>(
      context: context,
      builder: (_) => _KidShortEditor(short: short),
    );
    if (result != null) await widget.state.saveKidShort(result);
  }

  Future<void> _delete(KidShort short) async {
    final confirmed = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Delete this Short?'),
            content: Text('“${short.title}” will be removed from the feed.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Delete'),
              ),
            ],
          ),
        ) ??
        false;
    if (confirmed) await widget.state.deleteKidShort(short.id);
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: widget.state,
        builder: (context, _) {
          final shorts = [...widget.state.kidShorts]
            ..sort((a, b) {
              final featured = (b.featured ? 1 : 0).compareTo(a.featured ? 1 : 0);
              return featured != 0
                  ? featured
                  : a.order.compareTo(b.order);
            });
          final filtered = shorts.where((short) {
            final matchesAge = _age == 'All Ages' ||
                short.age == _age ||
                short.age == 'All Ages';
            final matchesCategory =
                _category == 'All' || short.category == _category;
            return matchesAge && matchesCategory;
          }).toList();
          return Scaffold(
            appBar: AppBar(
              title: const Text('Manage Kids Shorts'),
              actions: [
                IconButton(
                  tooltip: 'Add custom animated story',
                  onPressed: () => _edit(),
                  icon: const Icon(Icons.add_circle_outline_rounded),
                ),
              ],
            ),
            body: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  'Shorts Video Manager',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 4),
                const Text(
                    'Upload a video or create an offline animated story. Hidden Shorts stay in your library.'),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 7,
                  children: _ages
                      .map((age) => ChoiceChip(
                            label: Text(age),
                            selected: _age == age,
                            onSelected: (_) => setState(() => _age = age),
                          ))
                      .toList(),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  initialValue: _category,
                  decoration: const InputDecoration(
                      labelText: 'Filter by category',
                      border: OutlineInputBorder()),
                  items: [
                    const DropdownMenuItem(value: 'All', child: Text('All categories')),
                    ...shortCategories.map((category) => DropdownMenuItem(
                        value: category, child: Text(category))),
                  ],
                  onChanged: (value) =>
                      setState(() => _category = value ?? 'All'),
                ),
                const SizedBox(height: 12),
                PlayfulButton(
                  label: 'Upload Video / Create Animated Short',
                  icon: Icons.video_library_rounded,
                  color: ForestColors.ink,
                  onPressed: () => _edit(),
                ),
                const SizedBox(height: 12),
                for (var index = 0; index < filtered.length; index++)
                  _ManagedShortCard(
                    state: widget.state,
                    short: filtered[index],
                    position: shorts.indexWhere(
                        (item) => item.id == filtered[index].id),
                    count: shorts.length,
                    onEdit: () => _edit(short: filtered[index]),
                    onDelete: () => _delete(filtered[index]),
                    onMove: (direction) => widget.state
                        .moveKidShort(filtered[index].id, direction),
                  ),
              ],
            ),
          );
        },
      );
}

class _ManagedShortCard extends StatelessWidget {
  const _ManagedShortCard({
    required this.state,
    required this.short,
    required this.position,
    required this.count,
    required this.onEdit,
    required this.onDelete,
    required this.onMove,
  });

  final AppState state;
  final KidShort short;
  final int position;
  final int count;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final ValueChanged<int> onMove;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 9),
        child: KidCard(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(12, 5, 8, 8),
          child: Column(
            children: [
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: CircleAvatar(
                  backgroundColor: ForestColors.sky.withValues(alpha: .22),
                  child: Text(short.emoji, style: const TextStyle(fontSize: 24)),
                ),
                title: Text(short.title,
                    style: const TextStyle(fontWeight: FontWeight.w900)),
                subtitle: Text(
                    '${short.category} · ${short.age} · ${short.hasVideo ? 'Video' : 'Animated'}'),
                onTap: onEdit,
              ),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('Visible',
                          style: TextStyle(fontWeight: FontWeight.w700)),
                      Switch(
                        value: short.visible,
                        onChanged: (value) => state.saveKidShort(
                          short.copyWith(visible: value),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('Featured',
                          style: TextStyle(fontWeight: FontWeight.w700)),
                      Switch(
                        value: short.featured,
                        onChanged: (value) => state.saveKidShort(
                          short.copyWith(featured: value),
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    tooltip: 'Move earlier',
                    constraints:
                        const BoxConstraints.tightFor(width: 40, height: 40),
                    onPressed: position > 0 ? () => onMove(-1) : null,
                    icon: const Icon(Icons.arrow_upward_rounded),
                  ),
                  IconButton(
                    tooltip: 'Move later',
                    constraints:
                        const BoxConstraints.tightFor(width: 40, height: 40),
                    onPressed:
                        position < count - 1 ? () => onMove(1) : null,
                    icon: const Icon(Icons.arrow_downward_rounded),
                  ),
                  IconButton(
                    tooltip: 'Delete Short',
                    constraints:
                        const BoxConstraints.tightFor(width: 40, height: 40),
                    onPressed: onDelete,
                    icon: const Icon(Icons.delete_outline_rounded),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
}

class _KidShortEditor extends StatefulWidget {
  const _KidShortEditor({this.short});

  final KidShort? short;

  @override
  State<_KidShortEditor> createState() => _KidShortEditorState();
}

class _KidShortEditorState extends State<_KidShortEditor> {
  late final TextEditingController _title =
      TextEditingController(text: widget.short?.title ?? '');
  late final TextEditingController _hindi =
      TextEditingController(text: widget.short?.hindiTitle ?? '');
  late final TextEditingController _emoji =
      TextEditingController(text: widget.short?.emoji ?? '🌟');
  late final TextEditingController _englishLines = TextEditingController(
      text: widget.short?.englishLines.join('\n') ?? '');
  late final TextEditingController _hindiLines =
      TextEditingController(text: widget.short?.hindiLines.join('\n') ?? '');
  late final TextEditingController _url =
      TextEditingController(text: widget.short?.videoUrl ?? '');
  late String _category = widget.short?.category ?? shortCategories.first;
  late String _age = widget.short?.age ?? '3-4';
  String _localPath = '';
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _localPath = widget.short?.localVideoPath ?? '';
  }

  @override
  void dispose() {
    _title.dispose();
    _hindi.dispose();
    _emoji.dispose();
    _englishLines.dispose();
    _hindiLines.dispose();
    _url.dispose();
    super.dispose();
  }

  Future<void> _pickVideo() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final picked = await ImagePicker().pickVideo(
        source: ImageSource.gallery,
        maxDuration: const Duration(minutes: 5),
      );
      if (picked == null || !mounted) return;
      if (!picked.name.toLowerCase().endsWith('.mp4')) {
        setState(() => _error = 'Choose an MP4 video file.');
        return;
      }
      final folder = await getApplicationDocumentsDirectory();
      final shortName =
          picked.name.replaceAll(RegExp(r'[^A-Za-z0-9._-]'), '_');
      final saved = await File(picked.path).copy(
        '${folder.path}/little-genius-${DateTime.now().millisecondsSinceEpoch}-$shortName',
      );
      if (!mounted) return;
      setState(() {
        _localPath = saved.path;
        _url.clear();
      });
    } on PlatformException catch (error) {
      if (mounted) setState(() => _error = error.message ?? error.code);
    } on MissingPluginException {
      if (mounted) {
        setState(() => _error = 'Video selection is unavailable on this device.');
      }
    } on FileSystemException catch (error) {
      if (mounted) setState(() => _error = error.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _save() {
    if (_title.text.trim().isEmpty || _hindi.text.trim().isEmpty) {
      setState(() => _error = 'Enter the English and Hindi titles.');
      return;
    }
    final url = _url.text.trim();
    if (url.isNotEmpty) {
      final uri = Uri.tryParse(url);
      if (uri == null ||
          uri.scheme.toLowerCase() != 'https' ||
          uri.host.isEmpty) {
        setState(() => _error = 'Enter a valid https video URL.');
        return;
      }
    }
    final english = _englishLines.text
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();
    final hindi = _hindiLines.text
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();
    if (english.isEmpty || hindi.isEmpty) {
      setState(() => _error = 'Add at least one English and Hindi narration line.');
      return;
    }
    final id = widget.short?.id ??
        'custom-short-${DateTime.now().microsecondsSinceEpoch}';
    Navigator.pop(
      context,
      KidShort(
        id: id,
        title: _title.text.trim(),
        hindiTitle: _hindi.text.trim(),
        category: _category,
        age: _age,
        emoji: _emoji.text.trim().isEmpty ? '🌟' : _emoji.text.trim(),
        englishLines: english,
        hindiLines: hindi,
        videoUrl: url,
        localVideoPath: url.isEmpty ? _localPath : '',
        visible: widget.short?.visible ?? true,
        featured: widget.short?.featured ?? false,
        builtIn: widget.short?.builtIn ?? false,
        order: widget.short?.order ?? 999,
      ),
    );
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        title: Text(widget.short == null ? 'Create a Kids Short' : 'Edit Kids Short'),
        content: SizedBox(
          width: 540,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: _title,
                  decoration: const InputDecoration(labelText: 'Video title · English'),
                ),
                TextField(
                  controller: _hindi,
                  decoration: const InputDecoration(labelText: 'Video title · Hindi'),
                ),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        isExpanded: true,
                        initialValue: _category,
                        decoration: const InputDecoration(labelText: 'Category'),
                        items: shortCategories
                            .map((category) => DropdownMenuItem(
                                value: category, child: Text(category)))
                            .toList(),
                        onChanged: (value) => setState(
                            () => _category = value ?? _category),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        isExpanded: true,
                        initialValue: _age,
                        decoration:
                            const InputDecoration(labelText: 'Target age'),
                        items: _ages
                            .map((age) => DropdownMenuItem(
                                value: age, child: Text(age)))
                            .toList(),
                        onChanged: (value) =>
                            setState(() => _age = value ?? _age),
                      ),
                    ),
                  ],
                ),
                TextField(
                  controller: _emoji,
                  decoration: const InputDecoration(
                      labelText: 'Thumbnail emoji',
                      helperText: 'Choose a friendly emoji such as ⛵ or 🦊.'),
                ),
                TextField(
                  controller: _englishLines,
                  minLines: 2,
                  maxLines: 5,
                  decoration: const InputDecoration(
                      labelText: 'English narration (one subtitle per line)'),
                ),
                TextField(
                  controller: _hindiLines,
                  minLines: 2,
                  maxLines: 5,
                  decoration: const InputDecoration(
                      labelText: 'Hindi narration (one subtitle per line)'),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: _busy ? null : _pickVideo,
                  icon: const Icon(Icons.video_file_rounded),
                  label: Text(_busy
                      ? 'Copying video…'
                      : _localPath.isEmpty
                          ? 'Upload MP4 from device'
                          : 'Replace selected MP4'),
                ),
                if (_localPath.isNotEmpty)
                  Text('Saved on this device: ${_localPath.split('/').last}',
                      maxLines: 1, overflow: TextOverflow.ellipsis),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 7),
                  child: Text('or use an HTTPS video stream URL'),
                ),
                TextField(
                  controller: _url,
                  keyboardType: TextInputType.url,
                  onChanged: (value) {
                    if (value.isNotEmpty && _localPath.isNotEmpty) {
                      setState(() => _localPath = '');
                    }
                  },
                  decoration: const InputDecoration(
                      labelText: 'Video stream URL',
                      hintText: 'https://example.com/clip.mp4'),
                ),
                if (_error != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(_error!,
                        style: const TextStyle(color: Colors.red)),
                  ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: _busy ? null : _save,
            child: const Text('Save Short'),
          ),
        ],
      );
}
