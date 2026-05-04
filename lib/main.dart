import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const StylistApp());
}

class StylistApp extends StatelessWidget {
  const StylistApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AI Phone Stylist',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: Brightness.dark,
          primary: AppColors.primary,
          secondary: AppColors.pink,
          surface: AppColors.surface,
        ),
        useMaterial3: true,
      ),
      home: const OnboardingScreen(),
    );
  }
}

class AppColors {
  static const background = Color(0xFF090910);
  static const surface = Color(0xFF14141D);
  static const primary = Color(0xFFA855F7);
  static const pink = Color(0xFFEC4899);
  static const cyan = Color(0xFF22D3EE);
  static const gold = Color(0xFFF59E0B);
  static const muted = Color(0xFF8B8B98);
}

enum DesignStyle { minimal, dark, anime, luxury, aesthetic, colorful }

extension DesignStyleText on DesignStyle {
  String get label {
    switch (this) {
      case DesignStyle.minimal:
        return 'Minimal';
      case DesignStyle.dark:
        return 'Dark';
      case DesignStyle.anime:
        return 'Anime';
      case DesignStyle.luxury:
        return 'Luxury';
      case DesignStyle.aesthetic:
        return 'Aesthetic';
      case DesignStyle.colorful:
        return 'Colorful';
    }
  }
}

class DesignPack {
  const DesignPack({
    required this.id,
    required this.title,
    required this.style,
    required this.accent,
    required this.iconSet,
    required this.widgets,
    required this.description,
    this.likes = 0,
    this.downloads = 0,
    this.isPremium = false,
  });

  final String id;
  final String title;
  final DesignStyle style;
  final Color accent;
  final String iconSet;
  final List<String> widgets;
  final String description;
  final int likes;
  final int downloads;
  final bool isPremium;
}

const sampleDesigns = [
  DesignPack(
    id: 'midnight-pulse',
    title: 'Midnight Pulse',
    style: DesignStyle.dark,
    accent: Color(0xFF7C3AED),
    iconSet: 'Neon Grid',
    widgets: ['Clock', 'Weather', 'Music'],
    description: 'Deep black wallpaper, violet icons, and glow widgets.',
    likes: 2341,
    downloads: 891,
  ),
  DesignPack(
    id: 'sakura-dream',
    title: 'Sakura Dream',
    style: DesignStyle.anime,
    accent: Color(0xFFEC4899),
    iconSet: 'Soft Sakura',
    widgets: ['Photos', 'Calendar', 'Notes'],
    description: 'Pink anime setup with soft widgets and clean spacing.',
    likes: 1892,
    downloads: 654,
    isPremium: true,
  ),
  DesignPack(
    id: 'pure-slate',
    title: 'Pure Slate',
    style: DesignStyle.minimal,
    accent: Color(0xFF94A3B8),
    iconSet: 'Monochrome',
    widgets: ['Clock', 'Battery', 'Tasks'],
    description: 'A quiet, productive layout with slate icons.',
    likes: 3102,
    downloads: 1204,
  ),
  DesignPack(
    id: 'gold-crown',
    title: 'Gold Crown',
    style: DesignStyle.luxury,
    accent: Color(0xFFF59E0B),
    iconSet: 'Gold Luxe',
    widgets: ['Stocks', 'Clock', 'Weather'],
    description: 'Black and gold premium styling for a polished screen.',
    likes: 987,
    downloads: 312,
    isPremium: true,
  ),
  DesignPack(
    id: 'aurora-flow',
    title: 'Aurora Flow',
    style: DesignStyle.colorful,
    accent: Color(0xFF22D3EE),
    iconSet: 'Aurora Glass',
    widgets: ['Music', 'Fitness', 'Reminders'],
    description: 'Bright gradients, playful icons, and energetic widgets.',
    likes: 1567,
    downloads: 723,
  ),
  DesignPack(
    id: 'rose-petal',
    title: 'Rose Petal',
    style: DesignStyle.aesthetic,
    accent: Color(0xFFF472B6),
    iconSet: 'Rose Soft',
    widgets: ['Calendar', 'Mood', 'Photos'],
    description: 'Soft rose palette with calm daily widgets.',
    likes: 2210,
    downloads: 988,
  ),
];

class AppState extends ChangeNotifier {
  DesignPack? currentDesign = sampleDesigns.first;
  final Set<String> savedIds = {};
  final List<DesignPack> myDesigns = [sampleDesigns.first];

  void setCurrentDesign(DesignPack design) {
    currentDesign = design;
    if (!myDesigns.any((item) => item.id == design.id)) {
      myDesigns.add(design);
    }
    notifyListeners();
  }

  void toggleSaved(String id) {
    savedIds.contains(id) ? savedIds.remove(id) : savedIds.add(id);
    notifyListeners();
  }
}

