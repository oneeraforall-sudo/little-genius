import 'package:flutter/material.dart';

void main() => runApp(const LittleGeniusApp());

class AppColors {
  static const forest = Color(0xFF3E6B57);
  static const moss = Color(0xFF91A65B);
  static const cream = Color(0xFFFFF8E8);
  static const sun = Color(0xFFF7C948);
  static const fox = Color(0xFFC96C36);
  static const wood = Color(0xFF7B5138);
  static const river = Color(0xFF78B7C5);
  static const berry = Color(0xFFD98C92);
  static const ink = Color(0xFF2F3A34);
  static const paleMint = Color(0xFFEAF1DF);
}

class Activity {
  Activity({
    required this.id,
    required this.title,
    required this.subject,
    required this.age,
    required this.icon,
    required this.color,
    this.published = true,
  });

  final String id;
  final String title;
  final String subject;
  final String age;
  final String icon;
  final Color color;
  bool published;
}

class ChildProfile {
  ChildProfile({
    required this.name,
    required this.age,
    required this.avatar,
  });

  final String name;
  final String age;
  final String avatar;
  int completed = 0;
  int minutes = 0;
  int points = 0;
}

class AppState extends ChangeNotifier {
  final List<ChildProfile> children = [
    ChildProfile(name: 'Mia', age: 'Sapling · 5–6', avatar: '🦊'),
  ];

  final List<Activity> activities = [
    Activity(id: 'a1', title: 'Counting Pinecones', subject: 'Numbers', age: '5–6', icon: '🌰', color: AppColors.sun),
    Activity(id: 'a2', title: 'Rhyme in the Hollow', subject: 'Language', age: '5–6', icon: '📖', color: AppColors.berry),
    Activity(id: 'a3', title: 'Forest Stretch', subject: 'Movement', age: '3–7', icon: '🐇', color: AppColors.moss),
    Activity(id: 'a4', title: 'Pinecone Owl', subject: 'DIY', age: '5–7', icon: '🦉', color: AppColors.fox),
  ];

  void completeActivity(Activity activity) {
    final child = children.first;
    child.completed++;
    child.minutes += 5;
    child.points += 20;
    notifyListeners();
  }

  void addChild(String name, String age, String avatar) {
    children.add(ChildProfile(name: name, age: age, avatar: avatar));
    notifyListeners();
  }

  void toggleActivity(Activity activity) {
    activity.published = !activity.published;
    notifyListeners();
  }
}

class LittleGeniusApp extends StatelessWidget {
  const LittleGeniusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Little Genius',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.cream,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.forest,
          primary: AppColors.forest,
          secondary: AppColors.sun,
        ),
        textTheme: const TextTheme(
          headlineMedium: TextStyle(
            color: AppColors.ink,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.5,
          ),
          titleLarge: TextStyle(
            color: AppColors.ink,
            fontWeight: FontWeight.w900,
          ),
          bodyLarge: TextStyle(color: AppColors.ink),
        ),
      ),
      home: const WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final AppState state = AppState();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFDDEBD2), AppColors.cream],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= 850;
              final content = Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('🦉', style: TextStyle(fontSize: 100)),
                  const SizedBox(height: 12),
                  Text(
                    'Little Genius',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontSize: wide ? 52 : 42,
                          color: AppColors.forest,
                        ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'A little forest of big discoveries',
                    style: TextStyle(fontSize: 18, color: AppColors.wood),
                  ),
                  const SizedBox(height: 36),
                  SizedBox(
                    width: wide ? 420 : double.infinity,
                    child: FilledButton(
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => LoginScreen(state: state)),
                      ),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.forest,
                        minimumSize: const Size.fromHeight(56),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      child: const Text('Start Exploring', style: TextStyle(fontSize: 18)),
                    ),
                  ),
                ],
              );
              return Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: wide ? 800 : 480),
                    child: content,
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.forest,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Welcome to the forest', style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: 8),
                const Text('Choose how you would like to enter.',
                    style: TextStyle(fontSize: 17, color: AppColors.wood)),
                const SizedBox(height: 28),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth > 520 ? 3 : 1;
                    return GridView.count(
                      crossAxisCount: columns,
                      shrinkWrap: true,
                      mainAxisSpacing: 14,
                      crossAxisSpacing: 14,
                      childAspectRatio: columns == 3 ? 0.92 : 2.5,
                      children: [
                        _RoleCard(
                          icon: '🦊',
                          title: 'Child',
                          subtitle: 'Play and learn',
                          color: AppColors.fox,
                          onTap: () => _open(context, ChildForestScreen(state: state)),
                        ),
                        _RoleCard(
                          icon: '👨‍👩‍👧',
                          title: 'Parent',
                          subtitle: 'View progress',
                          color: AppColors.river,
                          onTap: () => _open(context, ParentShell(state: state)),
                        ),
                        _RoleCard(
                          icon: '🦉',
                          title: 'Admin',
                          subtitle: 'Manage the forest',
                          color: AppColors.forest,
                          onTap: () => _open(context, AdminShell(state: state)),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _open(BuildContext context, Widget screen) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  final String icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: color.withValues(alpha: 0.25), width: 2),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(icon, style: const TextStyle(fontSize: 48)),
              const SizedBox(height: 10),
              Text(title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 20)),
              const SizedBox(height: 4),
              Text(subtitle, textAlign: TextAlign.center, style: const TextStyle(color: AppColors.wood)),
            ],
          ),
        ),
      ),
    );
  }
}

