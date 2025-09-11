import 'package:audio_service/audio_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/audio_handler.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _isDataSaverOn = false;
  bool _isCrossfadeOn = false; // Crossfade dinonaktifkan karena butuh setup kompleks
  bool _isGaplessOn = false;
  bool _isShuffleOn = false;
  AudioServiceRepeatMode _repeatMode = AudioServiceRepeatMode.none;
  
  late MyAudioHandler _audioHandler;

  @override
  void initState() {
    super.initState();
    _audioHandler = Provider.of<MyAudioHandler>(context, listen: false);
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isDataSaverOn = prefs.getBool('dataSaver') ?? false;
      _isGaplessOn = prefs.getBool('gaplessPlayback') ?? false;
      _isShuffleOn = prefs.getBool('shuffleMode') ?? false;
      final int repeatIndex = prefs.getInt('repeatMode') ?? 0;
      _repeatMode = AudioServiceRepeatMode.values[repeatIndex];
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengaturan'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildSectionTitle(context, 'Playback'),
          SwitchListTile(
            title: const Text('Mode Acak (Shuffle)'),
            subtitle: const Text('Putar lagu dalam urutan acak'),
            value: _isShuffleOn,
            onChanged: (value) async {
              setState(() => _isShuffleOn = value);
              await _audioHandler.setShuffleMode(
                value ? AudioServiceShuffleMode.all : AudioServiceShuffleMode.none
              );
            },
            secondary: const Icon(Icons.shuffle_rounded),
          ),
          ListTile(
            leading: const Icon(Icons.repeat_rounded),
            title: const Text('Mode Ulang (Repeat)'),
            subtitle: Text('Saat ini: ${_getRepeatModeText(_repeatMode)}'),
            onTap: _showRepeatModeDialog,
          ),
          SwitchListTile(
            title: const Text('Pemutaran Tanpa Jeda'),
            subtitle: const Text('Hilangkan jeda hening antar lagu'),
            value: _isGaplessOn,
            onChanged: (value) async {
               setState(() => _isGaplessOn = value);
               await _audioHandler.setGaplessPlayback(value);
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Pengaturan akan diterapkan pada sesi berikutnya.')),
                  );
                }
            },
            secondary: const Icon(Icons.all_inclusive_rounded),
          ),
          const Divider(),
          _buildSectionTitle(context, 'Kualitas Audio'),
          SwitchListTile(
            title: const Text('Data Saver'),
            subtitle: const Text('Memutar musik dalam kualitas lebih rendah'),
            value: _isDataSaverOn,
            onChanged: (value) async {
              setState(() => _isDataSaverOn = value);
              final prefs = await SharedPreferences.getInstance();
              await prefs.setBool('dataSaver', value);
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Data Saver ${value ? "diaktifkan" : "dinonaktifkan"}')),
                );
              }
            },
            secondary: const Icon(Icons.signal_cellular_alt_rounded),
          ),
        ],
      ),
    );
  }

  Padding _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          color: Theme.of(context).colorScheme.primary,
          fontWeight: FontWeight.bold
        ),
      ),
    );
  }
  
  String _getRepeatModeText(AudioServiceRepeatMode mode) {
    switch(mode) {
      case AudioServiceRepeatMode.none: return 'Tidak Diulang';
      case AudioServiceRepeatMode.all: return 'Ulangi Semua';
      case AudioServiceRepeatMode.one: return 'Ulangi Satu Lagu';
      default: return 'Tidak Diulang';
    }
  }

  void _showRepeatModeDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Pilih Mode Ulang'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RadioListTile<AudioServiceRepeatMode>(
                title: const Text('Tidak Diulang'),
                value: AudioServiceRepeatMode.none,
                groupValue: _repeatMode,
                onChanged: (value) => _selectRepeatMode(value!),
              ),
              RadioListTile<AudioServiceRepeatMode>(
                title: const Text('Ulangi Semua'),
                value: AudioServiceRepeatMode.all,
                groupValue: _repeatMode,
                onChanged: (value) => _selectRepeatMode(value!),
              ),
              RadioListTile<AudioServiceRepeatMode>(
                title: const Text('Ulangi Satu Lagu'),
                value: AudioServiceRepeatMode.one,
                groupValue: _repeatMode,
                onChanged: (value) => _selectRepeatMode(value!),
              ),
            ],
          ),
        );
      },
    );
  }
  
  void _selectRepeatMode(AudioServiceRepeatMode value) {
    setState(() => _repeatMode = value);
    _audioHandler.setRepeatMode(value);
    Navigator.of(context).pop();
  }
}
