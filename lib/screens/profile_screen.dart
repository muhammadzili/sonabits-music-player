import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/api_exception.dart';
import '../core/app_config.dart';
import '../core/auth_service.dart';
import '../core/update_service.dart';
import '../providers/song_provider.dart';
import '../providers/stats_provider.dart';
import '../widgets/update_dialog.dart';
import 'about_screen.dart';
import 'offline_music_screen.dart';
import 'playlists_screen.dart';
import 'raport_screen.dart';
import 'settings_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _signOut(BuildContext context) async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Keluar akun?'),
        content: const Text('Kamu bakal balik ke halaman login.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Ya, Keluar'),
          ),
        ],
      ),
    );
    if (shouldLogout != true || !context.mounted) return;

    await context.read<SongProvider>().stopSong();
    await context.read<AuthService>().logout();
    if (context.mounted) {
      Navigator.of(context, rootNavigator: true)
          .pushNamedAndRemoveUntil('/auth', (_) => false);
    }
  }

  Future<void> _checkUpdate(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final info = await UpdateService.check();
    if (!context.mounted) return;
    if (info == null) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Gagal cek update. Coba lagi nanti.')),
      );
      return;
    }
    if (!info.updateAvailable) {
      messenger.showSnackBar(
        SnackBar(
            content:
                Text('Sonabits ${AppConfig.versionName} sudah versi terbaru.')),
      );
      return;
    }
    await showUpdateSheet(context, info);
  }

  Future<void> _changePassword(BuildContext context) async {
    final currentController = TextEditingController();
    final newController = TextEditingController();

    final shouldChange = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Ganti Password'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: currentController,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Password sekarang'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: newController,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Password baru'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Simpan'),
          ),
        ],
      ),
    );

    if (shouldChange != true || !context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context, rootNavigator: true);
    try {
      await context
          .read<AuthService>()
          .changePassword(currentController.text, newController.text);
      messenger.showSnackBar(
        const SnackBar(content: Text('Password diganti. Silakan login ulang.')),
      );
      navigator.pushNamedAndRemoveUntil('/auth', (_) => false);
    } on ApiException catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final auth = context.watch<AuthService>();
    final stats = context.watch<StatsProvider>();
    final username = auth.username.isEmpty ? 'Pendengar' : auth.username;
    final email = auth.email.isEmpty ? 'Tidak ada email' : auth.email;
    final initial = username[0].toUpperCase();

    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
        children: [
          _header(theme, username, email, initial),
          const SizedBox(height: 18),
          _raportCard(context, theme, stats),
          const SizedBox(height: 22),

          _section(theme, 'Koleksi Musik'),
          _card(theme, [
            _tile(
              context,
              theme,
              icon: Icons.download_for_offline_rounded,
              title: 'Musik Offline',
              subtitle: 'Lagu yang tersimpan di perangkat',
              onTap: () => _push(context, const OfflineMusicScreen()),
            ),
            _tile(
              context,
              theme,
              icon: Icons.queue_music_rounded,
              title: 'Playlist Saya',
              subtitle: 'Kumpulan lagu buatanmu',
              onTap: () => _push(context, const PlaylistsScreen()),
            ),
          ]),
          const SizedBox(height: 22),

          _section(theme, 'Aplikasi'),
          _card(theme, [
            _tile(
              context,
              theme,
              icon: Icons.settings_rounded,
              title: 'Pengaturan',
              subtitle: 'Tema, lirik, kualitas audio',
              onTap: () => _push(context, const SettingsScreen()),
            ),
            _tile(
              context,
              theme,
              icon: Icons.system_update_rounded,
              title: 'Cek Update',
              subtitle: 'Versi terpasang ${AppConfig.versionName}',
              onTap: () => _checkUpdate(context),
            ),
            _tile(
              context,
              theme,
              icon: Icons.lock_reset_rounded,
              title: 'Ganti Password',
              subtitle: 'Perbarui password akun',
              onTap: () => _changePassword(context),
            ),
            _tile(
              context,
              theme,
              icon: Icons.info_outline_rounded,
              title: 'Tentang Aplikasi',
              subtitle: 'Info & kredit',
              onTap: () => _push(context, const AboutScreen()),
            ),
          ]),
          const SizedBox(height: 26),
          OutlinedButton.icon(
            onPressed: () => _signOut(context),
            icon: const Icon(Icons.logout_rounded, size: 18),
            label: const Text('Keluar akun'),
            style: OutlinedButton.styleFrom(
              foregroundColor: theme.colorScheme.error,
              side: BorderSide(
                color: theme.colorScheme.error.withValues(alpha: 0.4),
              ),
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _push(BuildContext context, Widget page) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => page));

  Widget _header(
      ThemeData theme, String username, String email, String initial) {
    return Row(
      children: [
        Container(
          width: 66,
          height: 66,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: theme.colorScheme.primary.withValues(alpha: 0.15),
            border: Border.all(
              color: theme.colorScheme.primary.withValues(alpha: 0.35),
              width: 1.5,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            initial,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: theme.colorScheme.primary,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                username,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 2),
              Text(
                email,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _raportCard(BuildContext context, ThemeData theme, StatsProvider stats) {
    return Material(
      color: theme.colorScheme.primary.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(22),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _push(context, const RaportScreen()),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(Icons.bar_chart_rounded,
                        size: 22, color: theme.colorScheme.onPrimary),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Raport',
                      style: theme.textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                  Icon(Icons.arrow_forward_rounded,
                      size: 20, color: theme.colorScheme.primary),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                stats.hasData
                    ? 'Kamu sudah mendengar ${formatListenDuration(stats.totalSeconds)}'
                    : 'Belum ada aktivitas mendengar',
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _raportStat(theme, '${stats.totalMinutes}', 'Menit'),
                  _raportStat(theme, '${stats.uniqueSongs}', 'Lagu'),
                  _raportStat(theme, '${stats.uniqueArtists}', 'Artis'),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                'Ketuk untuk lihat ringkasan lengkap',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _raportStat(ThemeData theme, String value, String label) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: theme.textTheme.titleMedium?.copyWith(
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

  Widget _tile(
    BuildContext context,
    ThemeData theme, {
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: theme.colorScheme.primary.withValues(alpha: 0.13),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, size: 20, color: theme.colorScheme.primary),
      ),
      title: Text(
        title,
        style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
      ),
      subtitle: subtitle == null
          ? null
          : Text(
              subtitle,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
      trailing: const Icon(Icons.chevron_right_rounded),
    );
  }
}