class ChildForestScreen extends StatefulWidget {
  const ChildForestScreen({super.key, required this.state});

  final AppState state;

  @override
  State<ChildForestScreen> createState() => _ChildForestScreenState();
}

class _ChildForestScreenState extends State<ChildForestScreen> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      ChildHome(state: widget.state),
      ActivityMap(state: widget.state),
      StickerPond(state: widget.state),
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.cream,
        title: const Text('Little Genius'),
        actions: [
          IconButton(
            tooltip: 'Exit child mode',
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => LoginScreen(state: widget.state)),
            ),
            icon: const Icon(Icons.lock_outline),
          ),
        ],
      ),
      body: pages[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (value) => setState(() => index = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.forest_outlined), label: 'Forest'),
          NavigationDestination(icon: Icon(Icons.route_outlined), label: 'Learn'),
          NavigationDestination(icon: Icon(Icons.auto_awesome_outlined), label: 'Rewards'),
        ],
      ),
    );
  }
}

class ChildHome extends StatelessWidget {
  const ChildHome({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final child = state.children.first;
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) => Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFDDEBD2), AppColors.cream],
          ),
        ),
        child: SafeArea(
          top: false,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth > 900;
              return SingleChildScrollView(
                padding: EdgeInsets.all(wide ? 32 : 18),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1050),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 30,
                              backgroundColor: AppColors.sun,
                              child: Text(child.avatar, style: const TextStyle(fontSize: 30)),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Good morning!', style: TextStyle(color: AppColors.wood)),
                                  Text(child.name,
                                      style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 26)),
                                ],
                              ),
                            ),
                            Chip(
                              avatar: const Icon(Icons.star_rounded, color: AppColors.fox),
                              label: Text('${child.points}'),
                              backgroundColor: Colors.white,
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        Container(
                          padding: const EdgeInsets.all(22),
                          decoration: BoxDecoration(
                            color: AppColors.forest,
                            borderRadius: BorderRadius.circular(28),
                          ),
                          child: Row(
                            children: [
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Today’s Trail',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 25,
                                            fontWeight: FontWeight.w900)),
                                    SizedBox(height: 6),
                                    Text('Gigi has 3 little discoveries ready.',
                                        style: TextStyle(color: Color(0xFFEAF1DF), fontSize: 16)),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              FilledButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => LearningActivity(
                                        state: state,
                                        activity: state.activities.first,
                                      ),
                                    ),
                                  );
                                },
                                style: FilledButton.styleFrom(
                                  backgroundColor: AppColors.sun,
                                  foregroundColor: AppColors.ink,
                                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                                ),
                                child: const Text('Let’s go', style: TextStyle(fontWeight: FontWeight.w900)),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        const Text('Explore the forest',
                            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
                        const SizedBox(height: 12),
                        GridView.count(
                          crossAxisCount: wide ? 4 : 2,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: wide ? 1.25 : 1,
                          children: [
                            _ForestCard(icon: '📖', title: 'Story Hollow', color: AppColors.berry),
                            _ForestCard(icon: '🎵', title: 'Music Meadow', color: AppColors.river),
                            _ForestCard(icon: '✂️', title: 'DIY Den', color: AppColors.fox),
                            _ForestCard(icon: '🌊', title: 'Challenge Creek', color: AppColors.moss),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _ForestCard extends StatelessWidget {
  const _ForestCard({required this.icon, required this.title, required this.color});

  final String icon;
  final String title;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: () => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$title is ready to explore')),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: color.withValues(alpha: 0.35), width: 2),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(icon, style: const TextStyle(fontSize: 42)),
              const SizedBox(height: 8),
              Text(title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.w900)),
            ],
          ),
        ),
      ),
    );
  }
}

