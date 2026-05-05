import 'package:flutter/material.dart';

import 'design_style.dart';

class DesignModel {
  const DesignModel({
    required this.id,
    required this.title,
    required this.style,
    required this.accent,
    required this.iconSet,
    required this.widgets,
    required this.description,
    this.likes = 0,
    this.downloads = 0,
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
}

class GeneratedSetup {
  const GeneratedSetup({
    required this.prompt,
    required this.candidates,
  });

  final String prompt;
  final List<DesignModel> candidates;
}

class BuildStepModel {
  const BuildStepModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.instructions,
    required this.tip,
  });

  final String id;
  final String title;
  final String subtitle;
  final List<String> instructions;
  final String tip;
}

class UserPreferenceModel {
  const UserPreferenceModel({
    required this.theme,
    required this.styles,
    required this.usage,
  });

  final String theme;
  final List<DesignStyle> styles;
  final List<String> usage;
}
