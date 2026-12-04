import 'package:flutter/foundation.dart';

import 'api_client.dart';
import 'app_config.dart';

class AppUpdateInfo {
  final bool updateAvailable;
  final bool mandatory;
  final String? versionName;
  final int? versionCode;
  final int? sizeBytes;
  final String? sha256;
  final String? downloadUrl;
  final List<String> changelog;

  const AppUpdateInfo({
    required this.updateAvailable,
    required this.mandatory,
    this.versionName,
    this.versionCode,
    this.sizeBytes,
    this.sha256,
    this.downloadUrl,
    this.changelog = const [],
  });

  String get sizeLabel {
    final bytes = sizeBytes;
    if (bytes == null || bytes <= 0) return '';
    final mb = bytes / (1024 * 1024);
    return '${mb.toStringAsFixed(1)} MB';
  }
}

class UpdateService {
  const UpdateService._();

  static Future<AppUpdateInfo?> check() async {
    try {
      final res = await ApiClient.instance.get(
        '/api/v1/app/update',
        query: {
          'platform': 'android',
          'version_code': AppConfig.versionCode,
        },
      );
      final latest = res['latest'];
      if (latest is! Map) {
        return const AppUpdateInfo(updateAvailable: false, mandatory: false);
      }
      final info = AppUpdateInfo(
        updateAvailable: res['update_available'] == true,
        mandatory: res['mandatory'] == true,
        versionName: latest['version_name'] as String?,
        versionCode: (latest['version_code'] as num?)?.toInt(),
        sizeBytes: (latest['size_bytes'] as num?)?.toInt(),
        sha256: latest['sha256'] as String?,
        downloadUrl: latest['download_url'] as String?,
        changelog: (latest['changelog'] is List)
            ? (latest['changelog'] as List).map((e) => '$e').toList()
            : const [],
      );
      return info;
    } catch (e) {
      debugPrint('update check failed: $e');
      return null;
    }
  }
}
