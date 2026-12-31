import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_state.dart';

class ForestColors {
  static const ink = Color(0xFF1E293B);
  static const leaf = Color(0xFF34D399);
  static const cream = Color(0xFFFFFDF7);
  static const coral = Color(0xFFFF785A);
  static const lemon = Color(0xFFFFB800);
  static const sky = Color(0xFF38BDF8);
  static const lilac = Color(0xFFBBA6F5);
  static const mint = Color(0xFF34D399);
  static const peach = Color(0xFFFFD3AF);
}

Color pageColorFor(AppState state) => switch (state.themeId) {
      'theme-meadow' => const Color(0xFFFFF1C7),
      'theme-ocean' => const Color(0xFFDFF4FF),
      _ => ForestColors.cream,
    };

LinearGradient forestGradient([Color? color]) => LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        color ?? ForestColors.leaf,
        color == null ? const Color(0xFF65A96F) : Color.lerp(color, Colors.white, .18)!,
      ],
    );

class PlayfulButton extends StatefulWidget {
  const PlayfulButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.color = ForestColors.coral,
    this.textColor = Colors.white,
    this.height = 58,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final Color color;
  final Color textColor;
  final double height;

  @override
  State<PlayfulButton> createState() => _PlayfulButtonState();
}

class _PlayfulButtonState extends State<PlayfulButton> {
  bool pressed = false;

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTapDown: widget.onPressed == null ? null : (_) => setState(() => pressed = true),
        onTapCancel: () => setState(() => pressed = false),
        onTapUp: widget.onPressed == null
            ? null
            : (_) {
                setState(() => pressed = false);
                unawaited(SystemSound.play(SystemSoundType.click));
                widget.onPressed?.call();
              },
        child: AnimatedScale(
          scale: pressed ? .95 : 1,
          duration: const Duration(milliseconds: 110),
          curve: Curves.easeOutBack,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 140),
            height: widget.height,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: widget.onPressed == null ? Colors.grey.shade400 : widget.color,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: Colors.white.withValues(alpha: .75), width: 2),
              boxShadow: [
                BoxShadow(
                  color: (widget.onPressed == null ? Colors.grey : widget.color)
                      .withValues(alpha: pressed ? .08 : .32),
                  blurRadius: pressed ? 2 : 0,
                  offset: Offset(0, pressed ? 2 : 6),
                ),
              ],
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (widget.icon != null) ...[
                    Icon(widget.icon, color: widget.textColor),
                    const SizedBox(width: 8),
                  ],
                  Text(
                    widget.label,
                    style: TextStyle(
                      color: widget.textColor,
                      fontSize: 17,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
}

class KidCard extends StatelessWidget {
  const KidCard({
    super.key,
    required this.child,
    this.color,
    this.onTap,
    this.padding = const EdgeInsets.all(18),
  });

  final Widget child;
  final Color? color;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final card = AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      padding: padding,
      decoration: BoxDecoration(
        gradient: color == null ? forestGradient() : null,
        color: color,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white.withValues(alpha: .85), width: 2),
        boxShadow: [
          BoxShadow(
            color: ForestColors.ink.withValues(alpha: .08),
            blurRadius: 16,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: child,
    );
    if (onTap == null) return card;
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(28),
      child: InkWell(
        borderRadius: BorderRadius.circular(28),
        onTap: onTap,
        child: card,
      ),
    );
  }
}

class ParentGate {
  static Future<bool> show(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => const _ParentGateDialog(),
    );
    return result ?? false;
  }
}

class _ParentGateDialog extends StatefulWidget {
  const _ParentGateDialog();

  @override
  State<_ParentGateDialog> createState() => _ParentGateDialogState();
}

class _ParentGateDialogState extends State<_ParentGateDialog> {
  final answerController = TextEditingController();

  @override
  void dispose() {
    answerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        backgroundColor: ForestColors.cream,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        title: const Text('Grown-up check 🔐'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Please ask a grown-up to solve this before leaving play.'),
            const SizedBox(height: 12),
            const Text('18 + 24 = ?',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
            TextField(
              controller: answerController,
              autofocus: true,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Grown-up answer'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Stay here'),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.pop(context, answerController.text.trim() == '42'),
            child: const Text('Continue'),
          ),
        ],
      );
}

Future<void> showCelebration(
  BuildContext context, {
  required String title,
  required String message,
  String reward = '⭐',
}) async {
  await showDialog<void>(
    context: context,
    barrierDismissible: true,
    builder: (_) => CelebrationDialog(title: title, message: message, reward: reward),
  );
}

class CelebrationDialog extends StatefulWidget {
  const CelebrationDialog({
    super.key,
    required this.title,
    required this.message,
    required this.reward,
  });

  final String title;
  final String message;
  final String reward;

  @override
  State<CelebrationDialog> createState() => _CelebrationDialogState();
}

class _CelebrationDialogState extends State<CelebrationDialog>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..forward();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Dialog(
        backgroundColor: Colors.transparent,
        child: AnimatedBuilder(
          animation: controller,
          builder: (context, _) => Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              for (var i = 0; i < 12; i++)
                Positioned(
                  top: 100 + math.sin(i * math.pi / 6) * 112 * controller.value,
                  left: 150 + math.cos(i * math.pi / 6) * 128 * controller.value,
                  child: Opacity(
                    opacity: 1 - controller.value * .65,
                    child: Transform.rotate(
                      angle: i * .7,
                      child: Text(
                        i.isEven ? '⭐' : '✨',
                        style: TextStyle(fontSize: 17 + (i % 3) * 6),
                      ),
                    ),
                  ),
                ),
              Transform.scale(
                scale: Curves.elasticOut.transform(controller.value),
                child: Container(
                  padding: const EdgeInsets.all(26),
                  decoration: BoxDecoration(
                    color: ForestColors.cream,
                    borderRadius: BorderRadius.circular(32),
                    border: Border.all(color: Colors.white, width: 3),
                    boxShadow: const [
                      BoxShadow(color: Color(0x44333D4A), blurRadius: 28, offset: Offset(0, 12)),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(widget.reward, style: const TextStyle(fontSize: 64)),
                      const SizedBox(height: 8),
                      Text(widget.title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900, color: ForestColors.ink)),
                      const SizedBox(height: 8),
                      Text(widget.message, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, color: ForestColors.ink)),
                      const SizedBox(height: 20),
                      PlayfulButton(
                        label: 'Yay!',
                        onPressed: () => Navigator.pop(context),
                        color: ForestColors.leaf,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
}

class SectionHeading extends StatelessWidget {
  const SectionHeading(this.title, {super.key, this.subtitle, this.emoji});

  final String title;
  final String? subtitle;
  final String? emoji;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                if (emoji != null) ...[
                  Text(emoji!, style: const TextStyle(fontSize: 26)),
                  const SizedBox(width: 8),
                ],
                Expanded(
                  child: Text(title, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w900, color: ForestColors.ink)),
                ),
              ],
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 4),
              Text(subtitle!, style: TextStyle(color: ForestColors.ink.withValues(alpha: .72), fontSize: 14)),
            ],
          ],
        ),
      );
}
