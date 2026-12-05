import 'package:flutter/material.dart';

/// Animasi masuk berurutan: fade + geser naik, pakai kurva halus.
class FadeSlideIn extends StatelessWidget {
  final Widget child;
  final int index;
  final Duration baseDuration;

  const FadeSlideIn({
    super.key,
    required this.child,
    this.index = 0,
    this.baseDuration = const Duration(milliseconds: 260),
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: baseDuration + Duration(milliseconds: index.clamp(0, 10) * 45),
      curve: Curves.easeOutCubic,
      builder: (context, value, inner) => Opacity(
        opacity: value,
        child: Transform.translate(
          offset: Offset(0, (1 - value) * 16),
          child: inner,
        ),
      ),
      child: child,
    );
  }
}
