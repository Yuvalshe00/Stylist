import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../core/models.dart';

enum PhoneSize { small, medium, large, xlarge }

class PhoneMockup extends StatelessWidget {
  const PhoneMockup({
    super.key,
    required this.design,
    this.size = PhoneSize.medium,
  });

  final DesignModel design;
  final PhoneSize size;

  @override
  Widget build(BuildContext context) {
    final dimensions = switch (size) {
      PhoneSize.small => const Size(86, 148),
      PhoneSize.medium => const Size(134, 232),
      PhoneSize.large => const Size(178, 310),
      PhoneSize.xlarge => const Size(218, 378),
    };

    return SizedBox(
      width: dimensions.width,
      height: dimensions.height,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF050505),
          borderRadius: BorderRadius.circular(dimensions.width * 0.18),
          border: Border.all(color: Colors.white.withValues(alpha: 0.16), width: 2),
          boxShadow: [
            BoxShadow(
              color: design.accent.withValues(alpha: 0.22),
              blurRadius: 28,
              offset: const Offset(0, 10),
            ),
            const BoxShadow(
              color: Colors.black87,
              blurRadius: 26,
              offset: Offset(0, 16),
            ),
          ],
        ),
        padding: const EdgeInsets.all(5),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(dimensions.width * 0.15),
          child: Container(
            decoration: BoxDecoration(gradient: phoneGradient(design.accent)),
            child: Stack(
              children: [
                Positioned(
                  top: -dimensions.height * 0.08,
                  right: -dimensions.width * 0.4,
                  child: Container(
                    width: dimensions.width,
                    height: dimensions.width,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: design.accent.withValues(alpha: 0.28),
                    ),
                  ),
                ),
                Positioned(
                  bottom: dimensions.height * 0.2,
                  left: -dimensions.width * 0.45,
                  child: Transform.rotate(
                    angle: -0.55,
                    child: Container(
                      width: dimensions.width * 1.7,
                      height: dimensions.height * 0.12,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(99),
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            design.accent.withValues(alpha: 0.76),
                            const Color(0xFFFF4081).withValues(alpha: 0.42),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 0,
                  left: dimensions.width * 0.31,
                  right: dimensions.width * 0.31,
                  child: Container(
                    height: 20,
                    decoration: const BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(14),
                        bottomRight: Radius.circular(14),
                      ),
                    ),
                  ),
                ),
                _StatusBar(width: dimensions.width),
                Positioned(
                  top: dimensions.height * 0.17,
                  left: 14,
                  right: 14,
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 12,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                    ),
                    itemBuilder: (context, index) => Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.26),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: design.accent.withValues(alpha: 0.28)),
                        boxShadow: [
                          BoxShadow(
                            color: design.accent.withValues(alpha: 0.08),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Icon(
                          _iconFor(index),
                          color: design.accent.withValues(alpha: 0.86),
                          size: dimensions.width * 0.08,
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 12,
                  right: 12,
                  bottom: 12,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.32),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: List.generate(
                        4,
                        (index) => Container(
                          width: 22,
                          height: 22,
                          decoration: BoxDecoration(
                            color: design.accent.withValues(alpha: 0.24),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: design.accent.withValues(alpha: 0.24)),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  IconData _iconFor(int index) {
    const icons = [
      CupertinoIcons.sparkles,
      CupertinoIcons.camera,
      CupertinoIcons.chat_bubble_2,
      CupertinoIcons.calendar,
      CupertinoIcons.music_note_2,
      CupertinoIcons.cloud,
      CupertinoIcons.bolt,
      CupertinoIcons.settings,
      CupertinoIcons.heart,
      CupertinoIcons.map,
      CupertinoIcons.bag,
      CupertinoIcons.person,
    ];
    return icons[index % icons.length];
  }
}

class _StatusBar extends StatelessWidget {
  const _StatusBar({required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 10,
      left: 14,
      right: 14,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            '9:41',
            style: TextStyle(fontSize: 8, fontWeight: FontWeight.w800),
          ),
          SizedBox(width: width * 0.22),
          const Icon(CupertinoIcons.battery_100, size: 11),
        ],
      ),
    );
  }
}

LinearGradient phoneGradient(Color accent) {
  final dark = Color.lerp(Colors.black, accent, 0.16)!;
  final mid = Color.lerp(const Color(0xFF0E1719), accent, 0.30)!;
  return LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [dark, mid, const Color(0xFF020303)],
  );
}
