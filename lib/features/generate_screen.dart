import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../core/app_controller.dart';
import '../core/design_style.dart';
import '../core/models.dart';
import '../ui/app_theme.dart';
import '../ui/buttons.dart';
import '../ui/layout.dart';
import '../ui/phone_mockup.dart';
import 'build_mode_screen.dart';

class GenerateScreen extends StatefulWidget {
  const GenerateScreen({super.key, this.seedDesign, this.isStandalone = false});

  final DesignModel? seedDesign;
  final bool isStandalone;

  @override
  State<GenerateScreen> createState() => _GenerateScreenState();
}

class _GenerateScreenState extends State<GenerateScreen> {
  final promptController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.seedDesign != null) {
      appController.seedGeneration(widget.seedDesign!);
    }
    promptController.text = appController.prompt;
  }

  @override
  void dispose() {
    promptController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appController,
      builder: (context, _) {
        switch (appController.generationPhase) {
          case GenerationPhase.loading:
            return _loading();
          case GenerationPhase.swipe:
            return const SwipeLearningScreen();
          case GenerationPhase.results:
            return const GenerationResultsScreen();
          case GenerationPhase.input:
            return _input();
        }
      },
    );
  }

  Widget _input() {
    return ScreenFrame(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          StylistTopBar(
            title: 'Styling Lab',
            leadingIcon: widget.isStandalone
                ? CupertinoIcons.chevron_left
                : CupertinoIcons.sparkles,
            onLeadingTap:
                widget.isStandalone ? () => Navigator.of(context).maybePop() : null,
            trailing: IconButton(
              onPressed: () {},
              icon: const Icon(CupertinoIcons.settings, color: AppColors.primary),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 104),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Text(
                      'Prompt Mode',
                      style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
                    ),
                    Spacer(),
                    Text(
                      'V2.4 ENGINE',
                      style: TextStyle(
                        color: AppColors.muted,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.6,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                GlassPanel(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      TextField(
                        controller: promptController,
                        minLines: 4,
                        maxLines: 5,
                        onChanged: appController.setPrompt,
                        decoration: inputDecoration('Describe your dream setup...'),
                      ),
                      const SizedBox(height: 18),
                      PrimaryButton(
                        label: 'Generate',
                        icon: CupertinoIcons.bolt_fill,
                        onPressed: appController.generateDesigns,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: DesignStyle.values.map((style) {
                    return ChoiceChipButton(
                      label: style.label,
                      selected: appController.selectedStyle == style,
                      onTap: () => appController.setSelectedStyle(style),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  height: 315,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: appController.homeDesigns.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 16),
                    itemBuilder: (context, index) {
                      final design = appController.homeDesigns[index];
                      return Container(
                        width: 250,
                        decoration: glassDecoration(radius: 24),
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          children: [
                            Expanded(
                              child: Center(
                                child: PhoneMockup(
                                  design: design,
                                  size: PhoneSize.medium,
                                ),
                              ),
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    design.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(fontWeight: FontWeight.w800),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                SmallPrimaryButton(
                                  label: 'Apply',
                                  onPressed: () {
                                    appController.seedGeneration(design);
                                    appController.generateDesigns();
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _loading() {
    return const ScreenFrame(
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppLogo(size: 78),
              SizedBox(height: 28),
              Text(
                'Building your setup',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
              ),
              SizedBox(height: 10),
              Text(
                'Creating wallpaper direction, icons, widgets, and layout ideas.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.muted, height: 1.4),
              ),
              SizedBox(height: 28),
              LinearProgressIndicator(minHeight: 7, color: AppColors.primary),
            ],
          ),
        ),
      ),
    );
  }
}

class SwipeLearningScreen extends StatelessWidget {
  const SwipeLearningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final current = appController.currentSwipeDesign;
    if (current == null) return const SizedBox.shrink();

    return ScreenFrame(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                children: [
                  const Text(
                    'Swipe Lab',
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
                  ),
                  const Spacer(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text(
                        'Training AI: 65%',
                        style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 5),
                      SizedBox(
                        width: 108,
                        child: LinearProgressIndicator(
                          value: 0.65,
                          color: AppColors.primary,
                          backgroundColor: Colors.white12,
                          minHeight: 4,
                          borderRadius: BorderRadius.circular(99),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 18),
              LinearProgressIndicator(
                value: (appController.swipeIndex + 1) /
                    appController.generatedDesigns.length,
                borderRadius: BorderRadius.circular(99),
                backgroundColor: Colors.white10,
                minHeight: 6,
              ),
              const SizedBox(height: 22),
              Expanded(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 260),
                      child: Transform.rotate(
                        key: ValueKey(current.id),
                        angle: 0.035,
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(42),
                            color: Colors.black.withValues(alpha: 0.22),
                            border: Border.all(color: Colors.white.withValues(alpha: 0.16)),
                            boxShadow: [
                              BoxShadow(
                                color: current.accent.withValues(alpha: 0.2),
                                blurRadius: 38,
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              PhoneMockup(design: current, size: PhoneSize.xlarge),
                              const SizedBox(height: 18),
                              Text(
                                current.title,
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                current.description,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: AppColors.muted,
                                  height: 1.35,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _SwipeActionButton(
                    icon: CupertinoIcons.xmark,
                    color: AppColors.pink,
                    onPressed: () => appController.swipeCurrent(liked: false),
                  ),
                  const SizedBox(width: 36),
                  _SwipeActionButton(
                    icon: CupertinoIcons.check_mark,
                    color: AppColors.primary,
                    onPressed: () => appController.swipeCurrent(liked: true),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SwipeActionButton extends StatelessWidget {
  const _SwipeActionButton({
    required this.icon,
    required this.color,
    required this.onPressed,
  });

  final IconData icon;
  final Color color;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      customBorder: const CircleBorder(),
      onTap: onPressed,
      child: Container(
        width: 66,
        height: 66,
        decoration: BoxDecoration(
          color: AppColors.surface.withValues(alpha: 0.86),
          shape: BoxShape.circle,
          border: Border.all(color: color.withValues(alpha: 0.34)),
          boxShadow: [
            BoxShadow(color: color.withValues(alpha: 0.28), blurRadius: 22),
          ],
        ),
        child: Icon(icon, color: color, size: 32),
      ),
    );
  }
}

class GenerationResultsScreen extends StatelessWidget {
  const GenerationResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final results = appController.resultDesigns;
    return ScreenFrame(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
        children: [
          const PageTitle(
            title: 'Your Designs Are Ready',
            subtitle: 'Pick your favorite to build.',
          ),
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
                          Text(
                            design.title,
                            style: const TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            design.style.label,
                            style: const TextStyle(color: AppColors.muted),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: design.widgets.take(2).map((item) => MiniPill(item)).toList(),
                          ),
                        ],
                      ),
                    ),
                    SmallPrimaryButton(
                      label: 'Build',
                      onPressed: () {
                        appController.selectDesignForBuild(design);
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const BuildModeScreen()),
                        );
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
            onPressed: appController.resetGeneration,
          ),
        ],
      ),
    );
  }
}
