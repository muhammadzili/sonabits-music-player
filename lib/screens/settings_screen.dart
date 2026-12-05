import 'package:audio_service/audio_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/app_config.dart';
import '../core/update_service.dart';
import '../providers/download_provider.dart';
import '../providers/settings_provider.dart';
import '../providers/song_provider.dart';
import '../services/audio_handler.dart';
import '../widgets/sonabits_logo.dart';
import '../widgets/update_dialog.dart';
import 'about_screen.dart';
import 'lyrics_style_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _shuffle = false;
  AudioServiceRepeatMode _repeatMode = AudioServiceRepeatMode.none;

  late MyAudioHandler _audioHandler;

  @override
  void initState() {
    super.initState();
    _audioHandler = context.read<MyAudioHandler>();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _shuffle = prefs.getBool('shuffleMode') ?? false;
      _repeatMode = switch (prefs.getString('repeatMode') ?? 'none') {
        'one' => AudioServiceRepeatMode.one,
        'all' => AudioServiceRepeatMode.all,
        _ => AudioServiceRepeatMode.none,
      };
    });
  }

  String get _repeatText => switch (_repeatMode) {
        AudioServiceRepeatMode.one => 'Ulangi Satu Lagu',
        AudioServiceRepeatMode.all => 'Ulangi Semua',
        _ => 'Tidak Diulang',
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final settings = context.watch<SettingsProvider>();
    final downloads = context.watch<DownloadProvider>().downloadedSongs;

    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
        children: [
          _header(theme, settings),
          const SizedBox(height: 20),

          _section(theme, 'Tampilan'),
          _card(theme, [
            _tile(
              theme: theme,
              icon: Icons.brightness_6_rounded,
              title: 'Tema aplikasi',
              subtitle: 'Saat ini: ${settings.themeLabel}',
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: _showThemeDialog,
            ),
            _tile(
              theme: theme,
              icon: Icons.auto_awesome_rounded,
              title: 'Buka lirik otomatis',
              subtitle: 'Langsung tampilkan lirik saat pemutar dibuka',
              trailing: Switch(
                value: settings.autoLyrics,
                onChanged: settings.setAutoLyrics,
              ),
              onTap: () => settings.setAutoLyrics(!settings.autoLyrics),
            ),
          ]),
          const SizedBox(height: 18),

          _section(theme, 'Lirik'),
          _card(theme, [
            _tile(
              theme: theme,
              icon: Icons.format_size_rounded,
              title: 'Gaya lirik',
              subtitle: '${settings.lyricsFontLabel} · '
                  '${(settings.lyricsFontScale * 100).round()}% · '
                  '${settings.lyricsAnimationLabel}',
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const LyricsStyleScreen()),
              ),
            ),
          ]),
          const SizedBox(height: 18),

          _section(theme, 'Playback'),
          _card(theme, [
            _tile(
              theme: theme,
              icon: Icons.shuffle_rounded,
              title: 'Mode Acak (Shuffle)',
              subtitle: 'Putar lagu dalam urutan acak',
              trailing: Switch(
                value: _shuffle,
                onChanged: (value) async {
                  setState(() => _shuffle = value);
                  await _audioHandler.setShuffleMode(
                    value
                        ? AudioServiceShuffleMode.all
                        : AudioServiceShuffleMode.none,
                  );
                },
              ),
              onTap: () async {
                final value = !_shuffle;
                setState(() => _shuffle = value);
                await _audioHandler.setShuffleMode(
                  value
                      ? AudioServiceShuffleMode.all
                      : AudioServiceShuffleMode.none,
                );
              },
            ),
            _tile(
              theme: theme,
              icon: Icons.repeat_rounded,
              title: 'Mode Ulang (Repeat)',
              subtitle: 'Saat ini: $_repeatText',
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: _showRepeatModeDialog,
            ),
            _tile(
              theme: theme,
              icon: Icons.vibration_rounded,
              title: 'Getaran tombol',
              subtitle: 'Umpan balik getar saat menekan kontrol pemutar',
              trailing: Switch(
                value: settings.haptics,
                onChanged: settings.setHaptics,
              ),
              onTap: () => settings.setHaptics(!settings.haptics),
            ),
          ]),
          const SizedBox(height: 18),

          _section(theme, 'Kualitas Audio'),
          _card(theme, [
            _tile(
              theme: theme,
              icon: Icons.high_quality_rounded,
              title: 'Kualitas streaming',
              subtitle:
                  '${settings.audioQualityLabel} · ${settings.audioQualityDetail}',
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: _showQualityDialog,
            ),
          ]),
          const SizedBox(height: 18),

          _section(theme, 'Penyimpanan'),
          _card(theme, [
            _tile(
              theme: theme,
              icon: Icons.download_done_rounded,
              title: 'Lagu terunduh',
              subtitle: downloads.isEmpty
                  ? 'Belum ada lagu offline'
                  : '${downloads.length} lagu tersimpan di perangkat',
              trailing: downloads.isEmpty
                  ? null
                  : TextButton(
                      onPressed: _confirmClearDownloads,
                      child: const Text('Hapus'),
                    ),
            ),
            _tile(
              theme: theme,
              icon: Icons.cleaning_services_rounded,
              title: 'Bersihkan cache gambar',
              subtitle: 'Buang sampul yang tersimpan sementara',
              onTap: _clearImageCache,
            ),
          ]),
          const SizedBox(height: 18),

          _section(theme, 'Aplikasi'),
          _card(theme, [
            _tile(
              theme: theme,
              icon: Icons.system_update_rounded,
              title: 'Cek pembaruan',
              subtitle: 'Versi terpasang ${AppConfig.versionName} '
                  '(${AppConfig.versionCode})',
              onTap: _checkUpdate,
            ),
            _tile(
              theme: theme,
              icon: Icons.info_outline_rounded,
              title: 'Tentang Sonabits',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AboutScreen()),
              ),
            ),
          ]),
          const SizedBox(height: 18),

          _section(theme, 'Lainnya'),
          _card(theme, [
            _tile(
              theme: theme,
              icon: Icons.restart_alt_rounded,
              iconColor: theme.colorScheme.error,
              title: 'Reset pengaturan',
              titleColor: theme.colorScheme.error,
              subtitle: 'Balikin tampilan & playback ke default',
              onTap: _confirmReset,
            ),
          ]),
          const SizedBox(height: 20),
          Center(
            child: Text(
              'Sonabits ${AppConfig.versionName} · dibuat oleh Muhammad Zili',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _header(ThemeData theme, SettingsProvider settings) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            theme.colorScheme.primary.withValues(alpha: 0.18),
            theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
          ],
        ),
      ),
      child: Row(
        children: [
          const SonabitsLogo(size: 44, inContainer: true),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sonabits',
                  style: theme.textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 2),
                Text(
                  'Versi ${AppConfig.versionName} · '
                  '${settings.audioQualityLabel} audio',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _section(ThemeData theme, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(6, 4, 6, 8),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 11,
          letterSpacing: 1.2,
          fontWeight: FontWeight.w700,
          color: theme.colorScheme.primary,
        ),
      ),
    );
  }

  Widget _card(ThemeData theme, List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(20),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(children: children),
    );
  }

  Widget _tile({
    required ThemeData theme,
    required IconData icon,
    required String title,
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap,
    Color? iconColor,
    Color? titleColor,
  }) {
    final tint = iconColor ?? theme.colorScheme.primary;
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: tint.withValues(alpha: 0.13),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, size: 20, color: tint),
      ),
      title: Text(
        title,
        style: theme.textTheme.bodyLarge?.copyWith(
          fontWeight: FontWeight.w600,
          color: titleColor,
        ),
      ),
      subtitle: subtitle == null
          ? null
          : Text(
              subtitle,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
      trailing: trailing,
    );
  }

  Future<void> _showThemeDialog() async {
    final settings = context.read<SettingsProvider>();
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Tema aplikasi'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<ThemeMode>(
              title: const Text('Gelap'),
              value: ThemeMode.dark,
              groupValue: settings.themeMode,
              onChanged: (v) {
                settings.setThemeMode(ThemeMode.dark);
                Navigator.pop(ctx);
              },
            ),
            RadioListTile<ThemeMode>(
              title: const Text('Terang'),
              value: ThemeMode.light,
              groupValue: settings.themeMode,
              onChanged: (v) {
                settings.setThemeMode(ThemeMode.light);
                Navigator.pop(ctx);
              },
            ),
            RadioListTile<ThemeMode>(
              title: const Text('Ikut Sistem'),
              value: ThemeMode.system,
              groupValue: settings.themeMode,
              onChanged: (v) {
                settings.setThemeMode(ThemeMode.system);
                Navigator.pop(ctx);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showQualityDialog() async {
    final settings = context.read<SettingsProvider>();
    final songProvider = context.read<SongProvider>();
    final messenger = ScaffoldMessenger.of(context);

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Kualitas streaming'),
        contentPadding: const EdgeInsets.only(top: 12, bottom: 8),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: AudioQuality.values.map((quality) {
            return RadioListTile<AudioQuality>(
              value: quality,
              groupValue: settings.audioQuality,
              title: Text(_qualityLabel(quality)),
              subtitle: Text(_qualityDetail(quality)),
              onChanged: (value) async {
                Navigator.pop(ctx);
                if (value == null) return;
                await settings.setAudioQuality(value);
                await songProvider.setDataSaver(
                  value == AudioQuality.dataSaver,
                );
                messenger.showSnackBar(
                  SnackBar(
                    content: Text(
                      'Kualitas: ${_qualityLabel(value)} · '
                      '${_qualityDetail(value)}',
                    ),
                  ),
                );
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  String _qualityLabel(AudioQuality quality) => switch (quality) {
        AudioQuality.dataSaver => 'Hemat data',
        AudioQuality.high => 'Tinggi',
        AudioQuality.lossless => 'Lossless / Hi-Res',
      };

  String _qualityDetail(AudioQuality quality) => switch (quality) {
        AudioQuality.dataSaver => '96 kbps · paling hemat kuota',
        AudioQuality.high => '192 kbps · direkomendasikan',
        AudioQuality.lossless =>
          'Bitrate maksimum yang tersedia di server (192 kbps)',
      };

  void _showRepeatModeDialog() {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Pilih Mode Ulang'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<AudioServiceRepeatMode>(
              title: const Text('Tidak Diulang'),
              value: AudioServiceRepeatMode.none,
              groupValue: _repeatMode,
              onChanged: _selectRepeatMode,
            ),
            RadioListTile<AudioServiceRepeatMode>(
              title: const Text('Ulangi Semua'),
              value: AudioServiceRepeatMode.all,
              groupValue: _repeatMode,
              onChanged: _selectRepeatMode,
            ),
            RadioListTile<AudioServiceRepeatMode>(
              title: const Text('Ulangi Satu Lagu'),
              value: AudioServiceRepeatMode.one,
              groupValue: _repeatMode,
              onChanged: _selectRepeatMode,
            ),
          ],
        ),
      ),
    );
  }

  void _selectRepeatMode(AudioServiceRepeatMode? value) {
    if (value == null) return;
    setState(() => _repeatMode = value);
    _audioHandler.setRepeatMode(value);
    Navigator.of(context).pop();
  }

  Future<void> _confirmClearDownloads() async {
    final provider = context.read<DownloadProvider>();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus semua unduhan?'),
        content: const Text(
          'Semua lagu offline akan dihapus dari perangkat. Lagu tetap bisa '
          'diputar lagi lewat streaming.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    for (final song in provider.downloadedSongs) {
      await provider.deleteSong(song.id);
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Semua unduhan sudah dihapus.')),
    );
  }

  void _clearImageCache() {
    PaintingBinding.instance.imageCache.clear();
    PaintingBinding.instance.imageCache.clearLiveImages();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Cache gambar dibersihkan.')),
    );
  }

  Future<void> _checkUpdate() async {
    final messenger = ScaffoldMessenger.of(context);
    messenger.showSnackBar(
      const SnackBar(content: Text('Memeriksa pembaruan…')),
    );
    final info = await UpdateService.check();
    if (!mounted) return;
    if (info == null) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Gagal memeriksa. Cek koneksi internet.')),
      );
      return;
    }
    if (!info.updateAvailable) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            'Sonabits sudah versi terbaru (${AppConfig.versionName}).',
          ),
        ),
      );
      return;
    }
    await showUpdateSheet(context, info);
  }

  Future<void> _confirmReset() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reset pengaturan?'),
        content: const Text(
          'Tema, lirik otomatis, gaya lirik, kualitas audio, dan getaran '
          'balik ke default. Unduhan dan playlist tidak terhapus.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    await context.read<SettingsProvider>().reset();
    await context.read<SongProvider>().setDataSaver(false);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Pengaturan dibalikin ke default.')),
    );
  }
}
