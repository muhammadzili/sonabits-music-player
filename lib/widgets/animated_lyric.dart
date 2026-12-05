import 'package:flutter/material.dart';

import '../providers/settings_provider.dart';

int lyricsAnimationDurationMs(LyricsAnimation animation) => switch (animation) {
      LyricsAnimation.none => 1,
      LyricsAnimation.fade => 320,
      LyricsAnimation.slide => 380,
      LyricsAnimation.scale => 420,
      LyricsAnimation.typewriter => 900,
    };

/// Baris lirik dengan animasi entrance yang bisa dipilih dari Pengaturan.
/// Style teks (font, ukuran, warna) disediakan lewat [AnimatedDefaultTextStyle]
/// di parent, jadi widget ini tidak menetapkan style sendiri.
class AnimatedLyric extends StatefulWidget {
  const AnimatedLyric({
    super.key,
    required this.text,
    required this.isActive,
    required this.animation,
    required this.textAlign,
  });

  final String text;
  final bool isActive;
  final LyricsAnimation animation;
  final TextAlign textAlign;

  @override
  State<AnimatedLyric> createState() => _AnimatedLyricState();
}

class _AnimatedLyricState extends State<AnimatedLyric>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: lyricsAnimationDurationMs(widget.animation)),
    value: widget.isActive ? 1.0 : 0.0,
  );

  @override
  void didUpdateWidget(covariant AnimatedLyric old) {
    super.didUpdateWidget(old);
    if (widget.animation != old.animation) {
      _controller.duration =
          Duration(milliseconds: lyricsAnimationDurationMs(widget.animation));
    }
    if (widget.isActive && !old.isActive) {
      _controller.forward(from: 0);
    } else if (!widget.isActive && old.isActive) {
      _controller.value = 0.0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _text(String value) => Text(
        value,
        textAlign: widget.textAlign,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      );

  @override
  Widget build(BuildContext context) {
    if (!widget.isActive || widget.animation == LyricsAnimation.none) {
      return _text(widget.text);
    }

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final t = Curves.easeOutCubic.transform(_controller.value);
        switch (widget.animation) {
          case LyricsAnimation.typewriter:
            final chars =
                (widget.text.length * t).round().clamp(0, widget.text.length);
            return _text(widget.text.substring(0, chars));
          case LyricsAnimation.slide:
            return Opacity(
              opacity: t,
              child: Transform.translate(
                offset: Offset(0, 14 * (1 - t)),
                child: _text(widget.text),
              ),
            );
          case LyricsAnimation.scale:
            return Opacity(
              opacity: t,
              child: Transform.scale(
                scale: 0.86 + 0.14 * t,
                child: _text(widget.text),
              ),
            );
          case LyricsAnimation.fade:
          case LyricsAnimation.none:
            return Opacity(opacity: t, child: _text(widget.text));
        }
      },
    );
  }
}
