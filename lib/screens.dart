import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'app_state.dart';
import 'content.dart';
import 'kid_widgets.dart';
import 'kids_shorts_screen.dart';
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
              seedColor: ForestColors.coral,
              primary: ForestColors.coral,
              secondary: ForestColors.sky,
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
    return Scaffold(
      backgroundColor: ForestColors.cream,
      body: Stack(
        children: [
          const Positioned.fill(child: _PastelCornerBlobs()),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Column(
                    children: [
                      const _BrandHeader(),
                      const SizedBox(height: 18),
                      const _WelcomeMascot(),
                      const SizedBox(height: 18),
                      const Text(
                        'Play, Learn & Grow!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 34,
                          height: 1.05,
                          fontWeight: FontWeight.w900,
                          color: ForestColors.ink,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Fun games, stories, and creativity designed for curious young minds ages 2–6.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          height: 1.45,
                          color: ForestColors.ink,
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _PageDot(active: true),
                          _PageDot(active: false),
                          _PageDot(active: false),
                        ],
                      ),
                      const SizedBox(height: 22),
                      SizedBox(
                        width: double.infinity,
                        child: PlayfulButton(
                          label: 'Get Started',
                          icon: Icons.arrow_forward_rounded,
                          height: 62,
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ParentSignUpScreen(state: state),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size.fromHeight(56),
                            foregroundColor: ForestColors.ink,
                            side: BorderSide(
                                color: ForestColors.ink.withValues(alpha: .18)),
                            shape: const StadiumBorder(),
                          ),
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ParentLoginScreen(state: state),
                            ),
                          ),
                          child: const Text('I Have an Account · Log In',
                              style: TextStyle(fontWeight: FontWeight.w800)),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextButton.icon(
                        style: TextButton.styleFrom(
                          backgroundColor: const Color(0x141E293B),
                          foregroundColor: ForestColors.ink,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 22, vertical: 12),
                          shape: const StadiumBorder(),
                        ),
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => AdminLoginPortal(state: state),
                          ),
                        ),
                        icon: const Icon(Icons.admin_panel_settings_rounded),
                        label: const Text('Admin Login',
                            style: TextStyle(fontWeight: FontWeight.w900)),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'For Parents · Kid-Safe Privacy Policy',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 12, color: Color(0xFF64748B)),
                      ),
                      TextButton(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => KidShell(state: state),
                          ),
                        ),
                        child: const Text('Try a Guest Adventure'),
                      ),
                    ],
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

class _BrandHeader extends StatelessWidget {
  const _BrandHeader({this.showBack = false});

  final bool showBack;

  @override
  Widget build(BuildContext context) => Row(
        children: [
          if (showBack)
            IconButton.filledTonal(
              onPressed: () => Navigator.maybePop(context),
              icon: const Icon(Icons.arrow_back_rounded),
            )
          else
            const Icon(Icons.auto_awesome_rounded,
                color: ForestColors.leaf, size: 30),
          if (showBack) const SizedBox(width: 8),
          const Expanded(
            child: Text('Little Genius',
                style: TextStyle(
                    color: ForestColors.ink,
                    fontSize: 19,
                    fontWeight: FontWeight.w900)),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
            decoration: BoxDecoration(
              color: ForestColors.mint.withValues(alpha: .18),
              borderRadius: BorderRadius.circular(30),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.verified_user_rounded,
                    color: Color(0xFF159B69), size: 16),
                SizedBox(width: 5),
                Text('Kid-Safe',
                    style: TextStyle(
                        color: ForestColors.ink,
                        fontWeight: FontWeight.w800,
                        fontSize: 12)),
              ],
            ),
          ),
        ],
      );
}

class _PageDot extends StatelessWidget {
  const _PageDot({required this.active});

  final bool active;

  @override
  Widget build(BuildContext context) => Container(
        width: active ? 22 : 8,
        height: 8,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: active ? ForestColors.lemon : const Color(0xFFD7DEE8),
          borderRadius: BorderRadius.circular(20),
        ),
      );
}

class _PastelCornerBlobs extends StatelessWidget {
  const _PastelCornerBlobs();

  @override
  Widget build(BuildContext context) => CustomPaint(
        painter: _CornerBlobPainter(),
        child: const SizedBox.expand(),
      );
}

class _CornerBlobPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    paint.color = ForestColors.sky.withValues(alpha: .12);
    canvas.drawCircle(Offset(-15, 28), 110, paint);
    paint.color = ForestColors.mint.withValues(alpha: .13);
    canvas.drawCircle(Offset(size.width + 28, size.height - 38), 128, paint);
    paint.color = ForestColors.lemon.withValues(alpha: .12);
    canvas.drawCircle(Offset(size.width + 10, 8), 72, paint);
  }

  @override
  bool shouldRepaint(covariant _CornerBlobPainter oldDelegate) => false;
}

class _WelcomeMascot extends StatelessWidget {
  const _WelcomeMascot();

  @override
  Widget build(BuildContext context) => SizedBox(
        width: 235,
        height: 215,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
                left: 18,
                top: 18,
                child: Text('✦',
                    style: TextStyle(
                        fontSize: 22,
                        color: ForestColors.lemon.withValues(alpha: .9)))),
            const Positioned(
                right: 12,
                top: 40,
                child: Text('🔤', style: TextStyle(fontSize: 32))),
            const Positioned(
                left: 12,
                bottom: 35,
                child: Text('☁️', style: TextStyle(fontSize: 34))),
            const Positioned(
                right: 10,
                bottom: 22,
                child: Text('🖌️', style: TextStyle(fontSize: 34))),
            CustomPaint(
              size: const Size(144, 158),
              painter: _MascotPainter(),
            ),
          ],
        ),
      );
}

