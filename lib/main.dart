import 'package:flutter/material.dart';

import 'features/onboarding_screen.dart';
import 'ui/app_theme.dart';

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
      theme: buildAppTheme(),
      home: const OnboardingScreen(),
    );
  }
}
