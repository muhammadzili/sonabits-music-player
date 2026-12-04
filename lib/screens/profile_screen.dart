import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/api_exception.dart';
import '../core/app_config.dart';
import '../core/auth_service.dart';
import '../core/update_service.dart';
import '../providers/song_provider.dart';
import '../widgets/update_dialog.dart';
import 'about_screen.dart';
import 'offline_music_screen.dart';
import 'playlists_screen.dart';
import 'settings_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _signOut(BuildContext context) async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Konfirmasi Logout'),
        content: const Text('Keluar dari akun ini?'),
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
    final username = auth.username;
    final email = auth.email.isEmpty ? 'Tidak ada email' : auth.email;
    final initial = username.isNotEmpty ? username[0].toUpperCase() : 'S';

    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Column(
            children: [
              CircleAvatar(
                radius: 45,
                backgroundColor: theme.colorScheme.primaryContainer,
                child: Text(
                  initial,
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.onPrimaryContainer,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                username,
                style: theme.textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                email,
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              ),
            ],
          ),
          const SizedBox(height: 32),
          _sectionHeader('Koleksi Musik', theme),
          _menuCard(context, [
            _menuTile(
              icon: Icons.download_for_offline_rounded,
              title: 'Musik Offline',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const OfflineMusicScreen()),
              ),
            ),
            _menuTile(
              icon: Icons.queue_music_rounded,
              title: 'Playlist Saya',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PlaylistsScreen()),
              ),
            ),
          ]),
          const SizedBox(height: 24),
          _sectionHeader('Aplikasi', theme),
          _menuCard(context, [
            _menuTile(
              icon: Icons.settings_rounded,
              title: 'Pengaturan',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              ),
            ),
            _menuTile(
              icon: Icons.system_update_rounded,
              title: 'Cek Update',
              trailing: Text('v${AppConfig.versionName}',
                  style: theme.textTheme.bodySmall),
              onTap: () => _checkUpdate(context),
            ),
            _menuTile(
              icon: Icons.lock_reset_rounded,
              title: 'Ganti Password',
              onTap: () => _changePassword(context),
            ),
            _menuTile(
              icon: Icons.info_outline_rounded,
              title: 'Tentang Aplikasi',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AboutScreen()),
              ),
            ),
          ]),
          const SizedBox(height: 32),
          FilledButton.tonal(
            onPressed: () => _signOut(context),
            style: FilledButton.styleFrom(
              backgroundColor: theme.colorScheme.errorContainer,
              foregroundColor: theme.colorScheme.onErrorContainer,
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.logout_rounded),
                SizedBox(width: 8),
                Text('Logout'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: theme.textTheme.titleSmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _menuCard(BuildContext context, List<Widget> children) {
    return Card(
      elevation: 0,
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      clipBehavior: Clip.antiAlias,
      child: Column(children: children),
    );
  }

  Widget _menuTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Widget? trailing,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: trailing ?? const Icon(Icons.chevron_right_rounded),
      onTap: onTap,
    );
  }
}
