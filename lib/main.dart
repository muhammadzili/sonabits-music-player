import 'package:audio_service/audio_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/auth_service.dart';
import 'providers/download_provider.dart';
import 'providers/playlist_provider.dart';
import 'providers/song_provider.dart';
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

  runApp(
    MultiProvider(
      providers: [
        Provider<MyAudioHandler>.value(value: _audioHandler),
        ChangeNotifierProvider<AuthService>.value(value: auth),
        ChangeNotifierProvider(create: (_) => SongProvider(_audioHandler)),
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
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF1DB954),
      brightness: Brightness.dark,
      surface: const Color(0xFF181818),
    );

    final theme = ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: const Color(0xFF121212),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF121212),
        elevation: 0,
        centerTitle: false,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: const Color(0xFF121212),
        indicatorColor: colorScheme.primaryContainer,
        labelTextStyle: WidgetStateProperty.all(
          const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF222222),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
      snackBarTheme:
          const SnackBarThemeData(behavior: SnackBarBehavior.floating),
    );

    return MaterialApp(
      title: 'Sonabits',
      theme: theme,
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/auth': (context) => const AuthScreen(),
        '/main': (context) => const MainScreen(),
      },
    );
  }
}
