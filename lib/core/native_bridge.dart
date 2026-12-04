import 'package:flutter/services.dart';

/// Jembatan ke kode native Android (MainActivity.kt).
class NativeBridge {
  static const MethodChannel _channel = MethodChannel('sonabits/native');

  static Future<bool> notificationsEnabled() async {
    try {
      return await _channel.invokeMethod<bool>('notificationsEnabled') ?? true;
    } catch (_) {
      return true;
    }
  }

  /// Minta izin notifikasi (Android 13+). Return true kalau sudah diizinkan.
  static Future<bool> requestNotificationPermission() async {
    try {
      return await _channel
              .invokeMethod<bool>('requestNotificationPermission') ??
          true;
    } catch (_) {
      return true;
    }
  }

  static Future<bool> canInstallPackages() async {
    try {
      return await _channel.invokeMethod<bool>('canInstallPackages') ?? true;
    } catch (_) {
      return true;
    }
  }

  /// Status notifikasi: permission, enabled, channelImportance, sdkInt.
  static Future<Map<String, dynamic>?> notificationStatus() async {
    try {
      final result = await _channel.invokeMethod<Map<Object?, Object?>>(
        'notificationStatus',
      );
      if (result == null) return null;
      return result.map((key, value) => MapEntry('$key', value));
    } catch (_) {
      return null;
    }
  }

  static Future<void> openNotificationSettings() async {
    try {
      await _channel.invokeMethod('openNotificationSettings');
    } catch (_) {}
  }

  /// Hasil: "ok" | "blocked" | "error:<pesan>"
  static Future<String> showTestNotification() async {
    try {
      return await _channel.invokeMethod<String>('showTestNotification') ??
          'error:tidak ada respons';
    } catch (e) {
      return 'error:$e';
    }
  }

  static Future<void> openInstallSettings() async {
    try {
      await _channel.invokeMethod('openInstallSettings');
    } catch (_) {}
  }

  /// Hasil: "ok" | "permission_required" | "no_bridge" | "error:<pesan>"
  static Future<String> installApk(String path) async {
    try {
      final result = await _channel.invokeMethod<String>('installApk', {
        'path': path,
      });
      return result ?? 'error:tidak ada respons';
    } on MissingPluginException {
      return 'no_bridge';
    } on PlatformException catch (e) {
      return 'error:${e.message ?? e.code}';
    } catch (e) {
      return 'error:$e';
    }
  }
}
