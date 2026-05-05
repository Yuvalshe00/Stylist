import 'package:flutter/material.dart';

import 'design_style.dart';
import 'mock_data.dart';
import 'models.dart';

abstract class AiDesignService {
  Future<GeneratedSetup> generateDesigns({
    required String prompt,
    required DesignStyle style,
  });
}

class MockAiDesignService implements AiDesignService {
  const MockAiDesignService();

  @override
  Future<GeneratedSetup> generateDesigns({
    required String prompt,
    required DesignStyle style,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 850));
    final seed = sampleDesigns.firstWhere(
      (design) => design.style == style,
      orElse: () => sampleDesigns.first,
    );

    return GeneratedSetup(
      prompt: prompt,
      candidates: [
        seed,
        DesignModel(
          id: 'mock-${style.name}-signal',
          title: '${style.label} Signal',
          style: style,
          accent: seed.accent,
          iconSet: '${style.label} Glass',
          widgets: const ['Clock', 'Weather', 'Focus'],
          description: prompt.trim().isEmpty
              ? 'A polished ${style.label.toLowerCase()} setup tuned for daily use.'
              : 'Generated around "$prompt".',
        ),
        DesignModel(
          id: 'mock-${style.name}-studio',
          title: '${style.label} Studio',
          style: style,
          accent: Color.lerp(seed.accent, const Color(0xFFEC4899), 0.35)!,
          iconSet: '${style.label} Studio',
          widgets: const ['Music', 'Calendar', 'Battery'],
          description:
              'A stronger widget hierarchy with softer icons and more breathing room.',
        ),
        DesignModel(
          id: 'mock-${style.name}-focus',
          title: '${style.label} Focus',
          style: style,
          accent: Color.lerp(seed.accent, const Color(0xFF22D3EE), 0.35)!,
          iconSet: '${style.label} Focus',
          widgets: const ['Tasks', 'Notes', 'Reminders'],
          description:
              'A cleaner layout for fewer distractions and faster app access.',
        ),
      ],
    );
  }
}
