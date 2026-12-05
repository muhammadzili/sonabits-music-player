import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../core/native_bridge.dart';
import '../core/shell_scope.dart';
import '../core/update_service.dart';
import '../providers/song_provider.dart';
import '../widgets/mini_player.dart';
import '../widgets/update_dialog.dart';
import 'home_screen.dart';
import 'music_player_screen.dart';
import 'profile_screen.dart';

/// Shell utama: tiap tab punya Navigator sendiri, jadi halaman yang di-push
/// (playlist, artis, offline) tetap menampilkan bar nav + mini player.
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  bool _updateChecked = false;
  bool _notifPromptShown = false;

  final GlobalKey<NavigatorState> _homeNavigatorKey =
      GlobalKey<NavigatorState>();
  final GlobalKey<NavigatorState> _profileNavigatorKey =
      GlobalKey<NavigatorState>();

  GlobalKey<NavigatorState> get _activeNavigatorKey =>
      _selectedIndex == 0 ? _homeNavigatorKey : _profileNavigatorKey;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _ensureNotificationPermission();
      _checkUpdateOnce();
    });
  }

  /// Android 13+ butuh izin runtime, kalau tidak notifikasi player tidak muncul.
  Future<void> _ensureNotificationPermission() async {
    final granted = await NativeBridge.notificationsEnabled();
    if (granted) return;
    await NativeBridge.requestNotificationPermission();
    await Future<void>.delayed(const Duration(seconds: 2));
    final nowGranted = await NativeBridge.notificationsEnabled();
    if (nowGranted || !mounted || _notifPromptShown) return;
    _notifPromptShown = true;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Notifikasi dimatikan'),
        content: const Text(
          'Sonabits butuh izin notifikasi supaya kontrol pemutar (play/pause/next) '
          'muncul dan musik tetap jalan saat aplikasi ditutup.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Nanti'),
          ),
          FilledButton(
            onPressed: () {
              NativeBridge.openNotificationSettings();
              Navigator.pop(ctx);
            },
            child: const Text('Buka pengaturan'),
          ),
        ],
      ),
    );
  }

  Future<void> _checkUpdateOnce() async {
    if (_updateChecked) return;
    _updateChecked = true;
    final info = await UpdateService.check();
    if (!mounted || info == null || !info.updateAvailable) return;
    await showUpdateSheet(context, info);
  }

  void _handleBack() {
    final songProvider = context.read<SongProvider>();
    if (songProvider.currentSong != null && !songProvider.isPlayerMinimized) {
      songProvider.minimizePlayer();
      return;
    }
    final navigator = _activeNavigatorKey.currentState;
    if (navigator != null && navigator.canPop()) {
      navigator.pop();
      return;
    }
    SystemNavigator.pop();
  }

  Route<dynamic> _rootRoute(Widget screen) =>
      MaterialPageRoute(builder: (_) => screen);

  @override
  Widget build(BuildContext context) {
    final songProvider = context.watch<SongProvider>();
    final isPlayerVisible = songProvider.currentSong != null;
    final isFullPlayerOpen = isPlayerVisible && !songProvider.isPlayerMinimized;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _handleBack();
      },
      child: Scaffold(
        body: ShellScope(
          activeNavigator: _activeNavigatorKey,
          child: Stack(
            children: [
              IndexedStack(
                index: _selectedIndex,
                children: [
                  Navigator(
                    key: _homeNavigatorKey,
                    onGenerateRoute: (_) => _rootRoute(const HomeScreen()),
                  ),
                  Navigator(
                    key: _profileNavigatorKey,
                    onGenerateRoute: (_) => _rootRoute(const ProfileScreen()),
                  ),
                ],
              ),
              if (isFullPlayerOpen) const MusicPlayerScreen(),
            ],
          ),
        ),
        // Full player: sembunyikan total bar nav + mini player (layar penuh).
        bottomNavigationBar: isFullPlayerOpen
            ? null
            : SafeArea(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedSize(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeInOut,
                      child: isPlayerVisible && songProvider.isPlayerMinimized
                          ? const MiniPlayer()
                          : const SizedBox.shrink(),
                    ),
                    NavigationBar(
                      selectedIndex: _selectedIndex,
                      onDestinationSelected: (index) =>
                          setState(() => _selectedIndex = index),
                      labelBehavior:
                          NavigationDestinationLabelBehavior.alwaysHide,
                      height: 62,
                      destinations: const [
                        NavigationDestination(
                          icon: Icon(Icons.home_outlined),
                          selectedIcon: Icon(Icons.home),
                          label: 'Home',
                        ),
                        NavigationDestination(
                          icon: Icon(Icons.person_outline),
                          selectedIcon: Icon(Icons.person),
                          label: 'Profile',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
