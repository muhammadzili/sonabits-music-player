import 'package:flutter/foundation.dart';

import 'api_client.dart';
import 'api_exception.dart';
import 'token_store.dart';

/// Menyimpan state login + user yang sedang aktif.
class AuthService extends ChangeNotifier {
  AuthService() {
    ApiClient.instance.onSessionExpired = _handleSessionExpired;
  }

  Map<String, dynamic>? _user;
  bool _bootstrapped = false;

  Map<String, dynamic>? get user => _user;
  bool get isLoggedIn => _user != null;
  bool get isBootstrapped => _bootstrapped;

  String get userId => (_user?['id'] as String?) ?? '';
  String get username =>
      (_user?['username'] as String?)?.trim().isNotEmpty == true
          ? _user!['username'] as String
          : 'Sobat Sona';
  String get email => (_user?['email'] as String?) ?? '';

  Future<void> bootstrap() async {
    await TokenStore.instance.load();
    _user = TokenStore.instance.cachedUser;

    if (_user != null) {
      // Validasi ringan; kalau offline tetap pakai cache.
      try {
        final res = await ApiClient.instance.get('/api/v1/me');
        final fresh = res['user'];
        if (fresh is Map) {
          _user = Map<String, dynamic>.from(fresh);
          await TokenStore.instance.saveUser(_user!);
        }
      } on ApiException catch (e) {
        if (e.statusCode == 401) {
          _user = null;
          await TokenStore.instance.clear();
        }
      } catch (_) {
        // offline: biarkan sesi cache
      }
    }

    _bootstrapped = true;
    notifyListeners();
  }

  Future<void> login(String email, String password) async {
    final res = await ApiClient.instance.post(
      '/api/v1/auth/login',
      data: {'email': email.trim().toLowerCase(), 'password': password},
    );
    await _applyAuthResponse(res);
  }

  Future<void> register(String email, String password, String username) async {
    final res = await ApiClient.instance.post(
      '/api/v1/auth/register',
      data: {
        'email': email.trim().toLowerCase(),
        'password': password,
        'username': username.trim(),
      },
    );
    await _applyAuthResponse(res);
  }

  Future<void> _applyAuthResponse(Map<String, dynamic> res) async {
    final access = res['access_token'] as String?;
    final refresh = res['refresh_token'] as String?;
    final user = res['user'];
    if (access == null || refresh == null || user is! Map) {
      throw ApiException('Respons login tidak valid.');
    }
    _user = Map<String, dynamic>.from(user);
    await TokenStore.instance
        .save(access: access, refresh: refresh, user: _user);
    notifyListeners();
  }

  Future<void> logout() async {
    final refresh = TokenStore.instance.refreshToken;
    if (refresh != null) {
      try {
        await ApiClient.instance
            .post('/api/v1/auth/logout', data: {'refresh_token': refresh});
      } catch (_) {
        // tetap logout lokal walau jaringan gagal
      }
    }
    await _clearLocal();
  }

  Future<void> updateUsername(String username) async {
    final res = await ApiClient.instance
        .patch('/api/v1/me', data: {'username': username});
    final fresh = res['user'];
    if (fresh is Map) {
      _user = Map<String, dynamic>.from(fresh);
      await TokenStore.instance.saveUser(_user!);
      notifyListeners();
    }
  }

  Future<void> changePassword(
      String currentPassword, String newPassword) async {
    await ApiClient.instance.post('/api/v1/me/password', data: {
      'current_password': currentPassword,
      'new_password': newPassword,
    });
    // Backend mencabut semua refresh token; paksa login ulang.
    await _clearLocal();
  }

  Future<void> _clearLocal() async {
    _user = null;
    await TokenStore.instance.clear();
    notifyListeners();
  }

  void _handleSessionExpired() {
    if (_user == null) return;
    _user = null;
    TokenStore.instance.clear();
    notifyListeners();
  }
}
