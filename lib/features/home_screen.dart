import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../core/app_controller.dart';
import '../core/design_style.dart';
import '../ui/app_theme.dart';
import '../ui/buttons.dart';
import '../ui/design_card.dart';
import '../ui/layout.dart';
import '../ui/phone_mockup.dart';
import 'build_mode_screen.dart';
import 'generate_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appController,
      builder: (context, _) {
        final list = appController.homeDesigns;
        return ScreenFrame(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              StylistTopBar(
                title: 'Stylist.AI',
                trailing: IconButton.filledTonal(
                  onPressed: () {},
                  icon: const Icon(CupertinoIcons.person_crop_circle),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SearchPrompt(
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const GenerateScreen(isStandalone: true)),
                      ),
                    ),
                    const SizedBox(height: 28),
                    SizedBox(
                      height: 46,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          ChoiceChipButton(
                            label: 'Trending',
                            selected: appController.homeFilter == null,
                            onTap: () => appController.setHomeFilter(null),
                          ),
                          const SizedBox(width: 10),
                          ...DesignStyle.values.take(5).map(
                            (style) => Padding(
                              padding: const EdgeInsets.only(right: 10),
                              child: ChoiceChipButton(
                                label: style.label,
                                selected: appController.homeFilter == style,
                                onTap: () => appController.setHomeFilter(style),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),
                    const Text(
                      'Your Last Design',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 16),
                    _HeroDesignCard(
                      onBuild: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const BuildModeScreen()),
                      ),
                    ),
                    const SizedBox(height: 30),
                    Row(
                      children: [
                        const Text(
                          'Recommended',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                        ),
                        const Spacer(),
                        TextButton(
                          onPressed: () {},
                          child: const Text('View All'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ...list.take(3).map(
                          (design) => Padding(
                            padding: const EdgeInsets.only(bottom: 14),
                            child: RecommendationTile(
                              design: design,
                              onTap: () {
                                appController.seedGeneration(design);
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => GenerateScreen(
                                      seedDesign: design,
                                      isStandalone: true,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                    const SizedBox(height: 12),
                    PrimaryButton(
                      label: 'Generate New Design',
                      icon: CupertinoIcons.sparkles,
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const GenerateScreen(isStandalone: true)),
                      ),
                    ),
                    const SizedBox(height: 104),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _HeroDesignCard extends StatelessWidget {
  const _HeroDesignCard({required this.onBuild});

  final VoidCallback onBuild;

  @override
  Widget build(BuildContext context) {
    final design = appController.currentDesign;
    return GlassPanel(
      padding: const EdgeInsets.all(26),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 26),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(32),
              gradient: RadialGradient(
                center: Alignment.bottomCenter,
                radius: 1.0,
                colors: [
                  design.accent.withValues(alpha: 0.22),
                  Colors.black.withValues(alpha: 0.18),
                ],
              ),
            ),
            child: Center(
              child: PhoneMockup(design: design, size: PhoneSize.large),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'ACTIVE PROJECT',
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 12,
              fontWeight: FontWeight.w800,
              letterSpacing: 2.4,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            design.title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          Text(
            design.description,
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.muted, height: 1.45),
          ),
          const SizedBox(height: 20),
          PrimaryButton(
            label: 'Resume Editing',
            icon: CupertinoIcons.pencil,
            onPressed: onBuild,
          ),
        ],
      ),
    );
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
      child: Container(
        padding: const EdgeInsets.fromLTRB(22, 5, 5, 5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(99),
          color: Colors.black.withValues(alpha: 0.42),
          border: Border.all(color: AppColors.primary.withValues(alpha: 0.55)),
          boxShadow: [
            BoxShadow(color: AppColors.primary.withValues(alpha: 0.28), blurRadius: 22),
          ],
        ),
        child: Row(
          children: [
            const Icon(CupertinoIcons.search, color: AppColors.muted),
            const SizedBox(width: 16),
            const Expanded(
              child: Text(
                'Describe your vibe...',
                style: TextStyle(color: AppColors.muted, fontSize: 17),
              ),
            ),
            Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: const Icon(CupertinoIcons.mic, color: Color(0xFF00363F)),
            ),
          ],
        ),
      ),
    );
  }
}
