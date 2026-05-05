import 'package:flutter/material.dart';

import 'design_style.dart';
import 'models.dart';

const sampleDesigns = [
  DesignModel(
    id: 'midnight-pulse',
    title: 'Cyber-Luxe Alpha',
    style: DesignStyle.dark,
    accent: Color(0xFF7C3AED),
    iconSet: 'Neon Grid',
    widgets: ['Clock', 'Weather', 'Music'],
    description: 'Vibrant neon accents on a deep void background. Optimized for OLED.',
    likes: 2341,
    downloads: 891,
  ),
  DesignModel(
    id: 'sakura-dream',
    title: 'Ether Dusk',
    style: DesignStyle.anime,
    accent: Color(0xFFEC4899),
    iconSet: 'Soft Sakura',
    widgets: ['Photos', 'Calendar', 'Notes'],
    description: 'Iridescent pastel glow with glass widgets and soft spacing.',
    likes: 1892,
    downloads: 654,
  ),
  DesignModel(
    id: 'pure-slate',
    title: 'Onyx Core',
    style: DesignStyle.minimal,
    accent: Color(0xFF94A3B8),
    iconSet: 'Monochrome',
    widgets: ['Clock', 'Battery', 'Tasks'],
    description: 'Minimal slate typography with one sharp cyan accent line.',
    likes: 3102,
    downloads: 1204,
  ),
  DesignModel(
    id: 'gold-crown',
    title: 'Linear Luxury',
    style: DesignStyle.luxury,
    accent: Color(0xFFF59E0B),
    iconSet: 'Gold Luxe',
    widgets: ['Stocks', 'Clock', 'Weather'],
    description: 'Obsidian geometry, subtle metallic highlights, and calm widgets.',
    likes: 987,
    downloads: 312,
  ),
  DesignModel(
    id: 'aurora-flow',
    title: 'Ethereal Flow',
    style: DesignStyle.colorful,
    accent: Color(0xFF22D3EE),
    iconSet: 'Aurora Glass',
    widgets: ['Music', 'Fitness', 'Reminders'],
    description: 'Soft teal and silver motion with a weightless luxury finish.',
    likes: 1567,
    downloads: 723,
  ),
  DesignModel(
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

const buildSteps = [
  BuildStepModel(
    id: 'download-assets',
    title: 'Download Assets',
    subtitle: 'Get your wallpaper and icon direction',
    instructions: [
      'Save the generated wallpaper to Photos.',
      'Create one album for this setup.',
      'Keep all assets visible before opening Shortcuts.',
    ],
    tip: 'Complete this on your iPhone, then come back here.',
  ),
  BuildStepModel(
    id: 'create-icons',
    title: 'Create App Icons',
    subtitle: 'Use Shortcuts to customize icons',
    instructions: [
      'Open Shortcuts and create a new shortcut.',
      'Choose Open App and select the target app.',
      'Use Add to Home Screen and pick the custom icon.',
    ],
    tip: 'Focus on the 8-12 apps you use most.',
  ),
  BuildStepModel(
    id: 'add-widgets',
    title: 'Add Widgets',
    subtitle: 'Place widgets on your home screen',
    instructions: [
      'Long press the home screen and tap Add.',
      'Pick your widget app and select the right size.',
      'Match the widget color to the generated setup.',
    ],
    tip: 'One strong widget is usually better than three weak ones.',
  ),
  BuildStepModel(
    id: 'arrange-layout',
    title: 'Arrange Layout',
    subtitle: 'Perfect the final screen',
    instructions: [
      'Move core apps into the dock.',
      'Place widgets before decorative icons.',
      'Apply the wallpaper and check contrast.',
    ],
    tip: 'Keep the first screen clean enough to scan in one second.',
  ),
];