class _MascotPainter extends CustomPainter {
  const _MascotPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final center = Offset(size.width / 2, size.height / 2 + 12);
    paint.color = const Color(0xFFFFC66E);
    canvas.drawOval(
        Rect.fromCenter(center: center, width: 112, height: 118), paint);
    paint.color = const Color(0xFFDB8D54);
    canvas.drawCircle(Offset(center.dx - 34, center.dy - 42), 19, paint);
    canvas.drawCircle(Offset(center.dx + 34, center.dy - 42), 19, paint);
    paint.color = Colors.white;
    canvas.drawCircle(Offset(center.dx - 19, center.dy - 4), 7, paint);
    canvas.drawCircle(Offset(center.dx + 19, center.dy - 4), 7, paint);
    paint.color = ForestColors.ink;
    canvas.drawCircle(Offset(center.dx - 18, center.dy - 4), 3, paint);
    canvas.drawCircle(Offset(center.dx + 20, center.dy - 4), 3, paint);
    paint.color = const Color(0xFFFF785A);
    canvas.drawCircle(Offset(center.dx, center.dy + 12), 6, paint);
    final smile = Path()
      ..moveTo(center.dx - 13, center.dy + 22)
      ..quadraticBezierTo(center.dx, center.dy + 38, center.dx + 13, center.dy + 22);
    canvas.drawPath(
      smile,
      Paint()
        ..color = ForestColors.ink
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round,
    );
    final arm = Path()
      ..moveTo(center.dx + 45, center.dy + 22)
      ..quadraticBezierTo(center.dx + 75, center.dy - 28, center.dx + 70, center.dy - 50);
    canvas.drawPath(
      arm,
      Paint()
        ..color = const Color(0xFFFFC66E)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 12
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawCircle(Offset(center.dx + 70, center.dy - 51), 9,
        Paint()..color = const Color(0xFFFFC66E));
  }

  @override
  bool shouldRepaint(covariant _MascotPainter oldDelegate) => false;
}

class ParentSignUpScreen extends StatefulWidget {
  const ParentSignUpScreen({super.key, required this.state});

  final AppState state;

  @override
  State<ParentSignUpScreen> createState() => _ParentSignUpScreenState();
}

