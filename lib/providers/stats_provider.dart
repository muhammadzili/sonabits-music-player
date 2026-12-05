import 'dart:async';
import 'dart:convert';

import 'package:audio_service/audio_service.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Statistik satu lagu.
class SongStat {
  SongStat({
    required this.id,
    required this.title,
    required this.artist,
    this.art,
  });

  final String id;
  String title;
  String artist;
  String? art;
  int plays = 0;
  int seconds = 0;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'artist': artist,
        'art': art,
        'plays': plays,
        'seconds': seconds,
      };

  factory SongStat.fromJson(Map<String, dynamic> json) => SongStat(
        id: '${json['id']}',
        title: '${json['title'] ?? ''}',
        artist: '${json['artist'] ?? ''}',
        art: json['art'] as String?,
      )
        ..plays = (json['plays'] as num?)?.toInt() ?? 0
        ..seconds = (json['seconds'] as num?)?.toInt() ?? 0;
}

/// Statistik satu artis.
class ArtistStat {
  ArtistStat({required this.name, this.art});

  final String name;
  String? art;
  int plays = 0;
  int seconds = 0;

  Map<String, dynamic> toJson() => {
        'name': name,
        'art': art,
        'plays': plays,
        'seconds': seconds,
      };

  factory ArtistStat.fromJson(Map<String, dynamic> json) => ArtistStat(
        name: '${json['name']}',
        art: json['art'] as String?,
      )
        ..plays = (json['plays'] as num?)?.toInt() ?? 0
        ..seconds = (json['seconds'] as num?)?.toInt() ?? 0;
}

/// Mencatat aktivitas mendengar dari stream pemutar, disimpan lokal.
///
/// Sumber data: `AudioService.position` (durasi) + `playbackState` (sedang
/// main?) + `mediaItem` (lagu & artis aktif). Data disimpan di SharedPreferences
/// sebagai JSON.
class StatsProvider with ChangeNotifier, WidgetsBindingObserver {
  static const _prefsKey = 'listeningStats';

  final AudioHandler _handler;

  StreamSubscription<Duration>? _posSub;
  StreamSubscription<PlaybackState>? _stateSub;
  StreamSubscription<MediaItem?>? _itemSub;

  Duration _lastPos = Duration.zero;
  bool _playing = false;
  bool _countedCurrent = false;
  int _carryMs = 0;
  int _pendingFlush = 0;
  DateTime _lastNotify = DateTime.fromMillisecondsSinceEpoch(0);

  String? _currentId;
  String? _currentTitle;
  String? _currentArtist;
  String? _currentArt;

  int _totalSeconds = 0;
  int _totalPlays = 0;
  final Map<String, SongStat> _songs = {};
  final Map<String, ArtistStat> _artists = {};
  final Map<String, int> _daily = {};

  bool _loaded = false;

  StatsProvider(this._handler) {
    WidgetsBinding.instance.addObserver(this);
    _load();
    _stateSub = _handler.playbackState.listen((state) => _playing = state.playing);
    _itemSub = _handler.mediaItem.listen(_onItem);
    _posSub = AudioService.position.listen(_onPosition);
  }

  bool get loaded => _loaded;
  int get totalSeconds => _totalSeconds;
  int get totalMinutes => _totalSeconds ~/ 60;
  int get totalPlays => _totalPlays;
  int get uniqueSongs => _songs.length;
  int get uniqueArtists => _artists.length;
  int get activeDays => _daily.keys.length;
  bool get hasData => _totalSeconds >= 30 || _songs.isNotEmpty;

  /// Top lagu, urut dari yang paling lama diputar.
  List<SongStat> get topSongs {
    final list = _songs.values.toList()
      ..sort((a, b) => b.seconds.compareTo(a.seconds));
    return list;
  }

  /// Top artis, urut dari yang paling lama diputar.
  List<ArtistStat> get topArtists {
    final list = _artists.values.toList()
      ..sort((a, b) => b.seconds.compareTo(a.seconds));
    return list;
  }

  /// Total detik per hari (kunci `yyyy-MM-dd`).
  Map<String, int> get daily => Map.unmodifiable(_daily);

  /// N detik terakhir untuk hari-hari terakhir (urut lama → baru).
  List<MapEntry<String, int>> recentDays(int days) {
    final now = DateTime.now();
    return List.generate(days, (i) {
      final day = now.subtract(Duration(days: days - 1 - i));
      final key = _dayKey(day);
      return MapEntry(key, _daily[key] ?? 0);
    });
  }

  int get todaySeconds => _daily[_dayKey(DateTime.now())] ?? 0;

  /// Rata-rata detik per hari yang ada aktivitas.
  int get averageDailySeconds =>
      activeDays == 0 ? 0 : (_totalSeconds / activeDays).round();

  String get busiestDayKey {
    var best = '';
    var bestValue = -1;
    _daily.forEach((key, value) {
      if (value > bestValue) {
        bestValue = value;
        best = key;
      }
    });
    return best;
  }

  int secondsForSong(String id) => _songs[id]?.seconds ?? 0;