final appState = AppState();

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int phase = 0;
  int slide = 0;
  String theme = 'Dark';
  final styles = <String>{};
  final usages = <String>{};

  final slides = const [
    ('Choose your style', 'Tell us your aesthetic and daily phone habits.', CupertinoIcons.paintbrush),
    ('AI builds your setup', 'Get wallpaper, icons, widgets, and layout ideas.', CupertinoIcons.sparkles),
    ('Follow simple steps', 'Use the guided build mode to make it real.', CupertinoIcons.check_mark_circled),
  ];

  @override
  Widget build(BuildContext context) {
    if (phase == 0) return _splash();
    if (phase == 1) return _slides();
    return _preferences();
  }

  Widget _splash() {
    return Scaffold(
      body: Stack(
        children: [
          const AmbientBackground(),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const AppLogo(size: 86),
                  const SizedBox(height: 26),
                  const Text(
                    'AI Phone\nStylist',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 42, height: 0.96, fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 14),
                  const Text('Design your iPhone in seconds', style: TextStyle(color: AppColors.muted, fontSize: 18)),
                  const SizedBox(height: 44),
                  PrimaryButton(
                    label: 'Get Started',
                    icon: CupertinoIcons.chevron_right,
                    onPressed: () => setState(() => phase = 1),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _slides() {
    final item = slides[slide];
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  slides.length,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    height: 6,
                    width: index == slide ? 30 : 7,
                    decoration: BoxDecoration(
                      color: index == slide ? AppColors.primary : Colors.white24,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 260),
                  child: Column(
                    key: ValueKey(slide),
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GlassPanel(
                        padding: const EdgeInsets.all(34),
                        child: Icon(item.$3, size: 86, color: AppColors.primary),
                      ),
                      const SizedBox(height: 34),
                      Text(item.$1, textAlign: TextAlign.center, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 14),
                      Text(item.$2, textAlign: TextAlign.center, style: const TextStyle(color: AppColors.muted, fontSize: 17, height: 1.4)),
                    ],
                  ),
                ),
              ),
              Row(
                children: [
                  if (slide > 0) Expanded(child: SecondaryButton(label: 'Back', onPressed: () => setState(() => slide--))),
                  if (slide > 0) const SizedBox(width: 12),
                  Expanded(
                    child: PrimaryButton(
                      label: slide == slides.length - 1 ? 'Set Up My Style' : 'Next',
                      icon: CupertinoIcons.chevron_right,
                      onPressed: () {
                        if (slide == slides.length - 1) {
                          setState(() => phase = 2);
                        } else {
                          setState(() => slide++);
                        }
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _preferences() {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Text('Your style, your rules', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
            const SizedBox(height: 6),
            const Text('Help the AI understand your phone aesthetic.', style: TextStyle(color: AppColors.muted)),
            const SizedBox(height: 30),
            const SectionLabel('Color Mode'),
            Wrap(
              spacing: 10,
              children: ['Dark', 'Light', 'Colorful'].map((item) {
                return ChoiceChipButton(label: item, selected: theme == item, onTap: () => setState(() => theme = item));
              }).toList(),
            ),
            const SizedBox(height: 26),
            const SectionLabel('Aesthetic Style'),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: ['Minimal', 'Aesthetic', 'Anime', 'Luxury', 'Dark', 'Colorful'].map((item) {
                return ChoiceChipButton(
                  label: item,
                  selected: styles.contains(item),
                  onTap: () => setState(() => styles.contains(item) ? styles.remove(item) : styles.add(item)),
                );
              }).toList(),
            ),
            const SizedBox(height: 26),
            const SectionLabel('Main Usage'),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: ['Social', 'Work', 'Gaming', 'Travel', 'Fitness', 'Creative'].map((item) {
                return ChoiceChipButton(
                  label: item,
                  selected: usages.contains(item),
                  onTap: () => setState(() => usages.contains(item) ? usages.remove(item) : usages.add(item)),
                );
              }).toList(),
            ),
            const SizedBox(height: 38),
            PrimaryButton(
              label: 'Build My Style',
              icon: CupertinoIcons.sparkles,
              onPressed: () => Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const MainShell())),
            ),
          ],
        ),
      ),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;

  final pages = const [HomeScreen(), GenerateScreen(), CommunityScreen(), ProfileScreen()];

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appState,
      builder: (context, _) {
        return Scaffold(
          body: pages[index],
          bottomNavigationBar: SafeArea(
            child: Container(
              margin: const EdgeInsets.fromLTRB(18, 0, 18, 14),
              padding: const EdgeInsets.all(8),
              decoration: glassDecoration(radius: 24),
              child: Row(
                children: [
                  _tab(0, CupertinoIcons.house_fill, 'Home'),
                  _tab(1, CupertinoIcons.sparkles, 'Generate'),
                  _tab(2, CupertinoIcons.person_2_fill, 'Community'),
                  _tab(3, CupertinoIcons.person_crop_circle_fill, 'Profile'),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _tab(int tabIndex, IconData icon, String label) {
    final active = index == tabIndex;
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => setState(() => index = tabIndex),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: active ? AppColors.primary.withOpacity(0.18) : Colors.transparent,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 21, color: active ? AppColors.primary : AppColors.muted),
              const SizedBox(height: 3),
              Text(label, style: TextStyle(color: active ? AppColors.primary : AppColors.muted, fontSize: 10, fontWeight: FontWeight.w700)),
            ],
          ),
        ),
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  DesignStyle? filter;

  @override
  Widget build(BuildContext context) {
    final list = filter == null ? sampleDesigns : sampleDesigns.where((item) => item.style == filter).toList();
    return ScreenFrame(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
        children: [
          HeaderRow(title: 'Discover Styles', subtitle: 'Good evening', trailing: IconButton.filledTonal(onPressed: () {}, icon: const Icon(CupertinoIcons.bell))),
          const SizedBox(height: 18),
          SearchPrompt(onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const GenerateScreen(isStandalone: true)))),
          const SizedBox(height: 22),
          GlassPanel(
            child: Row(
              children: [
                PhoneMockup(design: appState.currentDesign ?? sampleDesigns.first, size: PhoneSize.small),
                const SizedBox(width: 18),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Your Setup', style: TextStyle(color: AppColors.primary, fontSize: 12, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 6),
                      Text(appState.currentDesign?.title ?? 'Continue where you left off', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                      const SizedBox(height: 6),
                      const Text('Build Mode - Step 2 of 4', style: TextStyle(color: AppColors.muted, fontSize: 13)),
                      const SizedBox(height: 14),
                      SmallPrimaryButton(label: 'Continue', onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const BuildModeScreen()))),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 42,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                ChoiceChipButton(label: 'Trending', selected: filter == null, onTap: () => setState(() => filter = null)),
                const SizedBox(width: 10),
                ...DesignStyle.values.map(
                  (style) => Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: ChoiceChipButton(label: style.label, selected: filter == style, onTap: () => setState(() => filter = style)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              const Icon(CupertinoIcons.chart_bar_alt_fill, color: AppColors.primary, size: 18),
              const SizedBox(width: 8),
              Text(filter == null ? 'Popular this week' : '${filter!.label} styles', style: const TextStyle(fontWeight: FontWeight.w800)),
              const Spacer(),
              TextButton(onPressed: () {}, child: const Text('See all')),
            ],
          ),
          const SizedBox(height: 8),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: min(4, list.length),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 0.72),
            itemBuilder: (context, i) => DesignCard(
              design: list[i],
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => GenerateScreen(seedDesign: list[i], isStandalone: true))),
            ),
          ),
          const SizedBox(height: 24),
          PrimaryButton(label: 'Generate New Design', icon: CupertinoIcons.sparkles, onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const GenerateScreen(isStandalone: true)))),
        ],
      ),
    );
  }
}

