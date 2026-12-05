import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/stats_provider.dart';
import '../widgets/cover_image.dart';

/// Format durasi mendengar yang enak dibaca.
String formatListenDuration(int seconds) {
  if (seconds < 60) return '$seconds detik';
  final hours = seconds ~/ 3600;
  final minutes = (seconds % 3600) ~/ 60;
  if (hours == 0) return '$minutes menit';
  if (minutes == 0) return '$hours jam';
  return '$hours jam $minutes menit';
}

String formatListenCompact(int seconds) {
  if (seconds < 60) return '${seconds}d';
  final hours = seconds ~/ 3600;
  final minutes = (seconds % 3600) ~/ 60;
  if (hours == 0) return '${minutes}m';
  return '${hours}j ${minutes}m';
}

const _dayNames = ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];
const _monthNames = [
  'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
  'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des',
];

String _dayLabel(String key) {
  final parts = key.split('-');
  if (parts.length != 3) return key;
  final date = DateTime(
    int.tryParse(parts[0]) ?? 2000,
    int.tryParse(parts[1]) ?? 1,
    int.tryParse(parts[2]) ?? 1,
  );
  return '${date.day} ${_monthNames[date.month - 1]}';
}

/// Halaman daftar raport. Tiap entri membuka bagian yang lebih detail.
class RaportScreen extends StatelessWidget {
  const RaportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final stats = context.watch<StatsProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Raport')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
        children: [
          _hero(theme, stats),
          const SizedBox(height: 18),
          _entry(
            theme,
            icon: Icons.insights_rounded,
            title: 'Ringkasan',
            subtitle: stats.hasData
                ? '${formatListenDuration(stats.totalSeconds)} · '
                    '${stats.uniqueSongs} lagu · ${stats.uniqueArtists} artis'
                : 'Belum ada aktivitas mendengar',
            onTap: () => _open(context, const RingkasanScreen()),
          ),
          const SizedBox(height: 10),
          _entry(
            theme,
            icon: Icons.local_fire_department_rounded,
            title: 'Top Lagu',
            subtitle: stats.topSongs.isEmpty
                ? 'Belum ada data'
                : 'Paling sering kamu putar',
            onTap: () => _open(context, const TopSongsScreen()),
          ),
          const SizedBox(height: 10),
          _entry(
            theme,
            icon: Icons.mic_external_on_rounded,
            title: 'Top Artis',
            subtitle: stats.topArtists.isEmpty
                ? 'Belum ada data'
                : 'Artis yang paling kamu dengar',
            onTap: () => _open(context, const TopArtistsScreen()),
          ),
          const SizedBox(height: 10),
          _entry(
            theme,
            icon: Icons.calendar_month_rounded,
            title: 'Aktivitas 7 Hari',
            subtitle: 'Berapa lama kamu mendengar tiap hari',
            onTap: () => _open(context, const ActivityScreen()),
          ),
        ],
      ),
    );
  }

  void _open(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  Widget _hero(ThemeData theme, StatsProvider stats) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.headphones_rounded,
                  size: 18, color: theme.colorScheme.primary),
              const SizedBox(width: 8),
              Text(
                'TOTAL MENDENGAR',
                style: TextStyle(
                  fontSize: 11,
                  letterSpacing: 1.4,
                  fontWeight: FontWeight.w700,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            formatListenDuration(stats.totalSeconds),
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _miniStat(theme, '${stats.uniqueSongs}', 'Lagu'),
              _miniStat(theme, '${stats.uniqueArtists}', 'Artis'),
              _miniStat(theme, '${stats.totalPlays}', 'Diputar'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _miniStat(ThemeData theme, String value, String label) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _entry(
    ThemeData theme, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Material(
      color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
      borderRadius: BorderRadius.circular(18),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(icon, size: 21, color: theme.colorScheme.primary),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.bodyLarge
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded,
                  color: theme.colorScheme.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}

/// Ringkasan lengkap: menit mendengar, top lagu, top artis, aktivitas.
class RingkasanScreen extends StatelessWidget {
  const RingkasanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final stats = context.watch<StatsProvider>();

    if (!stats.hasData) return const _EmptyReport();

    final songs = stats.topSongs.take(5).toList();
    final artists = stats.topArtists.take(5).toList();
    final days = stats.recentDays(7);

    return Scaffold(
      appBar: AppBar(title: const Text('Ringkasan')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
        children: [
          _bigNumber(theme, stats),
          const SizedBox(height: 18),
          Row(
            children: [
              _statTile(theme, Icons.music_note_rounded, '${stats.uniqueSongs}',
                  'Lagu unik'),
              const SizedBox(width: 12),
              _statTile(theme, Icons.mic_rounded, '${stats.uniqueArtists}',
                  'Artis unik'),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _statTile(theme, Icons.event_available_rounded,
                  '${stats.activeDays}', 'Hari aktif'),
              const SizedBox(width: 12),
              _statTile(theme, Icons.timelapse_rounded,
                  formatListenCompact(stats.averageDailySeconds), 'Rata-rata/hari'),
            ],
          ),
          const SizedBox(height: 24),
          _label(theme, 'Top Lagu'),
          const SizedBox(height: 10),
          if (songs.isEmpty)
            _hint(theme, 'Belum ada lagu yang tercatat.')
          else
            _card(theme, [
              for (var i = 0; i < songs.length; i++)
                _rankRow(
                  theme,
                  rank: i + 1,
                  art: songs[i].art,
                  title: songs[i].title,
                  subtitle: '${formatListenCompact(songs[i].seconds)} · '
                      '${songs[i].plays}x diputar',
                ),
            ]),
          const SizedBox(height: 24),
          _label(theme, 'Top Artis'),
          const SizedBox(height: 10),
          if (artists.isEmpty)
            _hint(theme, 'Belum ada artis yang tercatat.')
          else
            _card(theme, [
              for (var i = 0; i < artists.length; i++)
                _rankRow(
                  theme,
                  rank: i + 1,
                  art: artists[i].art,
                  title: artists[i].name,
                  subtitle: '${formatListenCompact(artists[i].seconds)} · '
                      '${artists[i].plays}x diputar',
                ),
            ]),
          const SizedBox(height: 24),
          _label(theme, 'Aktivitas 7 Hari'),
          const SizedBox(height: 10),
          _card(theme, [
            Padding(
              padding: const EdgeInsets.all(16),
              child: _WeekChart(days: days),
            ),
          ]),
          if (stats.busiestDayKey.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              'Hari paling ramai: ${_dayLabel(stats.busiestDayKey)} '
              '(${formatListenCompact(stats.daily[stats.busiestDayKey] ?? 0)})',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _bigNumber(ThemeData theme, StatsProvider stats) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: theme.colorScheme.primary.withValues(alpha: 0.12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'KAMU SUDAH MENDENGAR SELAMA',
            style: TextStyle(
              fontSize: 10.5,
              letterSpacing: 1.3,
              fontWeight: FontWeight.w700,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            formatListenDuration(stats.totalSeconds),
            style: theme.textTheme.displaySmall?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -1,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Hari ini: ${formatListenCompact(stats.todaySeconds)}',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _label(ThemeData theme, String text) => Text(
        text.toUpperCase(),
        style: TextStyle(
          fontSize: 11,
          letterSpacing: 1.2,
          fontWeight: FontWeight.w700,
          color: theme.colorScheme.primary,
        ),
      );

  Widget _hint(ThemeData theme, String text) => Text(
        text,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      );

  Widget _card(ThemeData theme, List<Widget> children) => Container(
        decoration: BoxDecoration(
          color:
              theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
          borderRadius: BorderRadius.circular(20),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(children: children),
      );

  Widget _statTile(ThemeData theme, IconData icon, String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color:
              theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 18, color: theme.colorScheme.primary),
            const SizedBox(height: 10),
            Text(
              value,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Daftar top lagu lengkap.
class TopSongsScreen extends StatelessWidget {
  const TopSongsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final stats = context.watch<StatsProvider>();
    final songs = stats.topSongs;

    return Scaffold(
      appBar: AppBar(title: const Text('Top Lagu')),
      body: songs.isEmpty
          ? const _EmptyReport()
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
              itemCount: songs.length,
              itemBuilder: (context, index) => _rankTile(
                theme,
                rank: index + 1,
                art: songs[index].art,
                title: songs[index].title,
                subtitle: songs[index].artist,
                trailing: '${formatListenCompact(songs[index].seconds)} · '
                    '${songs[index].plays}x',
              ),
            ),
    );
  }
}

/// Daftar top artis lengkap.
class TopArtistsScreen extends StatelessWidget {
  const TopArtistsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final stats = context.watch<StatsProvider>();
    final artists = stats.topArtists;

    return Scaffold(
      appBar: AppBar(title: const Text('Top Artis')),
      body: artists.isEmpty
          ? const _EmptyReport()
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
              itemCount: artists.length,
              itemBuilder: (context, index) => _rankTile(
                theme,
                rank: index + 1,
                art: artists[index].art,
                title: artists[index].name,
                subtitle: '${artists[index].plays}x diputar',
                trailing: formatListenCompact(artists[index].seconds),
                circular: true,
              ),
            ),
    );
  }
}

/// Grafik aktivitas 7 hari + rincian harian.
class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final stats = context.watch<StatsProvider>();

    if (!stats.hasData) return const _EmptyReport();

    final days = stats.recentDays(7);

    return Scaffold(
      appBar: AppBar(title: const Text('Aktivitas 7 Hari')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest
                  .withValues(alpha: 0.35),
              borderRadius: BorderRadius.circular(20),
            ),
            child: _WeekChart(days: days),
          ),
          const SizedBox(height: 20),
          for (final day in days.reversed)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  SizedBox(
                    width: 74,
                    child: Text(
                      _dayLabel(day.key),
                      style: theme.textTheme.bodyMedium,
                    ),
                  ),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: _ratio(day.value, days),
                        minHeight: 8,
                        backgroundColor: theme.colorScheme.surfaceContainerHighest
                            .withValues(alpha: 0.5),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: 56,
                    child: Text(
                      day.value == 0 ? '—' : formatListenCompact(day.value),
                      textAlign: TextAlign.right,
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

double _ratio(int value, List<MapEntry<String, int>> days) {
  final max = days.fold<int>(1, (prev, e) => e.value > prev ? e.value : prev);
  return max == 0 ? 0 : (value / max).clamp(0.0, 1.0);
}

class _WeekChart extends StatelessWidget {
  const _WeekChart({required this.days});

  final List<MapEntry<String, int>> days;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final max = days.fold<int>(1, (prev, e) => e.value > prev ? e.value : prev);

    return SizedBox(
      height: 150,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (final day in days)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      day.value == 0 ? '' : formatListenCompact(day.value),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Flexible(
                      child: FractionallySizedBox(
                        heightFactor: (day.value / max).clamp(0.04, 1.0),
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: day.value == 0
                                ? theme.colorScheme.surfaceContainerHighest
                                : theme.colorScheme.primary,
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(8),
                              bottom: Radius.circular(4),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _shortDay(day.key),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  String _shortDay(String key) {
    final parts = key.split('-');
    if (parts.length != 3) return key;
    final date = DateTime(
      int.tryParse(parts[0]) ?? 2000,
      int.tryParse(parts[1]) ?? 1,
      int.tryParse(parts[2]) ?? 1,
    );
    return _dayNames[date.weekday - 1];
  }
}

class _EmptyReport extends StatelessWidget {
  const _EmptyReport();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 76,
              height: 76,
              decoration: BoxDecoration(
                color:
                    theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.headphones_rounded,
                  size: 34, color: theme.colorScheme.primary),
            ),
            const SizedBox(height: 18),
            Text(
              'Belum ada raport',
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            Text(
              'Putar beberapa lagu dulu, statistik bakal muncul otomatis di sini.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _rankTile(
  ThemeData theme, {
  required int rank,
  required String? art,
  required String title,
  required String subtitle,
  required String trailing,
  bool circular = false,
}) {
  return Container(
    margin: const EdgeInsets.only(bottom: 8),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    decoration: BoxDecoration(
      color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Row(
      children: [
        SizedBox(
          width: 22,
          child: Text(
            '$rank',
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: rank <= 3
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        const SizedBox(width: 8),
        _art(art, circular: circular),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyLarge
                    ?.copyWith(fontWeight: FontWeight.w600),
              ),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Text(
          trailing,
          style: theme.textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.w600,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ],
    ),
  );
}

Widget _rankRow(
  ThemeData theme, {
  required int rank,
  required String? art,
  required String title,
  required String subtitle,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    child: Row(
      children: [
        SizedBox(
          width: 20,
          child: Text(
            '$rank',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: rank <= 3
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        const SizedBox(width: 10),
        _art(art),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyLarge
                    ?.copyWith(fontWeight: FontWeight.w600),
              ),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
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

Widget _art(String? art, {bool circular = false}) {
  final isFile = art != null && art.startsWith('file://');
  return CoverImage(
    url: isFile ? '' : (art ?? ''),
    localPath: isFile ? Uri.parse(art).toFilePath() : null,
    width: 44,
    height: 44,
    borderRadius:
        circular ? BorderRadius.circular(22) : BorderRadius.circular(11),
    iconSize: 18,
  );
}
