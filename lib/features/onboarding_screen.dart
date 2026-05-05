import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../core/design_style.dart';
import '../ui/app_theme.dart';
import '../ui/buttons.dart';
import '../ui/layout.dart';
import 'app_shell.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int phase = 0;
  int slide = 0;
  String theme = 'Dark';
  final styles = <DesignStyle>{};
  final usages = <String>{};

  final slides = const [
    (
      'Choose your style',
      'Tell us your aesthetic and daily phone habits.',
      CupertinoIcons.paintbrush,
    ),
    (
      'AI builds your setup',
      'Get wallpaper, icons, widgets, and layout ideas.',
      CupertinoIcons.sparkles,
    ),
    (
      'Follow simple steps',
      'Use the guided build mode to make it real.',
      CupertinoIcons.check_mark_circled,
    ),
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
                    style: TextStyle(
                      fontSize: 42,
                      height: 0.96,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Design your iPhone in seconds',
                    style: TextStyle(color: AppColors.muted, fontSize: 18),
                  ),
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
                      Text(
                        item.$1,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        item.$2,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppColors.muted,
                          fontSize: 17,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Row(
                children: [
                  if (slide > 0)
                    Expanded(
                      child: SecondaryButton(
                        label: 'Back',
                        onPressed: () => setState(() => slide--),
                      ),
                    ),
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
            const Text(
              'Your style, your rules',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 6),
            const Text(
              'Help the AI understand your phone aesthetic.',
              style: TextStyle(color: AppColors.muted),
            ),
            const SizedBox(height: 30),
            const SectionLabel('Color Mode'),
            Wrap(
              spacing: 10,
              children: ['Dark', 'Light', 'Colorful'].map((item) {
                return ChoiceChipButton(
                  label: item,
                  selected: theme == item,
                  onTap: () => setState(() => theme = item),
                );
              }).toList(),
            ),
            const SizedBox(height: 26),
            const SectionLabel('Aesthetic Style'),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: DesignStyle.values.map((item) {
                return ChoiceChipButton(
                  label: item.label,
                  selected: styles.contains(item),
                  onTap: () => setState(
                    () => styles.contains(item) ? styles.remove(item) : styles.add(item),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 26),
            const SectionLabel('Main Usage'),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: ['Social', 'Work', 'Gaming', 'Creative'].map((item) {
                return ChoiceChipButton(
                  label: item,
                  selected: usages.contains(item),
                  onTap: () => setState(
                    () => usages.contains(item) ? usages.remove(item) : usages.add(item),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 38),
            PrimaryButton(
              label: 'Build My Style',
              icon: CupertinoIcons.sparkles,
              onPressed: () => Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const AppShell()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