class GenerateScreen extends StatefulWidget {
  const GenerateScreen({super.key, this.seedDesign, this.isStandalone = false});

  final DesignPack? seedDesign;
  final bool isStandalone;

  @override
  State<GenerateScreen> createState() => _GenerateScreenState();
}

class _GenerateScreenState extends State<GenerateScreen> {
  int phase = 0;
  int swipeIndex = 0;
  String prompt = '';
  DesignStyle? selectedStyle;
  List<DesignPack> generated = [];
  final liked = <DesignPack>[];

  @override
  void initState() {
    super.initState();
    selectedStyle = widget.seedDesign?.style;
  }

  @override
  Widget build(BuildContext context) {
    if (phase == 1) return _swipe();
    if (phase == 2) return _results();
    return _input();
  }

  Widget _input() {
    return ScreenFrame(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
        children: [
          if (widget.isStandalone) const BackHeader(title: 'AI Generator') else const PageTitle(title: 'AI Generator', subtitle: 'Describe your vibe and let AI do the rest'),
          const SizedBox(height: 18),
          TextField(minLines: 4, maxLines: 5, onChanged: (value) => prompt = value, decoration: inputDecoration('Dark purple space aesthetic with minimal icons and glowing widgets...')),
          const SizedBox(height: 18),
          const Center(child: Text('or pick a style', style: TextStyle(color: AppColors.muted))),
          const SizedBox(height: 18),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: DesignStyle.values.map((style) {
              return ChoiceChipButton(label: style.label, selected: selectedStyle == style, onTap: () => setState(() => selectedStyle = selectedStyle == style ? null : style));
            }).toList(),
          ),
          const SizedBox(height: 34),
          PrimaryButton(
            label: 'Generate Designs',
            icon: CupertinoIcons.sparkles,
            onPressed: () {
              generated = _generatedDesigns(selectedStyle ?? DesignStyle.dark, prompt);
              setState(() => phase = 1);
            },
          ),
        ],
      ),
    );
  }

  Widget _swipe() {
    final current = generated[swipeIndex];
    return ScreenFrame(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                children: [
                  const Text("What's your vibe?", style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
                  const Spacer(),
                  Text('${swipeIndex + 1}/${generated.length}', style: const TextStyle(color: AppColors.muted)),
                ],
              ),
              const SizedBox(height: 18),
              LinearProgressIndicator(value: (swipeIndex + 1) / generated.length, borderRadius: BorderRadius.circular(99), backgroundColor: Colors.white10, minHeight: 6),
              const SizedBox(height: 28),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 260),
                  child: Column(
                    key: ValueKey(current.id),
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      PhoneMockup(design: current, size: PhoneSize.xlarge),
                      const SizedBox(height: 24),
                      Text(current.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
                      const SizedBox(height: 8),
                      Text(current.description, textAlign: TextAlign.center, style: const TextStyle(color: AppColors.muted, height: 1.35)),
                      const SizedBox(height: 14),
                      Wrap(spacing: 8, children: current.widgets.map((item) => MiniPill(item)).toList()),
                    ],
                  ),
                ),
              ),
              Row(
                children: [
                  Expanded(child: SecondaryButton(label: 'Skip', icon: CupertinoIcons.xmark, onPressed: () => _swipeDirection(false))),
                  const SizedBox(width: 12),
                  Expanded(child: PrimaryButton(label: 'Love it', icon: CupertinoIcons.heart_fill, onPressed: () => _swipeDirection(true))),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _results() {
    final results = liked.isEmpty ? generated : liked;
    return ScreenFrame(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
        children: [
          const PageTitle(title: 'Your Designs Are Ready', subtitle: 'Pick your favorite to build.'),
          const SizedBox(height: 18),
          ...results.map(
            (design) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: GlassPanel(
                child: Row(
                  children: [
                    PhoneMockup(design: design, size: PhoneSize.small),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(design.title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                          const SizedBox(height: 4),
                          Text(design.style.label, style: const TextStyle(color: AppColors.muted)),
                          const SizedBox(height: 8),
                          Wrap(spacing: 6, runSpacing: 6, children: design.widgets.take(2).map((item) => MiniPill(item)).toList()),
                        ],
                      ),
                    ),
                    SmallPrimaryButton(
                      label: 'Build',
                      onPressed: () {
                        appState.setCurrentDesign(design);
                        Navigator.of(context).push(MaterialPageRoute(builder: (_) => const BuildModeScreen()));
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          SecondaryButton(
            label: 'Generate Again',
            icon: CupertinoIcons.refresh,
            onPressed: () => setState(() {
              phase = 0;
              swipeIndex = 0;
              generated = [];
              liked.clear();
            }),
          ),
        ],
      ),
    );
  }

  void _swipeDirection(bool didLike) {
    if (didLike) liked.add(generated[swipeIndex]);
    if (swipeIndex == generated.length - 1) {
      setState(() => phase = 2);
    } else {
      setState(() => swipeIndex++);
    }
  }

  List<DesignPack> _generatedDesigns(DesignStyle style, String userPrompt) {
    final base = sampleDesigns.where((item) => item.style == style).toList();
    final seed = base.isNotEmpty ? base.first : sampleDesigns.first;
    return [
      seed,
      DesignPack(
        id: 'custom-${style.name}-1',
        title: '${style.label} Signal',
        style: style,
        accent: seed.accent,
        iconSet: '${style.label} Glass',
        widgets: ['Clock', 'Weather', 'Focus'],
        description: userPrompt.isEmpty ? 'A polished ${style.label.toLowerCase()} setup tuned for daily use.' : 'Generated around "$userPrompt".',
      ),
      DesignPack(
        id: 'custom-${style.name}-2',
        title: '${style.label} Studio',
        style: style,
        accent: Color.lerp(seed.accent, AppColors.pink, 0.35)!,
        iconSet: '${style.label} Studio',
        widgets: ['Music', 'Calendar', 'Battery'],
        description: 'A second variation with stronger widget hierarchy and softer icons.',
      ),
      DesignPack(
        id: 'custom-${style.name}-3',
        title: '${style.label} Focus',
        style: style,
        accent: Color.lerp(seed.accent, AppColors.cyan, 0.35)!,
        iconSet: '${style.label} Focus',
        widgets: ['Tasks', 'Notes', 'Reminders'],
        description: 'A cleaner layout for fewer distractions and faster app access.',
      ),
    ];
  }
}

class BuildModeScreen extends StatefulWidget {
  const BuildModeScreen({super.key});

  @override
  State<BuildModeScreen> createState() => _BuildModeScreenState();
}

class _BuildModeScreenState extends State<BuildModeScreen> {
  int currentStep = 0;
  final done = <int>{};

  final steps = const [
    BuildStep('Download Assets', CupertinoIcons.arrow_down_circle, 'Get your icons and wallpapers', ['Save the wallpaper and icon pack to Photos.', 'Create one album for this setup.', 'Keep all assets visible before opening Shortcuts.']),
    BuildStep('Create App Icons', CupertinoIcons.square_grid_2x2, 'Use Shortcuts to customize icons', ['Open Shortcuts and create a new shortcut.', 'Choose Open App and select the target app.', 'Use Add to Home Screen and pick the custom icon.']),
    BuildStep('Add Widgets', CupertinoIcons.rectangle_grid_1x2, 'Place widgets on your home screen', ['Long press the home screen and tap Add.', 'Pick your widget app and select the right size.', 'Match the widget color to the generated setup.']),
    BuildStep('Arrange Layout', CupertinoIcons.rectangle_grid_3x2, 'Perfect the final screen', ['Move core apps into the dock.', 'Place widgets before decorative icons.', 'Apply the wallpaper and check contrast.']),
  ];

  @override
  Widget build(BuildContext context) {
    if (done.length == steps.length) return _finished();
    final step = steps[currentStep];
    return ScreenFrame(
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const BackHeader(title: 'Build Mode', inline: true),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Text('${done.length}/${steps.length} done', style: const TextStyle(color: AppColors.muted)),
                      const Spacer(),
                      Text('${((done.length / steps.length) * 100).round()}%', style: const TextStyle(fontWeight: FontWeight.w800)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(value: done.length / steps.length, borderRadius: BorderRadius.circular(99), minHeight: 7, backgroundColor: Colors.white10),
                ],
              ),
            ),
            SizedBox(
              height: 44,
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                scrollDirection: Axis.horizontal,
                itemCount: steps.length,
                itemBuilder: (context, i) => Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: ChoiceChipButton(label: 'Step ${i + 1}', selected: currentStep == i, done: done.contains(i), onTap: () => setState(() => currentStep = i)),
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  GlassPanel(
                    child: Row(
                      children: [
                        Icon(step.icon, color: AppColors.primary, size: 46),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Step ${currentStep + 1} of ${steps.length}', style: const TextStyle(color: AppColors.primary, fontSize: 12, fontWeight: FontWeight.w800)),
                              const SizedBox(height: 5),
                              Text(step.title, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w900)),
                              const SizedBox(height: 4),
                              Text(step.subtitle, style: const TextStyle(color: AppColors.muted)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  GlassPanel(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SectionLabel('How to do it'),
                        const SizedBox(height: 4),
                        ...step.instructions.asMap().entries.map((entry) => InstructionRow(index: entry.key + 1, text: entry.value)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  GlassPanel(
                    child: Row(
                      children: [
                        const Icon(CupertinoIcons.cursor_rays, color: AppColors.gold),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            currentStep == 1 ? 'Interactive guide: follow the highlighted tap targets in Shortcuts.' : 'Tip: complete this step on your iPhone, then return here.',
                            style: const TextStyle(color: AppColors.gold, height: 1.3),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: PrimaryButton(
                label: currentStep == steps.length - 1 ? 'All Done' : 'Step ${currentStep + 1} Done - Next',
                icon: CupertinoIcons.check_mark_circled,
                onPressed: () => setState(() {
                  done.add(currentStep);
                  if (currentStep < steps.length - 1) currentStep++;
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _finished() {
    return ScreenFrame(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const AppLogo(size: 74),
              const SizedBox(height: 24),
              const Text('Your Setup is Ready', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900)),
              const SizedBox(height: 10),
              const Text('You completed all steps. Save it, share it, or generate a fresh variation.', textAlign: TextAlign.center, style: TextStyle(color: AppColors.muted, height: 1.4)),
              const SizedBox(height: 28),
              PhoneMockup(design: appState.currentDesign ?? sampleDesigns.first, size: PhoneSize.large),
              const SizedBox(height: 28),
              Row(
                children: [
                  Expanded(child: SecondaryButton(label: 'Share', icon: CupertinoIcons.share, onPressed: () {})),
                  const SizedBox(width: 12),
                  Expanded(child: PrimaryButton(label: 'Done', icon: CupertinoIcons.check_mark, onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst))),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  String tab = 'Trending';
  String query = '';

  @override
  Widget build(BuildContext context) {
    final filtered = sampleDesigns.where((item) {
      final matchesTab = tab == 'Trending' || tab == 'New' || item.isPremium;
      final matchesQuery = query.isEmpty || item.title.toLowerCase().contains(query.toLowerCase()) || item.style.label.toLowerCase().contains(query.toLowerCase());
      return matchesTab && matchesQuery;
    }).toList();

    return ScreenFrame(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
        children: [
          const PageTitle(title: 'Community', subtitle: 'Discover designs from the world'),
          const SizedBox(height: 18),
          TextField(onChanged: (value) => setState(() => query = value), decoration: inputDecoration('Search styles, tags...').copyWith(prefixIcon: const Icon(CupertinoIcons.search))),
          const SizedBox(height: 14),
          Row(
            children: ['Trending', 'New', 'Premium'].map((item) {
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChipButton(label: item, selected: tab == item, onTap: () => setState(() => tab = item)),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 22),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filtered.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 0.72),
            itemBuilder: (context, i) => DesignCard(
              design: filtered[i],
              onTap: () {
                appState.toggleSaved(filtered[i].id);
                setState(() {});
              },
            ),
          ),
          const SizedBox(height: 24),
          GlassPanel(
            child: Column(
              children: [
                const Icon(Icons.workspace_premium, color: AppColors.gold, size: 30),
                const SizedBox(height: 10),
                const Text('Unlock Premium Packs', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
                const SizedBox(height: 8),
                const Text('Access exclusive designer packs and unlimited downloads.', textAlign: TextAlign.center, style: TextStyle(color: AppColors.muted)),
                const SizedBox(height: 16),
                PrimaryButton(label: 'Upgrade to Premium', icon: Icons.workspace_premium, onPressed: () {}),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String tab = 'My Designs';

  @override
  Widget build(BuildContext context) {
    return ScreenFrame(
      child: AnimatedBuilder(
        animation: appState,
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
            children: [
              HeaderRow(title: 'Profile', trailing: IconButton.filledTonal(onPressed: () {}, icon: const Icon(CupertinoIcons.settings))),
              const SizedBox(height: 18),
              GlassPanel(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(gradient: const LinearGradient(colors: [AppColors.primary, AppColors.pink]), borderRadius: BorderRadius.circular(22)),
                          child: const Center(child: Text('S', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900))),
                        ),
                        const SizedBox(width: 16),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Stylist', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 19)),
                              SizedBox(height: 4),
                              Text('Free Plan', style: TextStyle(color: AppColors.gold, fontWeight: FontWeight.w700)),
                            ],
                          ),
                        ),
                        SmallPrimaryButton(label: 'Upgrade', onPressed: () {}),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        StatBlock(label: 'Designs', value: '${appState.myDesigns.length}'),
                        const StatBlock(label: 'Plan', value: 'Free'),
                        StatBlock(label: 'Saved', value: '${appState.savedIds.length}'),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              Row(
                children: ['My Designs', 'Favorites', 'Downloads'].map((item) {
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChipButton(label: item, selected: tab == item, onTap: () => setState(() => tab = item)),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 18),
              _profileContent(),
              const SizedBox(height: 24),
              GlassPanel(
                child: Row(
                  children: [
                    const Icon(Icons.workspace_premium, color: AppColors.gold, size: 32),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Go Premium', style: TextStyle(fontWeight: FontWeight.w900)),
                          SizedBox(height: 4),
                          Text('Unlimited AI designs and exclusive packs.', style: TextStyle(color: AppColors.muted, fontSize: 13)),
                        ],
                      ),
                    ),
                    SmallPrimaryButton(label: 'Go', onPressed: () {}),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _profileContent() {
    if (tab == 'Favorites') return const EmptyState(icon: CupertinoIcons.heart, text: 'Liked designs will appear here.');
    if (tab == 'Downloads') return const EmptyState(icon: CupertinoIcons.arrow_down_circle, text: 'Downloaded packs will appear here.');
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: appState.myDesigns.length + 1,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 0.72),
      itemBuilder: (context, i) {
        if (i == appState.myDesigns.length) {
          return InkWell(
            borderRadius: BorderRadius.circular(24),
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const GenerateScreen(isStandalone: true))),
            child: const GlassPanel(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(CupertinoIcons.sparkles, color: AppColors.primary, size: 28),
                  SizedBox(height: 10),
                  Text('New Design', style: TextStyle(color: AppColors.muted)),
                ],
              ),
            ),
          );
        }
        return DesignCard(design: appState.myDesigns[i], onTap: () {});
      },
    );
  }
}

class BuildStep {
  const BuildStep(this.title, this.icon, this.subtitle, this.instructions);

  final String title;
  final IconData icon;
  final String subtitle;
  final List<String> instructions;
}

class ScreenFrame extends StatelessWidget {
  const ScreenFrame({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(children: [const AmbientBackground(), child]);
  }
}

class AmbientBackground extends StatelessWidget {
  const AmbientBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF090910), Color(0xFF11111B), Color(0xFF090910)]),
      ),
    );
  }
}

class AppLogo extends StatelessWidget {
  const AppLogo({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [AppColors.primary, AppColors.pink]),
        borderRadius: BorderRadius.circular(size * 0.28),
        boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.35), blurRadius: 38)],
      ),
      child: Icon(CupertinoIcons.sparkles, size: size * 0.42, color: Colors.white),
    );
  }
}

enum PhoneSize { small, medium, large, xlarge }

class PhoneMockup extends StatelessWidget {
  const PhoneMockup({super.key, required this.design, this.size = PhoneSize.medium});

  final DesignPack design;
  final PhoneSize size;

  @override
  Widget build(BuildContext context) {
    final dimensions = switch (size) {
      PhoneSize.small => const Size(86, 148),
      PhoneSize.medium => const Size(134, 232),
      PhoneSize.large => const Size(178, 310),
      PhoneSize.xlarge => const Size(218, 378),
    };

    return SizedBox(
      width: dimensions.width,
      height: dimensions.height,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(dimensions.width * 0.18),
          border: Border.all(color: Colors.white12, width: 2),
          boxShadow: const [BoxShadow(color: Colors.black54, blurRadius: 24, offset: Offset(0, 14))],
        ),
        padding: const EdgeInsets.all(4),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(dimensions.width * 0.15),
          child: Container(
            decoration: BoxDecoration(gradient: phoneGradient(design.accent)),
            child: Stack(
              children: [
                Positioned(
                  top: 9,
                  left: 12,
                  right: 12,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('9:41', style: TextStyle(fontSize: 8, fontWeight: FontWeight.w800)),
                      Container(width: 34, height: 10, decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(99))),
                      const Icon(CupertinoIcons.battery_100, size: 11),
                    ],
                  ),
                ),
                Positioned(
                  top: dimensions.height * 0.16,
                  left: 12,
                  right: 12,
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 12,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4, crossAxisSpacing: 8, mainAxisSpacing: 8),
                    itemBuilder: (context, index) => Container(
                      decoration: BoxDecoration(
                        color: design.accent.withOpacity(0.18),
                        borderRadius: BorderRadius.circular(9),
                        border: Border.all(color: design.accent.withOpacity(0.25)),
                      ),
                      child: Center(
                        child: Container(width: 11, height: 11, decoration: BoxDecoration(color: design.accent.withOpacity(0.72), borderRadius: BorderRadius.circular(3))),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 12,
                  right: 12,
                  bottom: 12,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: Colors.white.withOpacity(0.10), borderRadius: BorderRadius.circular(18), border: Border.all(color: Colors.white10)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: List.generate(4, (_) => Container(width: 20, height: 20, decoration: BoxDecoration(color: design.accent.withOpacity(0.35), borderRadius: BorderRadius.circular(7)))),
                    ),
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

LinearGradient phoneGradient(Color accent) {
  final dark = Color.lerp(Colors.black, accent, 0.16)!;
  final mid = Color.lerp(const Color(0xFF111827), accent, 0.32)!;
  return LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [dark, mid, Colors.black]);
}

class DesignCard extends StatelessWidget {
  const DesignCard({super.key, required this.design, required this.onTap});

  final DesignPack design;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final saved = appState.savedIds.contains(design.id);
    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: onTap,
      child: GlassPanel(
        padding: EdgeInsets.zero,
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Stack(
                  children: [
                    PhoneMockup(design: design, size: PhoneSize.small),
                    if (design.isPremium)
                      Positioned(
                        top: 0,
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                          decoration: BoxDecoration(color: AppColors.gold.withOpacity(0.18), borderRadius: BorderRadius.circular(8)),
                          child: const Icon(Icons.workspace_premium, color: AppColors.gold, size: 12),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(design.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w900)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(CupertinoIcons.heart, size: 13, color: saved ? AppColors.pink : AppColors.muted),
                      const SizedBox(width: 4),
                      Text('${design.likes + (saved ? 1 : 0)}', style: const TextStyle(color: AppColors.muted, fontSize: 11)),
                      const SizedBox(width: 10),
                      const Icon(CupertinoIcons.arrow_down_circle, size: 13, color: AppColors.muted),
                      const SizedBox(width: 4),
                      Text('${design.downloads}', style: const TextStyle(color: AppColors.muted, fontSize: 11)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HeaderRow extends StatelessWidget {
  const HeaderRow({super.key, required this.title, this.subtitle, this.trailing});

  final String title;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Row(
        children: [
          Expanded(child: PageTitle(title: title, subtitle: subtitle)),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

class PageTitle extends StatelessWidget {
  const PageTitle({super.key, required this.title, this.subtitle});

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (subtitle != null) Text(subtitle!, style: const TextStyle(color: AppColors.muted, fontSize: 14)),
        Text(title, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
      ],
    );
  }
}

class BackHeader extends StatelessWidget {
  const BackHeader({super.key, required this.title, this.inline = false});

  final String title;
  final bool inline;

  @override
  Widget build(BuildContext context) {
    final row = Row(
      children: [
        IconButton.filledTonal(onPressed: () => Navigator.of(context).maybePop(), icon: const Icon(CupertinoIcons.chevron_left)),
        const SizedBox(width: 10),
        Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
      ],
    );
    return inline ? row : SafeArea(bottom: false, child: row);
  }
}

class SearchPrompt extends StatelessWidget {
  const SearchPrompt({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: onTap,
      child: const GlassPanel(
        child: Row(
          children: [
            Icon(CupertinoIcons.search, color: AppColors.muted),
            SizedBox(width: 12),
            Expanded(child: Text('Describe your vibe...', style: TextStyle(color: AppColors.muted))),
            Icon(CupertinoIcons.sparkles, color: AppColors.primary),
          ],
        ),
      ),
    );
  }
}

class GlassPanel extends StatelessWidget {
  const GlassPanel({super.key, required this.child, this.padding = const EdgeInsets.all(16)});

  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Container(padding: padding, decoration: glassDecoration(), child: child);
  }
}

BoxDecoration glassDecoration({double radius = 24}) {
  return BoxDecoration(
    color: Colors.white.withOpacity(0.055),
    borderRadius: BorderRadius.circular(radius),
    border: Border.all(color: Colors.white.withOpacity(0.09)),
  );
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({super.key, required this.label, required this.onPressed, this.icon});

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [AppColors.primary, AppColors.pink]),
          borderRadius: BorderRadius.circular(22),
          boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.28), blurRadius: 28)],
        ),
        child: FilledButton(
          style: FilledButton.styleFrom(backgroundColor: Colors.transparent, shadowColor: Colors.transparent, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22))),
          onPressed: onPressed,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) Icon(icon, size: 20),
              if (icon != null) const SizedBox(width: 9),
              Text(label, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
            ],
          ),
        ),
      ),
    );
  }
}

class SecondaryButton extends StatelessWidget {
  const SecondaryButton({super.key, required this.label, required this.onPressed, this.icon});

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: OutlinedButton.icon(
        icon: icon == null ? const SizedBox.shrink() : Icon(icon),
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Colors.white12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
          backgroundColor: Colors.white.withOpacity(0.045),
        ),
        label: Text(label, style: const TextStyle(fontWeight: FontWeight.w800)),
      ),
    );
  }
}

class SmallPrimaryButton extends StatelessWidget {
  const SmallPrimaryButton({super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(backgroundColor: AppColors.primary, padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13)),
    );
  }
}

class ChoiceChipButton extends StatelessWidget {
  const ChoiceChipButton({super.key, required this.label, required this.selected, required this.onTap, this.done = false});

  final String label;
  final bool selected;
  final bool done;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 11),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : done ? Colors.green.withOpacity(0.16) : Colors.white.withOpacity(0.055),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: selected ? AppColors.primary : Colors.white.withOpacity(0.08)),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(color: selected ? Colors.white : done ? Colors.greenAccent : AppColors.muted, fontWeight: FontWeight.w800, fontSize: 13),
        ),
      ),
    );
  }
}

