import 'package:flutter_test/flutter_test.dart';

import 'package:ai_phone_stylist/core/ai_design_service.dart';
import 'package:ai_phone_stylist/core/app_controller.dart';
import 'package:ai_phone_stylist/core/design_style.dart';
import 'package:ai_phone_stylist/core/mock_data.dart';

void main() {
  test('mock AI service returns production-shaped generated designs', () async {
    const service = MockAiDesignService();

    final setup = await service.generateDesigns(
      prompt: 'dark clean setup',
      style: DesignStyle.dark,
    );

    expect(setup.candidates.length, greaterThanOrEqualTo(3));
    expect(setup.candidates.first.style, DesignStyle.dark);
    expect(setup.candidates.every((design) => design.widgets.isNotEmpty), isTrue);
  });

  test('controller generates, swipes, selects, and progresses build mode', () async {
    final controller = AppController(aiDesignService: const MockAiDesignService());

    controller.setSelectedStyle(DesignStyle.anime);
    controller.setPrompt('soft pink widgets');
    await controller.generateDesigns();

    expect(controller.generationPhase, GenerationPhase.swipe);
    expect(controller.generatedDesigns.length, greaterThanOrEqualTo(3));

    controller.swipeCurrent(liked: true);
    expect(controller.likedDesigns.length, 1);

    while (controller.generationPhase == GenerationPhase.swipe) {
      controller.swipeCurrent(liked: false);
    }
    expect(controller.generationPhase, GenerationPhase.results);
    expect(controller.resultDesigns, isNotEmpty);

    controller.selectDesignForBuild(controller.resultDesigns.first);
    expect(controller.completedBuildStepIds, isEmpty);

    for (var i = 0; i < buildSteps.length; i++) {
      controller.completeCurrentBuildStep();
    }
    expect(controller.buildComplete, isTrue);
  });
}
