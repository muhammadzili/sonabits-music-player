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
import '../widgets/update_dialog.dart';
import 'about_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _dataSaver = false;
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
      _dataSaver = prefs.getBool('dataSaver') ?? false;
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
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          _section(theme, 'Tampilan'),
          ListTile(
            leading: const Icon(Icons.brightness_6_rounded),
            title: const Text('Tema aplikasi'),
            subtitle: Text('Saat ini: ${settings.themeLabel}'),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: _showThemeDialog,
          ),
          ListTile(
            leading: const Icon(Icons.auto_awesome_rounded),
            title: const Text('Buka lirik otomatis'),
            subtitle: const Text('Langsung tampilkan lirik saat pemutar dibuka'),
            trailing: Switch(
              value: settings.autoLyrics,
              onChanged: settings.setAutoLyrics,
            ),
            onTap: () => settings.setAutoLyrics(!settings.autoLyrics),
          ),
          const Divider(height: 24),

          _section(theme, 'Playback'),
          SwitchListTile(
            title: const Text('Mode Acak (Shuffle)'),
            subtitle: const Text('Putar lagu dalam urutan acak'),
            value: _shuffle,
            onChanged: (value) async {
              setState(() => _shuffle = value);
              await _audioHandler.setShuffleMode(
                value
                    ? AudioServiceShuffleMode.all
                    : AudioServiceShuffleMode.none,
              );
            },
            secondary: const Icon(Icons.shuffle_rounded),
          ),
          ListTile(
            leading: const Icon(Icons.repeat_rounded),
            title: const Text('Mode Ulang (Repeat)'),
            subtitle: Text('Saat ini: $_repeatText'),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: _showRepeatModeDialog,
          ),
          SwitchListTile(
            title: const Text('Getaran tombol'),
            subtitle: const Text('Umpan balik getar saat menekan kontrol pemutar'),
            value: settings.haptics,
            onChanged: settings.setHaptics,
            secondary: const Icon(Icons.vibration_rounded),
          ),
          const Divider(height: 24),

          _section(theme, 'Kualitas Audio'),
          SwitchListTile(
            title: const Text('Data Saver'),
            subtitle: const Text('Streaming 96 kbps, lebih hemat kuota'),
            value: _dataSaver,
            onChanged: (value) async {
              setState(() => _dataSaver = value);
              await context.read<SongProvider>().setDataSaver(value);
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      value
                          ? 'Data Saver aktif. Stream pindah ke 96 kbps.'
                          : 'Data Saver nonaktif. Stream kembali ke 192 kbps.',
                    ),
                  ),
                );
              }
            },
            secondary: const Icon(Icons.signal_cellular_alt_rounded),
          ),
          const Divider(height: 24),

          _section(theme, 'Penyimpanan'),
          ListTile(
            leading: const Icon(Icons.download_done_rounded),
            title: const Text('Lagu terunduh'),
            subtitle: Text(
              downloads.isEmpty
                  ? 'Belum ada lagu offline'
                  : '${downloads.length} lagu tersimpan di perangkat',
            ),
            trailing: downloads.isEmpty
                ? null
                : TextButton(
                    onPressed: _confirmClearDownloads,
                    child: const Text('Hapus'),
                  ),
          ),
          ListTile(
            leading: const Icon(Icons.cleaning_services_rounded),
            title: const Text('Bersihkan cache gambar'),
            subtitle: const Text('Buang sampul yang tersimpan sementara'),
            onTap: _clearImageCache,
          ),
          const Divider(height: 24),

          _section(theme, 'Aplikasi'),
          ListTile(
            leading: const Icon(Icons.system_update_rounded),
            title: const Text('Cek pembaruan'),
            subtitle: Text('Versi terpasang ${AppConfig.versionName} '
                '(${AppConfig.versionCode})'),
            onTap: _checkUpdate,
          ),
          ListTile(
            leading: const Icon(Icons.info_outline_rounded),
            title: const Text('Tentang Sonabits'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AboutScreen()),
            ),
          ),
          const Divider(height: 24),

          _section(theme, 'Lainnya'),
          ListTile(
            leading: Icon(Icons.restart_alt_rounded,
                color: theme.colorScheme.error),
            title: Text(
              'Reset pengaturan',
              style: TextStyle(color: theme.colorScheme.error),
            ),
            subtitle: const Text('Balikin tampilan & playback ke default'),
            onTap: _confirmReset,
          ),
          const SizedBox(height: 12),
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

  Widget _section(ThemeData theme, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        title,
        style: theme.textTheme.titleMedium?.copyWith(
          color: theme.colorScheme.primary,
          fontWeight: FontWeight.bold,
        ),
      ),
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
          'Tema, lirik otomatis, dan getaran balik ke default. Unduhan dan '
          'playlist tidak terhapus.',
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
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Pengaturan dibalikin ke default.')),
    );
  }
}