class _ParentSignUpScreenState extends State<ParentSignUpScreen> {
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  bool showPassword = false;

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    password.dispose();
    super.dispose();
  }

  bool get strongPassword =>
      password.text.length >= 8 &&
      RegExp(r'[A-Z]').hasMatch(password.text) &&
      RegExp(r'[a-z]').hasMatch(password.text) &&
      RegExp(r'\d').hasMatch(password.text);

  Future<void> _createAccount() async {
    if (name.text.trim().isEmpty ||
        !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
            .hasMatch(email.text.trim()) ||
        !strongPassword) {
      return;
    }
    await widget.state.saveParentAccount(
      name: name.text,
      email: email.text,
    );
    if (!mounted) return;
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ChildSetupScreen(
          state: widget.state,
          parentName: name.text.trim(),
          parentEmail: email.text.trim(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: ForestColors.cream,
        body: Stack(
          children: [
            const Positioned.fill(child: _PastelCornerBlobs()),
            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 470),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const _BrandHeader(showBack: true),
                        const SizedBox(height: 18),
                        const Center(
                          child: SizedBox(
                            height: 96,
                            width: 100,
                            child: CustomPaint(painter: _MascotPainter()),
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text('Create Parent Account',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 27,
                                fontWeight: FontWeight.w900,
                                color: ForestColors.ink)),
                        const SizedBox(height: 6),
                        const Text(
                          'Set up a safe account to manage your child’s learning.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Color(0xFF64748B)),
                        ),
                        const SizedBox(height: 20),
                        _WarmInput(
                          controller: name,
                          label: 'Parent Full Name',
                          icon: Icons.person_outline_rounded,
                          onChanged: (_) => setState(() {}),
                        ),
                        const SizedBox(height: 11),
                        _WarmInput(
                          controller: email,
                          label: 'Email Address',
                          icon: Icons.mail_outline_rounded,
                          keyboardType: TextInputType.emailAddress,
                          onChanged: (_) => setState(() {}),
                        ),
                        const SizedBox(height: 11),
                        _WarmInput(
                          controller: password,
                          label: 'Create Password',
                          icon: Icons.lock_outline_rounded,
                          obscureText: !showPassword,
                          onChanged: (_) => setState(() {}),
                          suffix: IconButton(
                            tooltip: showPassword ? 'Hide password' : 'Show password',
                            onPressed: () =>
                                setState(() => showPassword = !showPassword),
                            icon: Icon(showPassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined),
                          ),
                        ),
                        const SizedBox(height: 7),
                        Row(
                          children: [
                            Icon(
                              strongPassword
                                  ? Icons.check_circle_rounded
                                  : Icons.info_outline_rounded,
                              color: strongPassword
                                  ? const Color(0xFF159B69)
                                  : const Color(0xFF94A3B8),
                              size: 18,
                            ),
                            const SizedBox(width: 7),
                            Expanded(
                              child: Text(
                                strongPassword
                                    ? 'Strong password'
                                    : 'Use 8+ characters, uppercase, lowercase & a number',
                                style: TextStyle(
                                  color: strongPassword
                                      ? const Color(0xFF159B69)
                                      : const Color(0xFF64748B),
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: PlayfulButton(
                            label: 'Create Account',
                            onPressed: _createAccount,
                          ),
                        ),
                        const SizedBox(height: 14),
                        const _OrDivider(label: 'or continue with'),
                        const SizedBox(height: 8),
                        OutlinedButton.icon(
                          onPressed: () => _showLocalOnlyNotice(context),
                          icon: const Icon(Icons.g_mobiledata_rounded, size: 28),
                          label: const Text('Continue with Google'),
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size.fromHeight(50),
                            shape: const StadiumBorder(),
                            foregroundColor: ForestColors.ink,
                          ),
                        ),
                        const SizedBox(height: 14),
                        TextButton(
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  ParentLoginScreen(state: widget.state),
                            ),
                          ),
                          child: const Text('Already have an account? Log In'),
                        ),
                        const Text(
                          'Your parent profile stays on this device. Choose a Parent PIN in setup to protect grown-up settings.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 11, color: Color(0xFF64748B)),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
}

void _showLocalOnlyNotice(BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
        content: Text('Online sign-in is not configured for this local app.')),
  );
}

class ParentLoginScreen extends StatefulWidget {
  const ParentLoginScreen({super.key, required this.state});

  final AppState state;

  @override
  State<ParentLoginScreen> createState() => _ParentLoginScreenState();
}

class _ParentLoginScreenState extends State<ParentLoginScreen> {
  final email = TextEditingController();
  final pin = TextEditingController();
  bool showPassword = false;
  String? error;

  @override
  void dispose() {
    email.dispose();
    pin.dispose();
    super.dispose();
  }

  Future<void> _logIn() async {
    if (!widget.state.parentLoginMatches(email.text, pin.text)) {
      setState(() => error = 'Check your parent email and 4-digit Parent PIN.');
      return;
    }
    await Navigator.pushAndRemoveUntil<void>(
      context,
      MaterialPageRoute(builder: (_) => KidShell(state: widget.state)),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: ForestColors.cream,
        body: Stack(
          children: [
            const Positioned.fill(child: _PastelCornerBlobs()),
            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 470),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const _BrandHeader(showBack: true),
                        const SizedBox(height: 26),
                        const Center(
                          child: SizedBox(
                            height: 112,
                            width: 112,
                            child: CustomPaint(painter: _MascotPainter()),
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text('Welcome Back!',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.w900,
                                color: ForestColors.ink)),
                        const SizedBox(height: 6),
                        const Text(
                          'Log in to continue your child’s adventure.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Color(0xFF64748B)),
                        ),
                        const SizedBox(height: 22),
                        _WarmInput(
                          controller: email,
                          label: 'Email or Phone',
                          icon: Icons.mail_outline_rounded,
                          keyboardType: TextInputType.emailAddress,
                        ),
                        const SizedBox(height: 12),
                        _WarmInput(
                          controller: pin,
                          label: 'Password or Parent PIN',
                          icon: Icons.lock_outline_rounded,
                          obscureText: !showPassword,
                          keyboardType: TextInputType.number,
                          suffix: IconButton(
                            tooltip: showPassword ? 'Hide password' : 'Show password',
                            onPressed: () =>
                                setState(() => showPassword = !showPassword),
                            icon: Icon(showPassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined),
                          ),
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () => setState(() => error =
                                'Use the Parent PIN set during child setup.'),
                            child: const Text('Forgot Password?'),
                          ),
                        ),
                        if (error != null)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Text(error!,
                                style: const TextStyle(color: Colors.red)),
                          ),
                        PlayfulButton(
                          label: 'Log In',
                          icon: Icons.login_rounded,
                          onPressed: _logIn,
                        ),
                        const SizedBox(height: 12),
                        const _OrDivider(label: 'or'),
                        OutlinedButton.icon(
                          onPressed: () => _showLocalOnlyNotice(context),
                          icon: const Icon(Icons.g_mobiledata_rounded, size: 28),
                          label: const Text('Continue with Google'),
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size.fromHeight(50),
                            shape: const StadiumBorder(),
                          ),
                        ),
                        const SizedBox(height: 15),
                        const Chip(
                          avatar: Icon(Icons.lock_rounded,
                              color: ForestColors.leaf, size: 18),
                          label: Text('Parents Only · Kid-Safe Login'),
                          backgroundColor: Color(0x1A34D399),
                          side: BorderSide.none,
                        ),
                        TextButton(
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  ParentSignUpScreen(state: widget.state),
                            ),
                          ),
                          child: const Text('New to Little Genius? Sign Up'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
}

class _WarmInput extends StatelessWidget {
  const _WarmInput({
    required this.controller,
    required this.label,
    required this.icon,
    this.keyboardType,
    this.obscureText = false,
    this.suffix,
    this.onChanged,
  });

  final TextEditingController controller;
  final String label;
  final IconData icon;
  final TextInputType? keyboardType;
  final bool obscureText;
  final Widget? suffix;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) => TextField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        onChanged: onChanged,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: ForestColors.leaf),
          suffixIcon: suffix,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: const BorderSide(color: Color(0xFFE7EAF0)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide:
                const BorderSide(color: ForestColors.sky, width: 1.7),
          ),
        ),
      );
}

class _OrDivider extends StatelessWidget {
  const _OrDivider({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) => Row(
        children: [
          const Expanded(child: Divider()),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(label,
                style: const TextStyle(color: Color(0xFF64748B), fontSize: 12)),
          ),
          const Expanded(child: Divider()),
        ],
      );
}

class ChildSetupScreen extends StatefulWidget {
  const ChildSetupScreen({
    super.key,
    required this.state,
    required this.parentName,
    required this.parentEmail,
  });

  final AppState state;
  final String parentName;
  final String parentEmail;

  @override
  State<ChildSetupScreen> createState() => _ChildSetupScreenState();
}

class _ChildSetupScreenState extends State<ChildSetupScreen> {
  int step = 0;
  late final name = TextEditingController(text: widget.state.childName);
  late int age = widget.state.childAge.clamp(2, 9).toInt();
  late String avatar = widget.state.avatarId;
  late String language = widget.state.preferredLanguage;
  late String screenTime = widget.state.screenTimeLimit == 'Off'
      ? '30m'
      : widget.state.screenTimeLimit;
  String pin = '';
  bool consent = false;
  final interests = <String>{};
  static const interestOptions = [
    ('Reading', Icons.menu_book_rounded),
    ('Math Puzzles', Icons.extension_rounded),
    ('Drawing', Icons.brush_rounded),
    ('Music', Icons.music_note_rounded),
    ('Science', Icons.science_rounded),
    ('Stories', Icons.auto_stories_rounded),
  ];
  static const avatarOptions = [
    ('avatar-fox', '🦊', 'Fox'),
    ('avatar-rabbit', '🐰', 'Bunny'),
    ('avatar-bear', '🐻', 'Panda'),
    ('avatar-owl', '🐱', 'Space Cat'),
    ('avatar-hero', '🚀', 'Astronaut'),
    ('avatar-unicorn', '🦕', 'Dino'),
  ];

  @override
  void dispose() {
    name.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    if (!consent || (pin.length != 4 && pin != '')) return;
    await widget.state.saveChildSetup(
      name: name.text,
      age: age,
      avatar: avatar,
      interests: interests,
      language: language,
      screenTimeLimit: screenTime,
      pin: pin.isEmpty ? '1234' : pin,
    );
    if (!mounted) return;
    await Navigator.pushAndRemoveUntil<void>(
      context,
      MaterialPageRoute(builder: (_) => KidShell(state: widget.state)),
      (_) => false,
    );
  }

  void _addDigit(String digit) {
    if (pin.length < 4) setState(() => pin += digit);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: ForestColors.cream,
        body: Stack(
          children: [
            const Positioned.fill(child: _PastelCornerBlobs()),
            SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 4, 18, 8),
                    child: Row(
                      children: [
                        IconButton.filledTonal(
                          onPressed: step == 0
                              ? () => Navigator.maybePop(context)
                              : () => setState(() => step--),
                          icon: const Icon(Icons.arrow_back_rounded),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: LinearProgressIndicator(
                              value: (step + 1) / 3,
                              minHeight: 10,
                              color: step == 2
                                  ? ForestColors.mint
                                  : ForestColors.lemon,
                              backgroundColor: const Color(0xFFE9EDF2),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Chip(
                          label: Text('Step ${step + 1} of 3'),
                          backgroundColor: Colors.white,
                          side: BorderSide.none,
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      child: _stepBody(),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(22, 8, 22, 16),
                    child: SizedBox(
                      width: double.infinity,
                      child: step < 2
                          ? PlayfulButton(
                              key: const ValueKey('setup-next'),
                              label: 'Next',
                              icon: Icons.arrow_forward_rounded,
                              onPressed: step == 0 && name.text.trim().isEmpty
                                  ? null
                                  : () => setState(() => step++),
                            )
                          : PlayfulButton(
                              key: const ValueKey('setup-finish'),
                              label: 'Finish & Start Playing!',
                              icon: Icons.celebration_rounded,
                              color: ForestColors.mint,
                              textColor: ForestColors.ink,
                              onPressed: consent &&
                                      (pin.isEmpty || pin.length == 4)
                                  ? _finish
                                  : null,
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );

  Widget _stepBody() {
    if (step == 0) {
      return ListView(
        key: const ValueKey('setup-age'),
        padding: const EdgeInsets.fromLTRB(22, 4, 22, 12),
        children: [
          Row(
            children: [
              const Expanded(
                child: Text('Who is playing today?',
                    style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                        color: ForestColors.ink)),
              ),
              IconButton.filledTonal(
                tooltip: 'Hear this question',
                onPressed: () => unawaited(widget.state
                    .speak('Who is playing today? Choose your name and age.')),
                icon: const Icon(Icons.volume_up_rounded),
              ),
            ],
          ),
          const SizedBox(height: 8),
          _WarmInput(
            controller: name,
            label: 'Child’s First Name',
            icon: Icons.star_rounded,
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 18),
          Text('How old is ${name.text.isEmpty ? 'your child' : name.text}?',
              style: const TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 18,
                  color: ForestColors.ink)),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 4,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.16,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: List.generate(8, (index) => index + 2)
                .map((value) => _AgeCard(
                      age: value,
                      selected: age == value,
                      onTap: () => setState(() => age = value),
                    ))
                .toList(),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
            decoration: BoxDecoration(
              color: ForestColors.sky.withValues(alpha: .16),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Text(
              '💡 Activities will match ${name.text.isEmpty ? 'your child' : name.text}’s age ($age years).',
              style: const TextStyle(
                  color: ForestColors.ink, fontWeight: FontWeight.w700),
            ),
          ),
          Center(
            child: TextButton(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                    content: Text('You can add another child in Parent Settings.')),
              ),
              child: const Text('+ Add Another Child Later'),
            ),
          ),
        ],
      );
    }
    if (step == 1) {
      return ListView(
        key: const ValueKey('setup-interests'),
        padding: const EdgeInsets.fromLTRB(22, 4, 22, 12),
        children: [
          Text('Make it yours, ${name.text}!',
              style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w900,
                  color: ForestColors.ink)),
          const SizedBox(height: 5),
          const Text('Choose a buddy, favorite topics & daily limits.',
              style: TextStyle(color: Color(0xFF64748B))),
          const SizedBox(height: 18),
          const Text('Pick an Avatar',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900)),
          const SizedBox(height: 10),
          SizedBox(
            height: 108,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: avatarOptions.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final option = avatarOptions[index];
                final selected = avatar == option.$1;
                return InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => setState(() => avatar = option.$1),
                  child: Container(
                    width: 90,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: selected ? ForestColors.coral : Colors.white,
                        width: selected ? 3 : 1,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(option.$2,
                            style: const TextStyle(fontSize: 36)),
                        Text(option.$3,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontSize: 11, fontWeight: FontWeight.w700)),
                        if (selected)
                          const Icon(Icons.check_circle_rounded,
                              color: ForestColors.coral, size: 17),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 18),
          const Text('Favorite Interests',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: interestOptions.map((option) {
              final selected = interests.contains(option.$1);
              final colors = [
                ForestColors.sky,
                ForestColors.coral,
                ForestColors.mint,
              ];
              return FilterChip(
                avatar: Icon(option.$2, size: 18),
                label: Text(option.$1),
                selected: selected,
                selectedColor: colors[interestOptions.indexOf(option) % 3]
                    .withValues(alpha: .35),
                onSelected: (value) => setState(() {
                  if (value) {
                    interests.add(option.$1);
                  } else {
                    interests.remove(option.$1);
                  }
                }),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          KidCard(
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('More Details',
                    style: TextStyle(fontWeight: FontWeight.w900)),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  initialValue: language,
                  decoration: const InputDecoration(labelText: 'Language'),
                  items: const [
                    DropdownMenuItem(
                        value: 'English + हिन्दी',
                        child: Text('English + हिन्दी')),
                    DropdownMenuItem(
                        value: 'English', child: Text('English')),
                    DropdownMenuItem(value: 'हिन्दी', child: Text('हिन्दी')),
                  ],
                  onChanged: (value) =>
                      setState(() => language = value ?? language),
                ),
                const SizedBox(height: 12),
                const Text('Daily Screen Time',
                    style: TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 7),
                Wrap(
                  spacing: 7,
                  children: ['15m', '30m', '45m', '60m']
                      .map((limit) => ChoiceChip(
                            label: Text(limit),
                            selected: screenTime == limit,
                            onSelected: (_) =>
                                setState(() => screenTime = limit),
                          ))
                      .toList(),
                ),
              ],
            ),
          ),
        ],
      );
    }
    return ListView(
      key: const ValueKey('setup-pin'),
      padding: const EdgeInsets.fromLTRB(22, 4, 22, 12),
      children: [
        const Center(
          child: Icon(Icons.shield_rounded,
              color: ForestColors.mint, size: 78),
        ),
        const SizedBox(height: 5),
        const Text('Set a Parent PIN',
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.w900,
                color: ForestColors.ink)),
        const SizedBox(height: 7),
        const Text(
          'Keeps settings, purchases & screen limits safe from little hands.',
          textAlign: TextAlign.center,
          style: TextStyle(color: Color(0xFF64748B)),
        ),
        const SizedBox(height: 18),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            4,
            (index) => Container(
              width: 44,
              height: 50,
              margin: const EdgeInsets.symmetric(horizontal: 5),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                    color: index < pin.length
                        ? ForestColors.mint
                        : const Color(0xFFE2E8F0),
                    width: 2),
              ),
              child: Center(
                child: Text(
                  index < pin.length ? '●' : '',
                  style: const TextStyle(
                      color: ForestColors.mint, fontSize: 19),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Center(
          child: Wrap(
            alignment: WrapAlignment.center,
            spacing: 10,
            runSpacing: 10,
            children: [
              ...List.generate(9, (index) => index + 1).map(
                (digit) => _KeypadButton(
                  label: '$digit',
                  onTap: () => _addDigit('$digit'),
                ),
              ),
              _KeypadButton(
                label: '⌫',
                onTap: () => setState(() {
                  if (pin.isNotEmpty) pin = pin.substring(0, pin.length - 1);
                }),
              ),
              _KeypadButton(label: '0', onTap: () => _addDigit('0')),
              _KeypadButton(
                label: '✓',
                onTap: () => setState(() {
                  if (pin.length == 4) pin = '';
                }),
              ),
            ],
          ),
        ),
        Center(
          child: TextButton(
            onPressed: () => setState(() => pin = ''),
            child: const Text('Use default Parent PIN: 1234'),
          ),
        ),
        CheckboxListTile(
          value: consent,
          onChanged: (value) => setState(() => consent = value ?? false),
          controlAffinity: ListTileControlAffinity.leading,
          contentPadding: EdgeInsets.zero,
          title: const Text(
            'I am a parent or guardian and agree to the Kid-Safe Privacy Policy.',
            style: TextStyle(fontSize: 13),
          ),
        ),
      ],
    );
  }
}

class _AgeCard extends StatelessWidget {
  const _AgeCard({
    required this.age,
    required this.selected,
    required this.onTap,
  });

  final int age;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: selected ? ForestColors.lemon : Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
                color: selected ? ForestColors.ink : const Color(0xFFE2E8F0),
                width: selected ? 2.5 : 1),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withValues(alpha: .05),
                  blurRadius: 8,
                  offset: const Offset(0, 4))
            ],
          ),
          child: Stack(
            children: [
              Center(
                child: Text('$age',
                    style: const TextStyle(
                        color: ForestColors.ink,
                        fontSize: 27,
                        fontWeight: FontWeight.w900)),
              ),
              if (selected)
                const Positioned(
                  top: 4,
                  right: 5,
                  child: Icon(Icons.star_rounded,
                      size: 17, color: ForestColors.ink),
                ),
            ],
          ),
        ),
      );
}

