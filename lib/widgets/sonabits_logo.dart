import 'package:flutter/material.dart';

/// Logo Sonabits (aset `assets/icon/sona.png`, monokrom → di-tint).
class SonabitsLogo extends StatelessWidget {
  final double size;
  final Color? color;
  final bool inContainer;

  const SonabitsLogo({
    super.key,
    this.size = 40,
    this.color,
    this.inContainer = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tint = color ?? theme.colorScheme.primary;
    final logo = Image.asset(
      'assets/icon/sona.png',
      width: size,
      height: size,
      color: tint,
      filterQuality: FilterQuality.high,
    );
    if (!inContainer) return logo;
    return Container(
      padding: EdgeInsets.all(size * 0.24),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(size * 0.36),
      ),
      child: Image.asset(
        'assets/icon/sona.png',
        width: size * 0.6,
        height: size * 0.6,
        color: tint,
        filterQuality: FilterQuality.high,
      ),
    );
  }
}
