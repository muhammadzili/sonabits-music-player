/// Konfigurasi global aplikasi.
///
/// `API_BASE_URL` bisa dioverride saat build:
/// `flutter build apk --dart-define=API_BASE_URL=https://staging.music.lubu.biz.id`
class AppConfig {
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://music.lubu.biz.id',
  );

  /// Harus selalu sama dengan `version:` di pubspec.yaml.
  static const String versionName = String.fromEnvironment(
    'APP_VERSION_NAME',
    defaultValue: '1.0.18',
  );
  static const int versionCode = int.fromEnvironment(
    'APP_VERSION_CODE',
    defaultValue: 19,
  );

  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 45);
}