class _KeypadButton extends StatelessWidget {
  const _KeypadButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => SizedBox(
        width: 72,
        height: 52,
        child: OutlinedButton(
          onPressed: onTap,
          style: OutlinedButton.styleFrom(
            foregroundColor: ForestColors.ink,
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16)),
          ),
          child: Text(label,
              style:
                  const TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
        ),
      );
}

class AdminConsoleScreen extends StatefulWidget {
  const AdminConsoleScreen({super.key, required this.state});

  final AppState state;

  @override
  State<AdminConsoleScreen> createState() => _AdminConsoleScreenState();
}

class _AdminConsoleScreenState extends State<AdminConsoleScreen> {
  int selectedTab = 0;
  bool loggingOut = false;

  Future<void> _logout() async {
    if (loggingOut) return;
    loggingOut = true;
    await Navigator.pushAndRemoveUntil<void>(
      context,
      MaterialPageRoute(
        builder: (_) => WelcomeScreen(state: widget.state),
      ),
      (_) => false,
    );
  }

  Future<void> _changePin() async {
    final pin = await showDialog<String>(
      context: context,
      builder: (_) => _ChangeAdminPinDialog(currentPin: widget.state.adminPin),
    );
    if (pin == null) return;
    await widget.state.setAdminPin(pin);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Admin PIN updated.')),
    );
  }

  Future<void> _backupRestore() async {
    final action = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Admin data backup'),
        content: const Text(
          'Export creates a copyable JSON backup. Import replaces Admin activities, modules, and parent controls on this device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          OutlinedButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Import'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Export'),
          ),
        ],
      ),
    );
    if (action == null || !mounted) return;
    if (action) {
      await showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Export JSON backup'),
          content: SizedBox(
            width: 520,
            child: SingleChildScrollView(
              child: SelectableText(widget.state.exportAdminData()),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Done'),
            ),
          ],
        ),
      );
      return;
    }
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

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildDashboard(),
      _buildUsers(),
      AdminDemoScreen(state: widget.state),
      _buildSettings(),
    ];
    return PopScope<void>(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) unawaited(_logout());
      },
      child: AnimatedBuilder(
        animation: widget.state,
        builder: (context, _) => Scaffold(
          backgroundColor: ForestColors.cream,
          appBar: AppBar(
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Little Genius',
                    style: TextStyle(fontSize: 17, height: 1.1)),
                Text(
                  selectedTab == 0
                      ? 'Admin Console'
                      : const ['Dashboard', 'Users', 'Content', 'Settings']
                          [selectedTab],
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            actions: [
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 13),
                child: Chip(
                  label: Text('Admin',
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.w800)),
                  backgroundColor: ForestColors.ink,
                  side: BorderSide.none,
                ),
              ),
              IconButton(
                tooltip: 'Notifications',
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('No pending admin alerts.')),
                ),
                icon: const Icon(Icons.notifications_none_rounded),
              ),
              IconButton(
                tooltip: 'Log out',
                onPressed: _logout,
                icon: const Icon(Icons.logout_rounded),
              ),
            ],
          ),
          body: IndexedStack(index: selectedTab, children: pages),
          bottomNavigationBar: NavigationBar(
            selectedIndex: selectedTab,
            onDestinationSelected: (value) =>
                setState(() => selectedTab = value),
            destinations: const [
              NavigationDestination(
                  icon: Icon(Icons.dashboard_outlined), label: 'Dashboard'),
              NavigationDestination(
                  icon: Icon(Icons.people_outline_rounded), label: 'Users'),
              NavigationDestination(
                  icon: Icon(Icons.library_books_outlined), label: 'Content'),
              NavigationDestination(
                  icon: Icon(Icons.settings_outlined), label: 'Settings'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDashboard() => ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text('Overview · Today',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900)),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 11,
            mainAxisSpacing: 11,
            childAspectRatio: 1.45,
            children: [
              _AdminMetric(
                  title: 'Active Kids',
                  value: widget.state.childName.isEmpty ? '0' : '1',
                  detail: '+8%',
                  icon: Icons.child_care_rounded,
                  color: ForestColors.mint),
              _AdminMetric(
                  title: 'Parent Accounts',
                  value: widget.state.parentEmail.isEmpty ? '0' : '1',
                  detail: '+5%',
                  icon: Icons.family_restroom_rounded,
                  color: ForestColors.sky),
              _AdminMetric(
                  title: 'Pending Reviews',
                  value: '${widget.state.adminActivities.length}',
                  detail: 'Content',
                  icon: Icons.rate_review_outlined,
                  color: ForestColors.lemon),
              const _AdminMetric(
                  title: 'Safety Alerts',
                  value: '0',
                  detail: 'All Clear',
                  icon: Icons.verified_user_outlined,
                  color: ForestColors.mint),
            ],
          ),
          const SizedBox(height: 20),
          const Text('Quick Management',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          _AdminQuickAction(
            icon: Icons.library_books_rounded,
            title: 'Content Manager',
            subtitle: 'Activities, DIY steps, and custom modules',
            color: const Color(0xFFE6DFFF),
            onTap: () => setState(() => selectedTab = 2),
          ),
          _AdminQuickAction(
            icon: Icons.people_rounded,
            title: 'Family & Child Profile',
            subtitle: 'View local profile and learning preferences',
            color: const Color(0xFFDDF5E7),
            onTap: () => setState(() => selectedTab = 1),
          ),
          _AdminQuickAction(
            icon: Icons.tune_rounded,
            title: 'Age Groups & Safety',
            subtitle: 'Voice speed, time limits, and parent PIN',
            color: const Color(0xFFDDF3FF),
            onTap: () => setState(() => selectedTab = 3),
          ),
          _AdminQuickAction(
            icon: Icons.backup_rounded,
            title: 'Backup / Restore',
            subtitle: 'Export or import custom content as JSON',
            color: const Color(0xFFFFE7D7),
            onTap: _backupRestore,
          ),
        ],
      );

  Widget _buildUsers() => ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const SectionHeading(
            'Families on this device',
            subtitle: 'Little Genius stores profiles locally on this device.',
            emoji: '👨‍👩‍👧',
          ),
          KidCard(
            color: Colors.white,
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                  backgroundColor: ForestColors.lemon,
                  child: Text(widget.state.avatarEmoji,
                      style: const TextStyle(fontSize: 25))),
              title: Text(widget.state.childName,
                  style: const TextStyle(fontWeight: FontWeight.w900)),
              subtitle: Text(
                '${widget.state.parentEmail.isEmpty ? 'Guest profile' : widget.state.parentEmail} · ${widget.state.childAge} years',
              ),
              trailing: const Icon(Icons.verified_user_rounded,
                  color: Color(0xFF159B69)),
            ),
          ),
          const SizedBox(height: 12),
          const KidCard(
            color: Color(0xFFE5F0FF),
            child: Text(
              'No remote user accounts or analytics are collected by this local demo.',
            ),
          ),
        ],
      );

  Widget _buildSettings() => ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const SectionHeading(
            'Admin & parent settings',
            subtitle: 'Keep play safe and comfortable for little learners.',
            emoji: '🛡️',
          ),
          KidCard(
            color: Colors.white,
            child: Column(
              children: [
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Slow for Toddlers'),
                  subtitle: const Text('Use a gentler narration speed.'),
                  value: widget.state.slowVoice,
                  onChanged: (value) =>
                      widget.state.setParentControls(slowVoice: value),
                ),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Daily Screen-Time Limit',
                      style: TextStyle(fontWeight: FontWeight.w800)),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: ['15m', '30m', '45m', '60m', 'Off']
                      .map((limit) => ChoiceChip(
                            label: Text(limit),
                            selected:
                                widget.state.screenTimeLimit == limit,
                            onSelected: (_) => widget.state
                                .setParentControls(screenTimeLimit: limit),
                          ))
                      .toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _AdminQuickAction(
            icon: Icons.password_rounded,
            title: 'Change Admin PIN',
            subtitle: 'Update the four-digit local access PIN',
            color: const Color(0xFFE6DFFF),
            onTap: _changePin,
          ),
          _AdminQuickAction(
            icon: Icons.backup_rounded,
            title: 'Export / Import Data (JSON)',
            subtitle: 'Save custom activities and modules',
            color: const Color(0xFFFFE7D7),
            onTap: _backupRestore,
          ),
          _AdminQuickAction(
            icon: Icons.family_restroom_rounded,
            title: 'Parent Profile Settings',
            subtitle: 'Edit child name, age group, and avatar',
            color: const Color(0xFFDDF3FF),
            onTap: () => Navigator.push<void>(
              context,
              MaterialPageRoute(
                builder: (_) => ParentSettingsScreen(state: widget.state),
              ),
            ),
          ),
        ],
      );
}