  static String _dayKey(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';

  void _onItem(MediaItem? item) {
    if (item == null) {
      _currentId = null;
      return;
    }
    final id = item.extras?['originalId']?.toString() ?? item.id;
    if (id == _currentId) {
      _currentTitle = item.title;
      _currentArtist = item.artist;
      return;
    }
    _currentId = id;
    _currentTitle = item.title;
    _currentArtist = item.artist;
    final art = item.artUri?.toString();
    _currentArt = (art == null || art.isEmpty) ? null : art;
    _lastPos = Duration.zero;
    _carryMs = 0;
    _countedCurrent = false;
  }

  void _onPosition(Duration position) {
    final deltaMs = (position - _lastPos).inMilliseconds;
    _lastPos = position;
    if (!_playing) return;
    // Abaikan seek / lompatan besar.
    if (deltaMs <= 0 || deltaMs > 5000) return;

    if (!_countedCurrent) {
      _countedCurrent = true;
      _registerPlay();
    }

    _carryMs += deltaMs;
    while (_carryMs >= 1000) {
      _carryMs -= 1000;
      _accumulateOneSecond();
    }
  }

  void _registerPlay() {
    _totalPlays++;
    final id = _currentId;
    if (id != null) {
      final song = _songFor(id);
      song.plays++;
    }
    final artist = _currentArtist;
    if (artist != null && artist.trim().isNotEmpty) {
      _artistFor(artist).plays++;
    }
    _scheduleFlush(force: true);
  }

  SongStat _songFor(String id) {
    final song = _songs.putIfAbsent(
      id,
      () => SongStat(
        id: id,
        title: _currentTitle ?? 'Tanpa judul',
        artist: _currentArtist ?? 'Tanpa artis',
        art: _currentArt,
      ),
    );
    if (_currentTitle != null && _currentTitle!.isNotEmpty) {
      song.title = _currentTitle!;
    }
    if (_currentArtist != null && _currentArtist!.isNotEmpty) {
      song.artist = _currentArtist!;
    }
    if (_currentArt != null) song.art = _currentArt;
    return song;
  }

  ArtistStat _artistFor(String name) {
    final artist = _artists.putIfAbsent(
      name,
      () => ArtistStat(name: name, art: _currentArt),
    );
    if (artist.art == null && _currentArt != null) artist.art = _currentArt;
    return artist;
  }

  void _accumulateOneSecond() {
    _totalSeconds++;
    final id = _currentId;
    if (id != null) _songFor(id).seconds++;
    final artist = _currentArtist;
    if (artist != null && artist.trim().isNotEmpty) {
      _artistFor(artist).seconds++;
    }
    final key = _dayKey(DateTime.now());
    _daily[key] = (_daily[key] ?? 0) + 1;

    _scheduleFlush();
    final now = DateTime.now();
    if (now.difference(_lastNotify).inSeconds >= 5) {
      _lastNotify = now;
      notifyListeners();
    }
  }

  void _scheduleFlush({bool force = false}) {
    _pendingFlush++;
    if (force || _pendingFlush >= 20) {
      _pendingFlush = 0;
      unawaited(_save());
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      unawaited(_save());
    }
  }

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_prefsKey);
      if (raw != null && raw.isNotEmpty) {
        final data = jsonDecode(raw) as Map<String, dynamic>;
        _totalSeconds = (data['totalSeconds'] as num?)?.toInt() ?? 0;
        _totalPlays = (data['totalPlays'] as num?)?.toInt() ?? 0;
        final songs = data['songs'] as Map<String, dynamic>? ?? {};
        songs.forEach((key, value) {
          _songs[key] = SongStat.fromJson(value as Map<String, dynamic>);
        });
        final artists = data['artists'] as Map<String, dynamic>? ?? {};
        artists.forEach((key, value) {
          _artists[key] = ArtistStat.fromJson(value as Map<String, dynamic>);
        });
        final daily = data['daily'] as Map<String, dynamic>? ?? {};
        daily.forEach((key, value) {
          _daily[key] = (value as num).toInt();
        });
      }
    } catch (e) {
      debugPrint('stats load: $e');
    }
    _loaded = true;
    notifyListeners();
  }

  Future<void> _save() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _prefsKey,
        jsonEncode({
          'totalSeconds': _totalSeconds,
          'totalPlays': _totalPlays,
          'songs': _songs.map((key, value) => MapEntry(key, value.toJson())),
          'artists':
              _artists.map((key, value) => MapEntry(key, value.toJson())),
          'daily': _daily,
        }),
      );
    } catch (e) {
      debugPrint('stats save: $e');
    }
  }

  /// Hapus semua statistik (dipakai saat user minta reset raport).
  Future<void> clear() async {
    _totalSeconds = 0;
    _totalPlays = 0;
    _songs.clear();
    _artists.clear();
    _daily.clear();
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_prefsKey);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_save());
    _posSub?.cancel();
    _stateSub?.cancel();
    _itemSub?.cancel();
    super.dispose();
  }
}
