import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Pengaturan tampilan & perilaku aplikasi (persist di SharedPreferences).
class SettingsProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.dark;
  bool _autoLyrics = true;
  bool _haptics = true;
  bool _loaded = false;

  ThemeMode get themeMode => _themeMode;
  bool get autoLyrics => _autoLyrics;
  bool get haptics => _haptics;
  bool get loaded => _loaded;

  String get themeLabel => switch (_themeMode) {
        ThemeMode.light => 'Terang',
        ThemeMode.system => 'Ikut Sistem',
        _ => 'Gelap',
      };

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _themeMode = switch (prefs.getString('themeMode') ?? 'dark') {
      'light' => ThemeMode.light,
      'system' => ThemeMode.system,
      _ => ThemeMode.dark,
    };
    _autoLyrics = prefs.getBool('autoLyrics') ?? true;
    _haptics = prefs.getBool('haptics') ?? true;
    _loaded = true;
    notifyListeners();
  }

  Future<void> _persist(String key, Object value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value is bool) {
      await prefs.setBool(key, value);
    } else {
      await prefs.setString(key, '$value');
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
    await _persist('themeMode', switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.system => 'system',
      _ => 'dark',
    });
  }

  Future<void> setAutoLyrics(bool value) async {
    if (_autoLyrics == value) return;
    _autoLyrics = value;
    notifyListeners();
    await _persist('autoLyrics', value);
  }

  Future<void> setHaptics(bool value) async {
    if (_haptics == value) return;
    _haptics = value;
    notifyListeners();
    await _persist('haptics', value);
  }

  /// Kembalikan ke default (tanpa menghapus unduhan / playlist).
  Future<void> reset() async {
    _themeMode = ThemeMode.dark;
    _autoLyrics = true;
    _haptics = true;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('themeMode');
    await prefs.remove('autoLyrics');
    await prefs.remove('haptics');
  }
}