class SectionLabel extends StatelessWidget {
  const SectionLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(text.toUpperCase(), style: const TextStyle(color: AppColors.muted, fontSize: 12, fontWeight: FontWeight.w900, letterSpacing: 0.8)),
    );
  }
}

class InstructionRow extends StatelessWidget {
  const InstructionRow({super.key, required this.index, required this.text});

  final int index;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.18), shape: BoxShape.circle),
            child: Center(child: Text('$index', style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w900))),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: const TextStyle(height: 1.35))),
        ],
      ),
    );
  }
}

class MiniPill extends StatelessWidget {
  const MiniPill(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.07), borderRadius: BorderRadius.circular(99)),
      child: Text(text, style: const TextStyle(color: AppColors.muted, fontSize: 11, fontWeight: FontWeight.w700)),
    );
  }
}

class StatBlock extends StatelessWidget {
  const StatBlock({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(value, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w900)),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: AppColors.muted, fontSize: 12)),
        ],
      ),
    );
  }
}

class EmptyState extends StatelessWidget {
  const EmptyState({super.key, required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 42),
      child: Column(
        children: [
          Icon(icon, color: AppColors.muted.withOpacity(0.4), size: 42),
          const SizedBox(height: 12),
          Text(text, style: const TextStyle(color: AppColors.muted)),
        ],
      ),
    );
  }
}

InputDecoration inputDecoration(String hint) {
  return InputDecoration(
    hintText: hint,
    hintStyle: const TextStyle(color: AppColors.muted),
    filled: true,
    fillColor: Colors.white.withOpacity(0.055),
    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(22), borderSide: const BorderSide(color: Colors.white12)),
    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(22), borderSide: const BorderSide(color: AppColors.primary)),
  );
}
