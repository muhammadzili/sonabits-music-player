import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/settings_provider.dart';
import '../widgets/animated_lyric.dart';

/// Pengaturan gaya lirik dengan pratinjau langsung.
class LyricsStyleScreen extends StatefulWidget {
  const LyricsStyleScreen({super.key});

  @override
  State<LyricsStyleScreen> createState() => _LyricsStyleScreenState();
}

class _LyricsStyleScreenState extends State<LyricsStyleScreen> {
  static const _previewLines = [
    'Malam ini bintang bicara',
    'Tentang kita yang tak sempat kembali',
    'Dan aku masih di sini menunggumu',
  ];
  static const _activeIndex = 1;

  bool _previewActive = true;

  Future<void> _replay() async {
    setState(() => _previewActive = false);
    await Future<void>.delayed(const Duration(milliseconds: 70));
    if (mounted) setState(() => _previewActive = true);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final settings = context.watch<SettingsProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Gaya Lirik')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
        children: [
          _preview(theme, settings),
          const SizedBox(height: 8),
          Center(
            child: TextButton.icon(
              onPressed: _replay,
              icon: const Icon(Icons.replay_rounded, size: 18),
              label: const Text('Putar ulang animasi'),
            ),
          ),
          const Divider(height: 24),

          _label(theme, 'Ukuran huruf'),
          _card(
            theme,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: Row(
                  children: [
                    const Icon(Icons.text_fields_rounded, size: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Slider(
                        value: settings.lyricsFontScale,
                        min: 0.8,
                        max: 1.6,
                        divisions: 16,
                        label:
                            '${(settings.lyricsFontScale * 100).round()}%',
                        onChanged: (v) => settings.setLyricsFontScale(v),
                      ),
                    ),
                    SizedBox(
                      width: 44,
                      child: Text(
                        '${(settings.lyricsFontScale * 100).round()}%',
                        textAlign: TextAlign.right,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          _label(theme, 'Animasi baris aktif'),
          _card(
            theme,
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: LyricsAnimation.values.map((animation) {
                    final selected = settings.lyricsAnimation == animation;
                    return ChoiceChip(
                      label: Text(_animationLabel(animation)),
                      selected: selected,
                      onSelected: (_) {
                        settings.setLyricsAnimation(animation);
                        _replay();
                      },
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          _label(theme, 'Jenis huruf'),
          _card(
            theme,
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: LyricsFont.values.map((font) {
                    final selected = settings.lyricsFont == font;
                    return ChoiceChip(
                      label: Text(_fontLabel(font)),
                      selected: selected,
                      onSelected: (_) => settings.setLyricsFont(font),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          _label(theme, 'Tata letak'),
          _card(
            theme,
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: SegmentedButton<LyricsAlign>(
                  segments: const [
                    ButtonSegment(
                      value: LyricsAlign.left,
                      label: Text('Kiri'),
                      icon: Icon(Icons.format_align_left_rounded),
                    ),
                    ButtonSegment(
                      value: LyricsAlign.center,
                      label: Text('Tengah'),
                      icon: Icon(Icons.format_align_center_rounded),
                    ),
                    ButtonSegment(
                      value: LyricsAlign.right,
                      label: Text('Kanan'),
                      icon: Icon(Icons.format_align_right_rounded),
                    ),
                  ],
                  selected: {settings.lyricsAlign},
                  showSelectedIcon: false,
                  onSelectionChanged: (selection) =>
                      settings.setLyricsAlign(selection.first),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Center(
            child: Text(
              'Perubahan langsung tersimpan & terpakai di pemutar.',
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
          ),
        ],
      ),
    );
  }

  Widget _preview(ThemeData theme, SettingsProvider settings) {
    return Container(
      key: ValueKey('preview_${settings.lyricsFontScale}'),
      height: 250,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1B1B1D), Color(0xFF0E0E0F)],
        ),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          // Glow aksen halus supaya mirip pemutar sebenarnya.
          Positioned(
            top: -40,
            right: -40,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: theme.colorScheme.primary.withValues(alpha: 0.18),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_previewLines.length, (index) {
                final isActive = index == _activeIndex;
                final alignment = switch (settings.lyricsAlign) {
                  LyricsAlign.left => Alignment.centerLeft,
                  LyricsAlign.right => Alignment.centerRight,
                  LyricsAlign.center => Alignment.center,
                };
                return SizedBox(
                  width: double.infinity,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Align(
                      alignment: alignment,
                      child: AnimatedDefaultTextStyle(
                        duration: const Duration(milliseconds: 220),
                        textAlign: settings.lyricsTextAlign,
                        style: TextStyle(
                          fontSize: isActive
                              ? settings.lyricsActiveFontSize
                              : settings.lyricsInactiveFontSize,
                          height: 1.25,
                          fontFamily: settings.lyricsFontFamily,
                          fontWeight:
                              isActive ? FontWeight.w700 : FontWeight.w400,
                          color: isActive
                              ? Colors.white
                              : Colors.white.withValues(alpha: 0.35),
                        ),
                        child: AnimatedLyric(
                          text: _previewLines[index],
                          isActive: isActive && _previewActive,
                          animation: settings.lyricsAnimation,
                          textAlign: settings.lyricsTextAlign,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _label(ThemeData theme, String text) => Padding(
        padding: const EdgeInsets.fromLTRB(4, 4, 4, 8),
        child: Text(
          text.toUpperCase(),
          style: TextStyle(
            fontSize: 11,
            letterSpacing: 1.2,
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.primary,
          ),
        ),
      );

  Widget _card(ThemeData theme, {required List<Widget> children}) => Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(children: children),
      );

  String _animationLabel(LyricsAnimation animation) => switch (animation) {
        LyricsAnimation.none => 'Tanpa animasi',
        LyricsAnimation.fade => 'Fade',
        LyricsAnimation.slide => 'Naik dari bawah',
        LyricsAnimation.scale => 'Membesar',
        LyricsAnimation.typewriter => 'Typewriter',
      };

  String _fontLabel(LyricsFont font) => switch (font) {
        LyricsFont.sans => 'Default',
        LyricsFont.serif => 'Serif',
        LyricsFont.mono => 'Monospace',
        LyricsFont.condensed => 'Condensed',
      };
}
