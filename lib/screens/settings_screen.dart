import 'package:audio_service/audio_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/native_bridge.dart';
import '../providers/song_provider.dart';
import '../services/audio_handler.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _dataSaver = false;
  bool _shuffle = false;
  AudioServiceRepeatMode _repeatMode = AudioServiceRepeatMode.none;
  Map<String, dynamic>? _notifStatus;

  late MyAudioHandler _audioHandler;

  @override
  void initState() {
    super.initState();
    _audioHandler = context.read<MyAudioHandler>();
    _loadSettings();
    _refreshNotifStatus();
  }

  Future<void> _refreshNotifStatus() async {
    final status = await NativeBridge.notificationStatus();
    if (!mounted) return;
    setState(() => _notifStatus = status);
  }

  bool get _notifBlocked {
    final status = _notifStatus;
    if (status == null) return false;
    return status['enabled'] != true || status['permission'] != true;
  }

  String get _notifSubtitle {
    final status = _notifStatus;
    if (status == null) return 'Memeriksa…';
    if (_notifBlocked) {
      return 'Diblokir sistem — notifikasi player tidak akan muncul';
    }
    final importance = status['channelImportance'];
    return 'Aktif · kontrol player muncul di notifikasi'
        '${importance is int && importance >= 0 ? ' (level $importance)' : ''}';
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
    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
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
            onTap: _showRepeatModeDialog,
          ),
          const Divider(),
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
          const SizedBox(height: 24),
          _section(theme, 'Notifikasi'),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(
              _notifBlocked
                  ? Icons.notifications_off_rounded
                  : Icons.notifications_active_rounded,
              color: _notifBlocked
                  ? theme.colorScheme.error
                  : theme.colorScheme.primary,
            ),
            title: const Text('Notifikasi player'),
            subtitle: Text(_notifSubtitle),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: _showNotificationDialog,
          ),
          Text(
            'Notifikasi player dipakai untuk kontrol play/pause/next dan '
            'biar musik tetap jalan saat aplikasi ditutup.',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showNotificationDialog() async {
    await _refreshNotifStatus();
    if (!mounted) return;
    final theme = Theme.of(context);
    final status = _notifStatus ?? const <String, dynamic>{};
    final permission = status['permission'] == true;
    final enabled = status['enabled'] == true;
    final importance = status['channelImportance'];
    final playback = _audioHandler.playbackState.value;

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Notifikasi player'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _statusRow(
                'Izin Android', permission ? 'diberikan' : 'belum diberikan'),
            _statusRow('Notifikasi aktif', enabled ? 'ya' : 'tidak'),
            _statusRow(
                'Status audio', playback.playing ? 'sedang main' : 'diam'),
            _statusRow('Proses audio', playback.processingState.name),
            _statusRow(
                'Level channel',
                importance is int && importance >= 0
                    ? '$importance'
                    : 'belum dibuat'),
            const SizedBox(height: 12),
            Text(
              permission && enabled
                  ? 'Kalau notifikasi tetap tidak muncul saat memutar lagu, coba '
                      'kirim notifikasi tes. Kalau tes muncul tapi kontrol player '
                      'tidak, kirim kabar ke pengembang.'
                  : 'Aktifkan izin notifikasi lewat tombol di bawah, lalu putar '
                      'lagu lagi.',
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () async {
              final result = await NativeBridge.showTestNotification();
              if (!ctx.mounted) return;
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(switch (result) {
                    'ok' => 'Notifikasi tes terkirim. Cek panel notifikasi.',
                    'blocked' => 'Notifikasi masih diblokir sistem.',
                    _ => 'Gagal mengirim notifikasi tes.',
                  }),
                ),
              );
            },
            child: const Text('Tes notifikasi'),
          ),
          TextButton(
            onPressed: () async {
              NativeBridge.openNotificationSettings();
              Navigator.pop(ctx);
            },
            child: const Text('Buka pengaturan'),
          ),
        ],
      ),
    );
    if (mounted) _refreshNotifStatus();
  }

  Widget _statusRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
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
}