class _AdminMetric extends StatelessWidget {
  const _AdminMetric({
    required this.title,
    required this.value,
    required this.detail,
    required this.icon,
    required this.color,
  });

  final String title;
  final String value;
  final String detail;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) => KidCard(
        color: Colors.white,
        padding: const EdgeInsets.all(13),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 19, color: ForestColors.ink),
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: .3),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(detail,
                      style: const TextStyle(
                          fontSize: 10, fontWeight: FontWeight.w800)),
                ),
              ],
            ),
            const Spacer(),
            Text(value,
                style:
                    const TextStyle(fontSize: 23, fontWeight: FontWeight.w900)),
            Text(title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11)),
          ],
        ),
      );
}

class _AdminQuickAction extends StatelessWidget {
  const _AdminQuickAction({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 9),
        child: KidCard(
          color: Colors.white,
          padding: EdgeInsets.zero,
          child: ListTile(
            onTap: onTap,
            leading: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: color, borderRadius: BorderRadius.circular(13)),
              child: Icon(icon, color: ForestColors.ink),
            ),
            title: Text(title,
                style: const TextStyle(fontWeight: FontWeight.w900)),
            subtitle: Text(subtitle, maxLines: 1),
            trailing: const Icon(Icons.chevron_right_rounded),
          ),
        ),
      );
}