class ActivityMap extends StatelessWidget {
  const ActivityMap({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) => ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Text('Today’s learning trail', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 16),
          ...state.activities.where((a) => a.published).map(
                (activity) => Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  color: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(14),
                    leading: CircleAvatar(
                      radius: 28,
                      backgroundColor: activity.color.withValues(alpha: 0.25),
                      child: Text(activity.icon, style: const TextStyle(fontSize: 28)),
                    ),
                    title: Text(activity.title, style: const TextStyle(fontWeight: FontWeight.w900)),
                    subtitle: Text('${activity.subject} · Ages ${activity.age}'),
                    trailing: const Icon(Icons.play_circle_fill, color: AppColors.forest, size: 38),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => LearningActivity(state: state, activity: activity),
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

class LearningActivity extends StatefulWidget {
  const LearningActivity({super.key, required this.state, required this.activity});

  final AppState state;
  final Activity activity;

  @override
  State<LearningActivity> createState() => _LearningActivityState();
}

class _LearningActivityState extends State<LearningActivity> {
  int selected = -1;
  bool complete = false;

  @override
  Widget build(BuildContext context) {
    const answers = ['3', '5', '7'];
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.activity.title),
        actions: [
          IconButton(
            tooltip: 'Hear instruction',
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Gigi: How many pinecones can you see?')),
            ),
            icon: const Icon(Icons.volume_up_rounded),
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: complete
                ? _Success(state: widget.state, activity: widget.activity)
                : Column(
                    children: [
                      LinearProgressIndicator(
                        value: 0.6,
                        minHeight: 10,
                        borderRadius: BorderRadius.circular(20),
                        color: AppColors.moss,
                        backgroundColor: AppColors.paleMint,
                      ),
                      const SizedBox(height: 28),
                      const Text('🌰  🌰  🌰', style: TextStyle(fontSize: 58)),
                      const SizedBox(height: 18),
                      const Text(
                        'How many pinecones can you see?',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 27, fontWeight: FontWeight.w900),
                      ),
                      const SizedBox(height: 28),
                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 14,
                        runSpacing: 14,
                        children: List.generate(answers.length, (i) {
                          final isSelected = selected == i;
                          return SizedBox(
                            width: 150,
                            height: 96,
                            child: FilledButton(
                              onPressed: () => setState(() => selected = i),
                              style: FilledButton.styleFrom(
                                backgroundColor:
                                    isSelected ? AppColors.forest : Colors.white,
                                foregroundColor:
                                    isSelected ? Colors.white : AppColors.ink,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(22),
                                  side: BorderSide(
                                    color: isSelected
                                        ? AppColors.forest
                                        : AppColors.moss,
                                    width: 2,
                                  ),
                                ),
                              ),
                              child: Text(answers[i],
                                  style: const TextStyle(
                                      fontSize: 34,
                                      fontWeight: FontWeight.w900)),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: selected == 0
                              ? () {
                                  setState(() => complete = true);
                                  widget.state.completeActivity(widget.activity);
                                }
                              : () => ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content:
                                          Text('Good try! Count one pinecone at a time.'),
                                    ),
                                  ),
                          style: FilledButton.styleFrom(
                            minimumSize: const Size.fromHeight(56),
                            backgroundColor: AppColors.forest,
                          ),
                          child: const Text('Check answer',
                              style: TextStyle(fontSize: 18)),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _Success extends StatelessWidget {
  const _Success({required this.state, required this.activity});

  final AppState state;
  final Activity activity;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text('✨', style: TextStyle(fontSize: 76)),
        const SizedBox(height: 12),
        const Text('Wonderful work!',
            style: TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.w900,
                color: AppColors.forest)),
        const SizedBox(height: 8),
        Text('${activity.title} is complete.',
            style: const TextStyle(fontSize: 18, color: AppColors.wood)),
        const SizedBox(height: 28),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('🦉', style: TextStyle(fontSize: 44)),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  'You helped Gigi discover 3 pinecones!',
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800),
                ),
              ),
              Chip(label: Text('+20')),
            ],
          ),
        ),
        const SizedBox(height: 24),
        FilledButton(
          onPressed: () => Navigator.pop(context),
          style: FilledButton.styleFrom(minimumSize: const Size(220, 56)),
          child: const Text('Back to the forest'),
        ),
      ],
    );
  }
}

