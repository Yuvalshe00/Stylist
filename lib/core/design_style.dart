import 'package:flutter/material.dart';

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

  Color get accent {
    switch (this) {
      case DesignStyle.minimal:
        return const Color(0xFF94A3B8);
      case DesignStyle.dark:
        return const Color(0xFF7C3AED);
      case DesignStyle.anime:
        return const Color(0xFFEC4899);
      case DesignStyle.luxury:
        return const Color(0xFFF59E0B);
      case DesignStyle.aesthetic:
        return const Color(0xFFF472B6);
      case DesignStyle.colorful:
        return const Color(0xFF22D3EE);
    }
  }
}