class AdminLoginPortal extends StatefulWidget {
  const AdminLoginPortal({super.key, required this.state});

  final AppState state;

  @override
  State<AdminLoginPortal> createState() => _AdminLoginPortalState();
}

class _AdminLoginPortalState extends State<AdminLoginPortal> {
  final identity = TextEditingController();
  final pin = TextEditingController();
  final code = TextEditingController();
  bool showPin = false;
  String? error;

  @override
  void dispose() {
    identity.dispose();
    pin.dispose();
    code.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    if (identity.text.trim().isEmpty || pin.text != widget.state.adminPin) {
      setState(() => error = 'Enter an Admin ID and the configured 4-digit PIN.');
      return;
    }
    if (!await ParentGate.show(context) || !mounted) return;
    await Navigator.pushReplacement<void, void>(
      context,
      MaterialPageRoute(builder: (_) => AdminConsoleScreen(state: widget.state)),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: ForestColors.cream,
        body: Stack(
          children: [
            const Positioned.fill(child: _PastelCornerBlobs()),
            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 475),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const _BrandHeader(showBack: true),
                        const SizedBox(height: 28),
                        const Center(
                          child: Icon(Icons.admin_panel_settings_rounded,
                              size: 78, color: ForestColors.ink),
                        ),
                        const SizedBox(height: 10),
                        const Text('Admin Login',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.w900,
                                color: ForestColors.ink)),
                        const SizedBox(height: 6),
                        const Text(
                          'Authorized access to manage Little Genius users, content & safety.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Color(0xFF64748B)),
                        ),
                        const SizedBox(height: 20),
                        KidCard(
                          color: Colors.white,
                          child: Column(
                            children: [
                              _WarmInput(
                                controller: identity,
                                label: 'Admin ID or Email',
                                icon: Icons.badge_outlined,
                              ),
                              const SizedBox(height: 12),
                              _WarmInput(
                                controller: pin,
                                label: 'Password / Admin PIN',
                                icon: Icons.lock_outline_rounded,
                                obscureText: !showPin,
                                keyboardType: TextInputType.number,
                                suffix: IconButton(
                                  onPressed: () =>
                                      setState(() => showPin = !showPin),
                                  icon: Icon(showPin
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility_outlined),
                                ),
                              ),
                              const SizedBox(height: 12),
                              _WarmInput(
                                controller: code,
                                label: '2FA Verification Code (Optional)',
                                icon: Icons.phonelink_lock_rounded,
                                keyboardType: TextInputType.number,
                              ),
                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton(
                                  onPressed: () => setState(() => error =
                                      'Use the Admin PIN configured on this device.'),
                                  child: const Text('Forgot Admin Password?'),
                                ),
                              ),
                              if (error != null)
                                Text(error!,
                                    style: const TextStyle(color: Colors.red)),
                              const SizedBox(height: 6),
                              SizedBox(
                                width: double.infinity,
                                child: PlayfulButton(
                                  label: 'Sign In to Admin Portal',
                                  icon: Icons.lock_open_rounded,
                                  color: ForestColors.ink,
                                  onPressed: _signIn,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 13),
                        const Chip(
                          avatar: Icon(Icons.info_outline_rounded,
                              color: Color(0xFFB7791F)),
                          label: Text('Local Admin access · PIN protected'),
                          backgroundColor: Color(0xFFFFF1C7),
                          side: BorderSide.none,
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Not an admin? Back to Main Screen'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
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
  void initState() {
    super.initState();
    widget.state.startChildSession();
  }

  @override
  void dispose() {
    widget.state.stopChildSession();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      ForestHome(
        state: widget.state,
        openShorts: _openShorts,
        openAvatar: _openAvatar,
        openDiy: () => setState(() => index = 2),
        openLearning: _openLearning,
        openSpeakLearn: _openSpeakLearn,
        openParents: _openParentSettings,
      ),
      LearningHubScreen(state: widget.state),
      DiyScreen(state: widget.state),
      RewardsScreen(state: widget.state),
    ];
    const labels = ['Home', 'Games', 'Art', 'Rewards', 'Shorts'];
    const icons = [
      Icons.home_rounded,
      Icons.extension_rounded,
      Icons.brush_rounded,
      Icons.stars_rounded,
      Icons.play_circle_fill_rounded,
    ];
    return PopScope<void>(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) unawaited(_exitToRoleSelect());
      },
      child: AnimatedBuilder(
        animation: widget.state,
        builder: (context, _) => Scaffold(
          backgroundColor: index == 0
              ? const Color(0xFFE0F6FF)
              : pageColorFor(widget.state),
          appBar: index == 0
              ? null
              : AppBar(
                  title: Text(labels[index]),
                  leading: IconButton(
                    tooltip: 'Home',
                    onPressed: () => setState(() => index = 0),
                    icon: const Icon(Icons.home_rounded),
                  ),
                  actions: [
                    IconButton(
                      tooltip: 'Parent controls',
                      onPressed: _openParentSettings,
                      icon: const Icon(Icons.lock_outline_rounded),
                    ),
                  ],
                ),
          body: widget.state.remainingMinutes == 0
              ? _screenTimeNotice()
              : IndexedStack(index: index, children: pages),
          bottomNavigationBar: SafeArea(
            minimum: const EdgeInsets.fromLTRB(14, 0, 14, 10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: .96),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: ForestColors.ink.withValues(alpha: .12),
                    blurRadius: 20,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                children: List.generate(
                  labels.length,
                  (i) => Expanded(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(24),
                      onTap: () {
                        if (i == 4) {
                          unawaited(_openShorts());
                        } else {
                          setState(() => index = i);
                        }
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: index == i
                              ? ForestColors.sky.withValues(alpha: .22)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(icons[i],
                                color: index == i
                                    ? ForestColors.ink
                                    : const Color(0xFF64748B)),
                            const SizedBox(height: 2),
                            Text(labels[i],
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: index == i
                                      ? FontWeight.w900
                                      : FontWeight.w600,
                                  color: ForestColors.ink,
                                )),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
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
    widget.state.stopChildSession();
    await Navigator.push<void>(
      context,
      MaterialPageRoute(builder: (_) => ParentSettingsScreen(state: widget.state)),
    );
    if (mounted) widget.state.startChildSession();
  }

  Widget _screenTimeNotice() => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: KidCard(
            color: Colors.white,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('🌙', style: TextStyle(fontSize: 58)),
                const SizedBox(height: 10),
                const Text('That’s all for today!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 23, fontWeight: FontWeight.w900)),
                const SizedBox(height: 8),
                const Text(
                  'Ask a grown-up to adjust today’s screen-time limit.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 15),
                PlayfulButton(
                  label: 'Parent Access',
                  icon: Icons.lock_outline_rounded,
                  onPressed: _openParentSettings,
                ),
              ],
            ),
          ),
        ),
      );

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
    required this.openParents,
  });

  final AppState state;
  final VoidCallback openShorts;
  final VoidCallback openAvatar;
  final VoidCallback openDiy;
  final VoidCallback openLearning;
  final VoidCallback openSpeakLearn;
  final VoidCallback openParents;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: state,
        builder: (context, _) => Stack(
          children: [
            const Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFFB9ECFF), Color(0xFFE4FAFF)],
                  ),
                ),
                child: CustomPaint(painter: _AdventureWorldPainter()),
              ),
            ),
            SafeArea(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 13, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: .88),
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: ForestColors.ink.withValues(alpha: .08),
                          blurRadius: 14,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        InkWell(
                          onTap: openAvatar,
                          customBorder: const CircleBorder(),
                          child: CircleAvatar(
                            backgroundColor: ForestColors.lemon,
                            radius: 24,
                            child: Text(state.avatarEmoji,
                                style: const TextStyle(fontSize: 27)),
                          ),
                        ),
                        const SizedBox(width: 9),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Hi, ${state.childName}!',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w900,
                                      fontSize: 16)),
                              Text('Age ${state.childAge}',
                                  style: const TextStyle(
                                      color: ForestColors.coral,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 12)),
                            ],
                          ),
                        ),
                        _HudPill(
                          label: '⭐ ${state.totalStars}',
                          color: ForestColors.lemon.withValues(alpha: .55),
                        ),
                        const SizedBox(width: 6),
                        IconButton.filledTonal(
                          tooltip: 'Parents',
                          onPressed: openParents,
                          icon: const Icon(Icons.lock_rounded, size: 18),
                        ),
                      ],
                    ),
                  ),
                  if (state.remainingMinutes != null) ...[
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: _HudPill(
                        label:
                            '🕒 ${state.remainingMinutes} min left today',
                        color: ForestColors.mint.withValues(alpha: .55),
                      ),
                    ),
                  ],
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      const Expanded(
                        child: Text('Choose your next adventure',
                            style: TextStyle(
                                color: ForestColors.ink,
                                fontSize: 22,
                                fontWeight: FontWeight.w900)),
                      ),
                      Text('✨ ${state.currentStreak} day streak',
                          style: const TextStyle(
                              color: ForestColors.ink,
                              fontWeight: FontWeight.w800,
                              fontSize: 12)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  KidCard(
                    color: const Color(0xFF83C78C),
                    padding: const EdgeInsets.all(17),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            const Expanded(
                              child: Text('Letter Island',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 23,
                                      fontWeight: FontWeight.w900)),
                            ),
                            Text(state.avatarEmoji,
                                style: const TextStyle(fontSize: 48)),
                            const Text('👋', style: TextStyle(fontSize: 30)),
                          ],
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          width: double.infinity,
                          child: PlayfulButton(
                            label: 'Play Now!  ▶',
                            height: 48,
                            color: ForestColors.coral,
                            onPressed: openLearning,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 13),
                  Row(
                    children: [
                      Expanded(
                        child: _IslandStop(
                          title: 'Reading',
                          subtitle: 'Phonics & speak',
                          emoji: '📚',
                          color: const Color(0xFFFFE1B9),
                          onTap: openSpeakLearn,
                        ),
                      ),
                      const SizedBox(width: 11),
                      Expanded(
                        child: _IslandStop(
                          key: const ValueKey('kids-shorts-tile'),
                          title: 'Stories & Shorts',
                          subtitle: 'Vertical stories & shorts',
                          emoji: '🏰',
                          color: const Color(0xFFE6DFFF),
                          onTap: openShorts,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 11),
                  Row(
                    children: [
                      Expanded(
                        child: _IslandStop(
                          title: 'Science',
                          subtitle: 'Discover & explore',
                          emoji: '🧪',
                          color: const Color(0xFFD5F5DF),
                          onTap: openLearning,
                        ),
                      ),
                      const SizedBox(width: 11),
                      Expanded(
                        child: _IslandStop(
                          title: 'Drawing',
                          subtitle: 'DIY crafts & tracing',
                          emoji: '🎨',
                          color: const Color(0xFFFFDCE5),
                          onTap: openDiy,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  _DailyWonderCard(state: state),
                  const SizedBox(height: 12),
                  _WeeklyChallengeCard(state: state),
                ],
              ),
            ),
          ],
        ),
      );
}