class StickerPond extends StatelessWidget {
  const StickerPond({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) {
        final child = state.children.first;
        return ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Text('Sticker Pond', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: const Color(0xFFDFF1ED),
                borderRadius: BorderRadius.circular(26),
              ),
              child: Wrap(
                alignment: WrapAlignment.spaceAround,
                spacing: 12,
                runSpacing: 16,
                children: [
                  const Text('🦉', style: TextStyle(fontSize: 58)),
                  const Text('🐇', style: TextStyle(fontSize: 58)),
                  const Text('🦊', style: TextStyle(fontSize: 58)),
                  Text(child.completed > 0 ? '🐻' : '🔒',
                      style: const TextStyle(fontSize: 58)),
                  Text(child.completed > 2 ? '🦌' : '🔒',
                      style: const TextStyle(fontSize: 58)),
                  const Text('🔒', style: TextStyle(fontSize: 58)),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class ParentShell extends StatefulWidget {
  const ParentShell({super.key, required this.state});

  final AppState state;

  @override
  State<ParentShell> createState() => _ParentShellState();
}

class _ParentShellState extends State<ParentShell> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      ParentOverview(state: widget.state),
      ParentChildren(state: widget.state),
      const ParentSettings(),
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Parent Area'),
        actions: [
          IconButton(
            tooltip: 'Exit parent area',
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => LoginScreen(state: widget.state)),
            ),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Row(
        children: [
          if (MediaQuery.sizeOf(context).width >= 720)
            NavigationRail(
              selectedIndex: index,
              onDestinationSelected: (value) => setState(() => index = value),
              labelType: NavigationRailLabelType.all,
              destinations: const [
                NavigationRailDestination(
                    icon: Icon(Icons.dashboard_outlined),
                    selectedIcon: Icon(Icons.dashboard),
                    label: Text('Overview')),
                NavigationRailDestination(
                    icon: Icon(Icons.face_outlined),
                    selectedIcon: Icon(Icons.face),
                    label: Text('Children')),
                NavigationRailDestination(
                    icon: Icon(Icons.settings_outlined),
                    selectedIcon: Icon(Icons.settings),
                    label: Text('Settings')),
              ],
            ),
          Expanded(child: pages[index]),
        ],
      ),
      bottomNavigationBar: MediaQuery.sizeOf(context).width < 720
          ? NavigationBar(
              selectedIndex: index,
              onDestinationSelected: (value) => setState(() => index = value),
              destinations: const [
                NavigationDestination(
                    icon: Icon(Icons.dashboard_outlined), label: 'Overview'),
                NavigationDestination(
                    icon: Icon(Icons.face_outlined), label: 'Children'),
                NavigationDestination(
                    icon: Icon(Icons.settings_outlined), label: 'Settings'),
              ],
            )
          : null,
    );
  }
}

class ParentOverview extends StatelessWidget {
  const ParentOverview({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) {
        final child = state.children.first;
        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text('Good morning, family',
                style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 18),
            LayoutBuilder(
              builder: (context, constraints) {
                final wide = constraints.maxWidth > 760;
                final cards = [
                  _MetricCard(
                      title: 'Learning time',
                      value: '${child.minutes} min',
                      detail: 'This week',
                      icon: Icons.schedule,
                      color: AppColors.river),
                  _MetricCard(
                      title: 'Activities',
                      value: '${child.completed}',
                      detail: 'Completed',
                      icon: Icons.check_circle,
                      color: AppColors.moss),
                  _MetricCard(
                      title: 'Points earned',
                      value: '${child.points}',
                      detail: 'All time',
                      icon: Icons.stars,
                      color: AppColors.sun),
                ];
                return GridView.count(
                  crossAxisCount: wide ? 3 : 1,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: wide ? 1.7 : 3.2,
                  children: cards,
                );
              },
            ),
            const SizedBox(height: 18),
            Card(
              color: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Weekly growth',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
                    const SizedBox(height: 14),
                    const _SkillBar(label: 'Numbers', value: 0.72),
                    const _SkillBar(label: 'Language', value: 0.58),
                    const _SkillBar(label: 'Creativity', value: 0.66),
                    const _SkillBar(label: 'Movement', value: 0.44),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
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
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.35), width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color),
          const SizedBox(height: 8),
          Text(value,
              style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w900,
                  color: AppColors.ink)),
          Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
          Text(detail, style: const TextStyle(color: AppColors.wood)),
        ],
      ),
    );
  }
}

