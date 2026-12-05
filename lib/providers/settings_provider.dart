import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Animasi untuk baris lirik yang sedang aktif.
enum LyricsAnimation { none, fade, slide, scale, typewriter }

/// Perataan teks lirik.
enum LyricsAlign { center, left, right }

/// Keluarga font lirik (pakai font sistem Android, tanpa nambah dependensi).
enum LyricsFont { sans, serif, mono, condensed }

/// Tingkat kualitas streaming audio.
enum AudioQuality { dataSaver, high, lossless }

/// Pengaturan tampilan & perilaku aplikasi (persist di SharedPreferences).
class SettingsProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.dark;
  bool _autoLyrics = true;
  bool _haptics = true;

  double _lyricsFontScale = 1.0;
  LyricsAnimation _lyricsAnimation = LyricsAnimation.fade;
  LyricsAlign _lyricsAlign = LyricsAlign.center;
  LyricsFont _lyricsFont = LyricsFont.sans;

  AudioQuality _audioQuality = AudioQuality.high;
  bool _loaded = false;

  ThemeMode get themeMode => _themeMode;
  bool get autoLyrics => _autoLyrics;
  bool get haptics => _haptics;
  bool get loaded => _loaded;

  double get lyricsFontScale => _lyricsFontScale;
  LyricsAnimation get lyricsAnimation => _lyricsAnimation;
  LyricsAlign get lyricsAlign => _lyricsAlign;
  LyricsFont get lyricsFont => _lyricsFont;
  AudioQuality get audioQuality => _audioQuality;

  String get themeLabel => switch (_themeMode) {
        ThemeMode.light => 'Terang',
        ThemeMode.system => 'Ikut Sistem',
        _ => 'Gelap',
      };

  /// Ukuran font baris lirik aktif (baris lain diskalakan 0.76×).
  double get lyricsActiveFontSize => 21 * _lyricsFontScale;
  double get lyricsInactiveFontSize => 16 * _lyricsFontScale;

  /// Tinggi satu baris lirik; dihitung supaya 2 baris + skala besar tetap muat.
  /// Harus dipakai konsisten dengan kalkulasi centering di pemutar.
  double get lyricsRowHeight =>
      (lyricsActiveFontSize * 1.25 * 2 + 12).clamp(56.0, 170.0);

  String get lyricsAnimationLabel => switch (_lyricsAnimation) {
        LyricsAnimation.none => 'Tanpa animasi',
        LyricsAnimation.fade => 'Fade halus',
        LyricsAnimation.slide => 'Naik dari bawah',
        LyricsAnimation.scale => 'Membesar',
        LyricsAnimation.typewriter => 'Typewriter',
      };

  String get lyricsAlignLabel => switch (_lyricsAlign) {
        LyricsAlign.center => 'Tengah',
        LyricsAlign.left => 'Kiri',
        LyricsAlign.right => 'Kanan',
      };

  String get lyricsFontLabel => switch (_lyricsFont) {
        LyricsFont.sans => 'Default',
        LyricsFont.serif => 'Serif',
        LyricsFont.mono => 'Monospace',
        LyricsFont.condensed => 'Condensed',
      };

  /// Nama family font untuk Flutter (null = font default sistem).
  String? get lyricsFontFamily => switch (_lyricsFont) {
        LyricsFont.sans => null,
        LyricsFont.serif => 'serif',
        LyricsFont.mono => 'monospace',
        LyricsFont.condensed => 'sans-serif-condensed',
      };

  TextAlign get lyricsTextAlign => switch (_lyricsAlign) {
        LyricsAlign.center => TextAlign.center,
        LyricsAlign.left => TextAlign.left,
        LyricsAlign.right => TextAlign.right,
      };

  String get audioQualityLabel => switch (_audioQuality) {
        AudioQuality.dataSaver => 'Hemat data',
        AudioQuality.high => 'Tinggi',
        AudioQuality.lossless => 'Lossless / Hi-Res',
      };

  String get audioQualityDetail => switch (_audioQuality) {
        AudioQuality.dataSaver => '96 kbps · paling hemat kuota',
        AudioQuality.high => '192 kbps · direkomendasikan',
        AudioQuality.lossless => 'Bitrate maksimum yang tersedia',
      };

  bool get lowQualityStream => _audioQuality == AudioQuality.dataSaver;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _themeMode = switch (prefs.getString('themeMode') ?? 'dark') {
      'light' => ThemeMode.light,
      'system' => ThemeMode.system,
      _ => ThemeMode.dark,
    };
    _autoLyrics = prefs.getBool('autoLyrics') ?? true;
    _haptics = prefs.getBool('haptics') ?? true;
    _lyricsFontScale = prefs.getDouble('lyricsFontScale') ?? 1.0;
    _lyricsAnimation = _animationFrom(prefs.getString('lyricsAnimation'));
    _lyricsAlign = switch (prefs.getString('lyricsAlign') ?? 'center') {
      'left' => LyricsAlign.left,
      'right' => LyricsAlign.right,
      _ => LyricsAlign.center,
    };
    _lyricsFont = switch (prefs.getString('lyricsFont') ?? 'sans') {
      'serif' => LyricsFont.serif,
      'mono' => LyricsFont.mono,
      'condensed' => LyricsFont.condensed,
      _ => LyricsFont.sans,
    };
    final rawQuality = prefs.getString('audioQuality');
    _audioQuality = rawQuality == null
        ? ((prefs.getBool('dataSaver') ?? false)
            ? AudioQuality.dataSaver
            : AudioQuality.high)
        : switch (rawQuality) {
            'saver' => AudioQuality.dataSaver,
            'lossless' => AudioQuality.lossless,
            _ => AudioQuality.high,
          };
    _loaded = true;
    notifyListeners();
  }

  static LyricsAnimation _animationFrom(String? value) => switch (value) {
        'none' => LyricsAnimation.none,
        'slide' => LyricsAnimation.slide,
        'scale' => LyricsAnimation.scale,
        'typewriter' => LyricsAnimation.typewriter,
        _ => LyricsAnimation.fade,
      };

  static String _animationKey(LyricsAnimation value) => switch (value) {
        LyricsAnimation.none => 'none',
        LyricsAnimation.fade => 'fade',
        LyricsAnimation.slide => 'slide',
        LyricsAnimation.scale => 'scale',
        LyricsAnimation.typewriter => 'typewriter',
      };

  static String _fontKey(LyricsFont value) => switch (value) {
        LyricsFont.sans => 'sans',
        LyricsFont.serif => 'serif',
        LyricsFont.mono => 'mono',
        LyricsFont.condensed => 'condensed',
      };

  static String _alignKey(LyricsAlign value) => switch (value) {
        LyricsAlign.center => 'center',
        LyricsAlign.left => 'left',
        LyricsAlign.right => 'right',
      };

  static String _qualityKey(AudioQuality value) => switch (value) {
        AudioQuality.dataSaver => 'saver',
        AudioQuality.high => 'high',
        AudioQuality.lossless => 'lossless',
      };

  Future<void> _persist(String key, Object value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value is bool) {
      await prefs.setBool(key, value);
    } else if (value is double) {
      await prefs.setDouble(key, value);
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

  Future<void> setLyricsFontScale(double value) async {
    final clamped = value.clamp(0.8, 1.6);
    if (_lyricsFontScale == clamped) return;
    _lyricsFontScale = clamped;
    notifyListeners();
    await _persist('lyricsFontScale', clamped);
  }

  Future<void> setLyricsAnimation(LyricsAnimation value) async {
    if (_lyricsAnimation == value) return;
    _lyricsAnimation = value;
    notifyListeners();
    await _persist('lyricsAnimation', _animationKey(value));
  }

  Future<void> setLyricsAlign(LyricsAlign value) async {
    if (_lyricsAlign == value) return;
    _lyricsAlign = value;
    notifyListeners();
    await _persist('lyricsAlign', _alignKey(value));
  }

  Future<void> setLyricsFont(LyricsFont value) async {
    if (_lyricsFont == value) return;
    _lyricsFont = value;
    notifyListeners();
    await _persist('lyricsFont', _fontKey(value));
  }

  Future<void> setAudioQuality(AudioQuality value) async {
    if (_audioQuality == value) return;
    _audioQuality = value;
    notifyListeners();
    await _persist('audioQuality', _qualityKey(value));
  }

  /// Kembalikan ke default (tanpa menghapus unduhan / playlist).
  Future<void> reset() async {
    _themeMode = ThemeMode.dark;
    _autoLyrics = true;
    _haptics = true;
    _lyricsFontScale = 1.0;
    _lyricsAnimation = LyricsAnimation.fade;
    _lyricsAlign = LyricsAlign.center;
    _lyricsFont = LyricsFont.sans;
    _audioQuality = AudioQuality.high;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    for (final key in [
      'themeMode',
      'autoLyrics',
      'haptics',
      'lyricsFontScale',
      'lyricsAnimation',
      'lyricsAlign',
      'lyricsFont',
      'audioQuality',
    ]) {
      await prefs.remove(key);
    }
  }
}
