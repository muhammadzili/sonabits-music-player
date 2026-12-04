import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Menyimpan access token & refresh token di Android Keystore
/// (EncryptedSharedPreferences), bukan di SharedPreferences biasa.
class TokenStore {
  TokenStore._();
  static final TokenStore instance = TokenStore._();

  static const FlutterSecureStorage _secure = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );

  static const String _kAccess = 'sb_access_token';
  static const String _kRefresh = 'sb_refresh_token';
  static const String _kUser = 'sb_user_cache';

  String? _access;
  String? _refresh;
  Map<String, dynamic>? _user;

  String? get accessToken => _access;
  String? get refreshToken => _refresh;
  Map<String, dynamic>? get cachedUser => _user;

  Future<void> load() async {
    try {
      _access = await _secure.read(key: _kAccess);
      _refresh = await _secure.read(key: _kRefresh);
    } catch (_) {
      _access = null;
      _refresh = null;
    }
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_kUser);
    if (raw != null) {
      try {
        _user = jsonDecode(raw) as Map<String, dynamic>;
      } catch (_) {
        _user = null;
      }
    }
  }

  Future<void> save({
    required String access,
    required String refresh,
    Map<String, dynamic>? user,
  }) async {
    _access = access;
    _refresh = refresh;
    await _secure.write(key: _kAccess, value: access);
    await _secure.write(key: _kRefresh, value: refresh);
    if (user != null) {
      await saveUser(user);
    }
  }

  Future<void> saveUser(Map<String, dynamic> user) async {
    _user = user;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kUser, jsonEncode(user));
  }

  Future<void> clear() async {
    _access = null;
    _refresh = null;
    _user = null;
    try {
      await _secure.delete(key: _kAccess);
      await _secure.delete(key: _kRefresh);
    } catch (_) {
      // ignore: token sudah tidak ada
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kUser);
  }
}