class _SkillBar extends StatelessWidget {
  const _SkillBar({required this.label, required this.value});

  final String label;
  final double value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(fontWeight: FontWeight.w800)),
              Text('${(value * 100).round()}%',
                  style: const TextStyle(color: AppColors.wood)),
            ],
          ),
          const SizedBox(height: 7),
          LinearProgressIndicator(
            value: value,
            minHeight: 9,
            borderRadius: BorderRadius.circular(10),
            color: AppColors.moss,
            backgroundColor: AppColors.paleMint,
          ),
        ],
      ),
    );
  }
}

class ParentChildren extends StatelessWidget {
  const ParentChildren({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('My explorers',
              style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 16),
          ...state.children.map(
            (child) => Card(
              color: Colors.white,
              margin: const EdgeInsets.only(bottom: 12),
              shape:
                  RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: CircleAvatar(
                  radius: 27,
                  backgroundColor: AppColors.sun,
                  child: Text(child.avatar,
                      style: const TextStyle(fontSize: 28)),
                ),
                title: Text(child.name,
                    style: const TextStyle(
                        fontWeight: FontWeight.w900, fontSize: 18)),
                subtitle: Text(
                    '${child.age}\n${child.completed} activities · ${child.minutes} minutes'),
                isThreeLine: true,
              ),
            ),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () => _showAddChild(context),
            icon: const Icon(Icons.person_add),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(52),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
            ),
            label: const Text('Add a child'),
          ),
        ],
      ),
    );
  }

  void _showAddChild(BuildContext context) {
    final nameController = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Add an explorer'),
        content: TextField(
          controller: nameController,
          autofocus: true,
          decoration: const InputDecoration(
            labelText: 'Child name',
            hintText: 'Alex',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final name = nameController.text.trim();
              if (name.isNotEmpty) {
                state.addChild(name, 'Sprout · 3–4', '🐇');
              }
              Navigator.pop(dialogContext);
            },
            child: const Text('Add child'),
          ),
        ],
      ),
    );
  }
}

class ParentSettings extends StatelessWidget {
  const ParentSettings({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text('Family settings',
            style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 12),
        const SwitchListTile(
          value: true,
          onChanged: null,
          title: Text('Daily learning reminder'),
        ),
        const SwitchListTile(
          value: true,
          onChanged: null,
          title: Text('Save family artwork'),
        ),
        const ListTile(
          leading: Icon(Icons.timer_outlined),
          title: Text('Daily screen-time goal'),
          trailing: Text('30 minutes'),
        ),
        const Divider(),
        const ListTile(
          leading: Icon(Icons.download_outlined),
          title: Text('Download family report'),
        ),
        const ListTile(
          leading: Icon(Icons.delete_outline),
          title: Text('Manage and delete data'),
        ),
      ],
    );
  }
}

class AdminShell extends StatefulWidget {
  const AdminShell({super.key, required this.state});

  final AppState state;