class _HudPill extends StatelessWidget {
  const _HudPill({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
            color: color, borderRadius: BorderRadius.circular(22)),
        child: Text(label,
            style: const TextStyle(
                color: ForestColors.ink,
                fontSize: 12,
                fontWeight: FontWeight.w900)),
      );
}

class _IslandStop extends StatelessWidget {
  const _IslandStop({
    super.key,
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
  Widget build(BuildContext context) => KidCard(
        color: color,
        padding: const EdgeInsets.fromLTRB(13, 12, 13, 14),
        onTap: onTap,
        child: Row(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 35)),
            const SizedBox(width: 9),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w900)),
                  Text(subtitle,
                      maxLines: 2,
                      style: const TextStyle(
                          fontSize: 11, color: ForestColors.ink)),
                ],
              ),
            ),
          ],
        ),
      );
}

class _AdventureWorldPainter extends CustomPainter {
  const _AdventureWorldPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    paint.color = Colors.white.withValues(alpha: .72);
    for (final cloud in [
      Offset(size.width * .12, size.height * .15),
      Offset(size.width * .82, size.height * .1),
      Offset(size.width * .72, size.height * .58),
    ]) {
      canvas.drawCircle(cloud, 16, paint);
      canvas.drawCircle(cloud.translate(18, 2), 21, paint);
      canvas.drawCircle(cloud.translate(37, 5), 14, paint);
    }
    paint.color = ForestColors.lemon.withValues(alpha: .78);
    canvas.drawCircle(Offset(size.width - 25, 35), 28, paint);
    paint.color = const Color(0xFF9ADB9A).withValues(alpha: .5);
    final hill = Path()
      ..moveTo(0, size.height * .74)
      ..quadraticBezierTo(
          size.width * .28, size.height * .56, size.width * .52, size.height * .74)
      ..quadraticBezierTo(
          size.width * .78, size.height * .92, size.width, size.height * .68)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(hill, paint);
    final path = Path()
      ..moveTo(size.width * .25, size.height * .46)
      ..quadraticBezierTo(size.width * .73, size.height * .42,
          size.width * .74, size.height * .82);
    final dots = Paint()
      ..color = ForestColors.lemon.withValues(alpha: .9)
      ..style = PaintingStyle.fill;
    for (var t = 0.0; t <= 1.0; t += .08) {
      final metric = path.computeMetrics().first;
      canvas.drawCircle(metric.getTangentForOffset(metric.length * t)!.position,
          3.5, dots);
    }
  }

  @override
  bool shouldRepaint(covariant _AdventureWorldPainter oldDelegate) => false;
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

class LegacyShortsScreen extends StatefulWidget {
  const LegacyShortsScreen({super.key, required this.state});

  final AppState state;

  @override
  State<LegacyShortsScreen> createState() => _LegacyShortsScreenState();
}

class _LegacyShortsScreenState extends State<LegacyShortsScreen> {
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
            OutlinedButton.icon(
              icon: const Icon(Icons.video_library_rounded),
              label: const Text('Manage Kids Shorts · Upload / Edit Videos'),
              onPressed: () => Navigator.push<void>(
                context,
                MaterialPageRoute(
                  builder: (_) => KidsShortsManagerScreen(
                    state: widget.state,
                  ),
                ),
              ),
            ),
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

