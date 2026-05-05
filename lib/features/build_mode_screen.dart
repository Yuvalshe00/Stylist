import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../core/app_controller.dart';
import '../core/mock_data.dart';
import '../ui/app_theme.dart';
import '../ui/buttons.dart';
import '../ui/instruction_row.dart';
import '../ui/layout.dart';
import '../ui/phone_mockup.dart';

class BuildModeScreen extends StatelessWidget {
  const BuildModeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appController,
      builder: (context, _) {
        if (appController.buildComplete) return const BuildCompleteScreen();

        return ScreenFrame(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              StylistTopBar(
                title: 'Styling Lab',
                trailing: IconButton(
                  onPressed: () {},
                  icon: const Icon(CupertinoIcons.settings, color: AppColors.muted),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 104),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 28),
                      decoration: glassDecoration(radius: 24),
                      child: Center(
                        child: PhoneMockup(
                          design: appController.currentDesign,
                          size: PhoneSize.large,
                        ),
                      ),
                    ),
                    const SizedBox(height: 34),
                    Center(
                      child: _CircularProgress(value: appController.buildProgress),
                    ),
                    const SizedBox(height: 36),
                    const Text(
                      'Implementation Guide',
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: 20),
                    ...buildSteps.asMap().entries.map(
                          (entry) => Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: _BuildGuideCard(
                              index: entry.key,
                              active: appController.buildStepIndex == entry.key,
                              done: appController.completedBuildStepIds.contains(entry.value.id),
                              title: entry.value.title,
                              subtitle: entry.value.subtitle,
                              instructions: entry.value.instructions,
                              tip: entry.value.tip,
                            ),
                          ),
                        ),
                    PrimaryButton(
                      label: appController.buildStepIndex == buildSteps.length - 1
                          ? 'All Done'
                          : 'Step ${appController.buildStepIndex + 1} Done - Next',
                      icon: CupertinoIcons.check_mark_circled,
                      onPressed: appController.completeCurrentBuildStep,
                    ),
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

class _CircularProgress extends StatelessWidget {
  const _CircularProgress({required this.value});

  final double value;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: 134,
          height: 134,
          child: CircularProgressIndicator(
            value: value,
            strokeWidth: 3,
            color: AppColors.primary,
            backgroundColor: AppColors.surfaceHigh,
          ),
        ),
        Container(
          width: 112,
          height: 112,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.background,
            boxShadow: [
              BoxShadow(color: AppColors.primary.withValues(alpha: 0.24), blurRadius: 22),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${(value * 100).round()}%',
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 34,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const Text(
                'COMPLETE',
                style: TextStyle(
                  color: AppColors.muted,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BuildGuideCard extends StatelessWidget {
  const _BuildGuideCard({
    required this.index,
    required this.active,
    required this.done,
    required this.title,
    required this.subtitle,
    required this.instructions,
    required this.tip,
  });

  final int index;
  final bool active;
  final bool done;
  final String title;
  final String subtitle;
  final List<String> instructions;
  final String tip;

  @override
  Widget build(BuildContext context) {
    final borderColor = active ? AppColors.primary : Colors.white.withValues(alpha: 0.10);
    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: () => appController.setBuildStep(index),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: glassDecoration(radius: 24).copyWith(
          border: Border.all(color: borderColor.withValues(alpha: active ? 0.65 : 1)),
          color: active ? AppColors.primary.withValues(alpha: 0.06) : null,
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: done || active ? AppColors.primary : Colors.transparent,
                    border: Border.all(color: borderColor),
                  ),
                  child: Icon(
                    done
                        ? CupertinoIcons.check_mark_circled_solid
                        : active
                            ? CupertinoIcons.pencil
                            : CupertinoIcons.circle,
                    color: done || active ? const Color(0xFF00363F) : AppColors.muted,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          color: active ? AppColors.primary : AppColors.text,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: const TextStyle(color: AppColors.muted, height: 1.15),
                      ),
                    ],
                  ),
                ),
                const Text('How-to', style: TextStyle(color: AppColors.primary)),
              ],
            ),
            if (active) ...[
              const SizedBox(height: 18),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.26),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ...instructions.asMap().entries.map(
                          (entry) => InstructionRow(index: entry.key + 1, text: entry.value),
                        ),
                    Text(tip, style: const TextStyle(color: AppColors.gold)),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class BuildCompleteScreen extends StatelessWidget {
  const BuildCompleteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenFrame(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const AppLogo(size: 74),
              const SizedBox(height: 24),
              const Text(
                'Your Setup is Ready',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 10),
              const Text(
                'You completed the guided setup. Your iPhone style is ready to use.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.muted, height: 1.4),
              ),
              const SizedBox(height: 28),
              PhoneMockup(design: appController.currentDesign, size: PhoneSize.large),
              const SizedBox(height: 28),
              Row(
                children: [
                  Expanded(
                    child: SecondaryButton(
                      label: 'Restart',
                      icon: CupertinoIcons.refresh,
                      onPressed: appController.resetBuildMode,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: PrimaryButton(
                      label: 'Done',
                      icon: CupertinoIcons.check_mark,
                      onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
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
}