  @override
  State<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<AdminShell> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      AdminOverview(state: widget.state),
      AdminActivities(state: widget.state),
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Little Genius Admin'),
        actions: [
          IconButton(
            tooltip: 'Exit admin area',
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => LoginScreen(state: widget.state)),
            ),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Row(
        children: [
          if (MediaQuery.sizeOf(context).width >= 720)
            NavigationRail(
              selectedIndex: index,
              onDestinationSelected: (value) => setState(() => index = value),
              labelType: NavigationRailLabelType.all,
              destinations: const [
                NavigationRailDestination(
                    icon: Icon(Icons.admin_panel_settings_outlined),
                    selectedIcon: Icon(Icons.admin_panel_settings),
                    label: Text('Overview')),
                NavigationRailDestination(
                    icon: Icon(Icons.library_books_outlined),
                    selectedIcon: Icon(Icons.library_books),
                    label: Text('Activities')),
              ],
            ),
          Expanded(child: pages[index]),
        ],
      ),
      bottomNavigationBar: MediaQuery.sizeOf(context).width < 720
          ? NavigationBar(
              selectedIndex: index,
              onDestinationSelected: (value) => setState(() => index = value),
              destinations: const [
                NavigationDestination(
                    icon: Icon(Icons.admin_panel_settings_outlined),
                    label: 'Overview'),
                NavigationDestination(
                    icon: Icon(Icons.library_books_outlined),
                    label: 'Activities'),
              ],
            )
          : null,
    );
  }
}

class AdminOverview extends StatelessWidget {
  const AdminOverview({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('Forest overview',
              style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _AdminMetric(
                  label: 'Registered families',
                  value: '${state.children.length}',
                  icon: Icons.family_restroom),
              _AdminMetric(
                  label: 'Published activities',
                  value:
                      '${state.activities.where((a) => a.published).length}',
                  icon: Icons.auto_stories),
              _AdminMetric(
                  label: 'Languages',
                  value: '12',
                  icon: Icons.language),
            ],
          ),
          const SizedBox(height: 18),
          const Card(
            color: Colors.white,
            child: ListTile(
              leading: CircleAvatar(
                  backgroundColor: AppColors.paleMint,
                  child: Icon(Icons.shield_outlined,
                      color: AppColors.forest)),
              title: Text('All systems healthy'),
              subtitle:
                  Text('No safety reviews or published-content issues are pending.'),
            ),
          ),
        ],
      ),
    );
  }
}

class _AdminMetric extends StatelessWidget {
  const _AdminMetric(
      {required this.label, required this.value, required this.icon});

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.forest, size: 32),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value,
                  style: const TextStyle(
                      fontSize: 24, fontWeight: FontWeight.w900)),
              Text(label, style: const TextStyle(color: AppColors.wood)),
            ],
          ),
        ],
      ),
    );
  }
}

class AdminActivities extends StatelessWidget {
  const AdminActivities({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              Expanded(
                child: Text('Learning activities',
                    style: Theme.of(context).textTheme.headlineMedium),
              ),
              FilledButton.icon(
                onPressed: () => _showCreate(context),
                icon: const Icon(Icons.add),
                label: const Text('New activity'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...state.activities.map(
            (activity) => Card(
              color: Colors.white,
              margin: const EdgeInsets.only(bottom: 10),
              shape:
                  RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              child: ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                leading: CircleAvatar(
                  backgroundColor: activity.color.withValues(alpha: 0.25),
                  child: Text(activity.icon),
                ),
                title: Text(activity.title,
                    style: const TextStyle(fontWeight: FontWeight.w900)),
                subtitle: Text(
                    '${activity.subject} · Ages ${activity.age} · ${activity.published ? 'Published' : 'Paused'}'),
                trailing: Switch(
                  value: activity.published,
                  onChanged: (_) => state.toggleActivity(activity),
                  activeColor: AppColors.forest,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showCreate(BuildContext context) {
    final titleController = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Create an activity'),
        content: TextField(
          controller: titleController,
          autofocus: true,
          decoration: const InputDecoration(
            labelText: 'Activity title',
            hintText: 'Leaf Pattern Maker',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final title = titleController.text.trim();
              if (title.isNotEmpty) {
                state.activities.add(
                  Activity(
                    id: 'a${state.activities.length + 1}',
                    title: title,
                    subject: 'Creativity',
                    age: '5–7',
                    icon: '🍃',
                    color: AppColors.moss,
                  ),
                );
                state.notifyListeners();
              }
              Navigator.pop(dialogContext);
            },
            child: const Text('Create'),
          ),
        ],
      ),
    );
  }
}
