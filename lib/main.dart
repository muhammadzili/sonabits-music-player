import 'package:audio_service/audio_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/auth_service.dart';
import 'providers/download_provider.dart';
import 'providers/playlist_provider.dart';
import 'providers/settings_provider.dart';
import 'providers/song_provider.dart';
import 'providers/stats_provider.dart';
import 'screens/auth_screen.dart';
import 'screens/main_screen.dart';
import 'screens/splash_screen.dart';
import 'services/audio_handler.dart';

late MyAudioHandler _audioHandler;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  _audioHandler = await AudioService.init(
    builder: () => MyAudioHandler(),
    config: const AudioServiceConfig(
      androidNotificationChannelId: 'com.mzili.sonabits.channel.audio',
      androidNotificationChannelName: 'Sonabits Music',
      androidNotificationOngoing: true,
      // ongoing=true mensyaratkan ini true (assert di audio_service).
      androidStopForegroundOnPause: true,
    ),
  );

  final auth = AuthService();
  await auth.bootstrap();

  final settings = SettingsProvider();
  await settings.load();

  runApp(
    MultiProvider(
      providers: [
        Provider<MyAudioHandler>.value(value: _audioHandler),
        ChangeNotifierProvider<AuthService>.value(value: auth),
        ChangeNotifierProvider<SettingsProvider>.value(value: settings),
        ChangeNotifierProvider(create: (_) => SongProvider(_audioHandler)),
        ChangeNotifierProvider(
          create: (_) => StatsProvider(_audioHandler),
          lazy: false,
        ),
        ChangeNotifierProxyProvider<AuthService, PlaylistProvider>(
          create: (_) => PlaylistProvider(),
          update: (_, authService, playlistProvider) {
            final provider = playlistProvider ?? PlaylistProvider();
            provider.attachUser(authService.userId);
            return provider;
          },
        ),
        ChangeNotifierProvider(create: (_) => DownloadProvider()),
      ],
      child: const SonabitsApp(),
    ),
  );
}

class SonabitsApp extends StatelessWidget {
  const SonabitsApp({super.key});

  @override
  Widget build(BuildContext context) {
    final darkScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF1DB954),
      brightness: Brightness.dark,
      surface: const Color(0xFF181818),
    );
    final lightScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF1DB954),
      brightness: Brightness.light,
      surface: const Color(0xFFF7F8F7),
    );

    final darkTheme = _themeFrom(
      darkScheme,
      scaffold: const Color(0xFF121212),
      bar: const Color(0xFF121212),
      field: const Color(0xFF222222),
    );
    final lightTheme = _themeFrom(
      lightScheme,
      scaffold: const Color(0xFFF4F5F4),
      bar: const Color(0xFFF4F5F4),
      field: const Color(0xFFE9EBE9),
    );

    final themeMode = context.select<SettingsProvider, ThemeMode>(
      (settings) => settings.themeMode,
    );

    return MaterialApp(
      title: 'Sonabits',
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: themeMode,
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/auth': (context) => const AuthScreen(),
        '/main': (context) => const MainScreen(),
      },
    );
  }

  ThemeData _themeFrom(
    ColorScheme colorScheme, {
    required Color scaffold,
    required Color bar,
    required Color field,
  }) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffold,
      appBarTheme: AppBarTheme(
        backgroundColor: bar,
        elevation: 0,
        centerTitle: false,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: bar,
        indicatorColor: colorScheme.primaryContainer,
        labelTextStyle: WidgetStateProperty.all(
          const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: field,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
      snackBarTheme:
          const SnackBarThemeData(behavior: SnackBarBehavior.floating),
    );
  }
}
