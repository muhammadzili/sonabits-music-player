import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';

import 'api_exception.dart';
import 'app_config.dart';
import 'token_store.dart';

/// Satu-satunya pintu keluar ke server aplikasi.
class ApiClient {
  ApiClient._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.apiBaseUrl,
        connectTimeout: AppConfig.connectTimeout,
        receiveTimeout: AppConfig.receiveTimeout,
        headers: const {'Accept': 'application/json'},
        validateStatus: (status) => status != null && status < 400,
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = TokenStore.instance.accessToken;
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
      ),
    );
  }

  static final ApiClient instance = ApiClient._internal();

  late final Dio _dio;
  Future<bool>? _refreshInFlight;

  /// Dipanggil saat refresh token sudah tidak bisa dipakai lagi.
  void Function()? onSessionExpired;

  Future<Map<String, dynamic>> get(String path,
          {Map<String, dynamic>? query}) =>
      _send(() => _dio.get(path, queryParameters: query));

  Future<Map<String, dynamic>> post(String path,
          {Object? data, Map<String, dynamic>? query}) =>
      _send(() => _dio.post(path, data: data, queryParameters: query));

  Future<Map<String, dynamic>> patch(String path, {Object? data}) =>
      _send(() => _dio.patch(path, data: data));

  Future<Map<String, dynamic>> delete(String path) =>
      _send(() => _dio.delete(path));

  /// Unduh file absolut (audio/cover) ke disk, tanpa header auth karena
  /// URL-nya sudah bertanda tangan & berumur pendek.
  Future<void> downloadToFile(
    String url,
    String savePath, {
    ProgressCallback? onProgress,
    CancelToken? cancelToken,
  }) async {
    final dio = Dio(
      BaseOptions(
        connectTimeout: AppConfig.connectTimeout,
        receiveTimeout: const Duration(minutes: 10),
        validateStatus: (status) => status != null && status < 400,
      ),
    );
    try {
      await dio.download(url, savePath,
          onReceiveProgress: onProgress, cancelToken: cancelToken);
    } on DioException catch (e) {
      throw ApiException(_networkMessage(e),
          statusCode: e.response?.statusCode);
    }
  }

  Future<Map<String, dynamic>> _send(Future<Response> Function() run) async {
    try {
      final res = await run();
      return _asMap(res.data);
    } on DioException catch (e) {
      final path = e.requestOptions.path;
      final canRetry =
          e.response?.statusCode == 401 && !path.contains('/auth/');
      if (canRetry) {
        if (await _refreshSession()) {
          try {
            final res = await run();
            return _asMap(res.data);
          } on DioException catch (retryError) {
            throw _mapError(retryError);
          }
        }
        onSessionExpired?.call();
        throw ApiException('Sesi berakhir. Silakan login ulang.',
            statusCode: 401);
      }
      throw _mapError(e);
    }
  }

  Future<bool> _refreshSession() {
    final inFlight = _refreshInFlight;
    if (inFlight != null) {
      return inFlight;
    }
    final future = _doRefresh();
    _refreshInFlight = future;
    future.whenComplete(() {
      if (identical(_refreshInFlight, future)) {
        _refreshInFlight = null;
      }
    });
    return future;
  }

  Future<bool> _doRefresh() async {
    final refresh = TokenStore.instance.refreshToken;
    if (refresh == null || refresh.isEmpty) {
      return false;
    }
    try {
      final res = await _dio.post(
        '/api/v1/auth/refresh',
        data: {'refresh_token': refresh},
        options: Options(headers: {'Authorization': null}),
      );
      final map = _asMap(res.data);
      final access = map['access_token'] as String?;
      final newRefresh = map['refresh_token'] as String?;
      if (access == null || newRefresh == null) {
        return false;
      }
      await TokenStore.instance.save(
        access: access,
        refresh: newRefresh,
        user:
            map['user'] is Map ? Map<String, dynamic>.from(map['user']) : null,
      );
      return true;
    } catch (_) {
      return false;
    }
  }

  Map<String, dynamic> _asMap(dynamic data) {
    if (data is Map) {
      return Map<String, dynamic>.from(data);
    }
    if (data is String && data.isNotEmpty) {
      try {
        final decoded = jsonDecode(data);
        if (decoded is Map) {
          return Map<String, dynamic>.from(decoded);
        }
      } catch (_) {
        // jatuh ke bawah
      }
    }
    return <String, dynamic>{};
  }

  ApiException _mapError(DioException e) {
    final status = e.response?.statusCode;
    final data = e.response?.data;
    if (data is Map && data['error'] is Map) {
      final err = data['error'] as Map;
      final message = err['message'];
      final code = err['code'];
      if (message is String && message.isNotEmpty) {
        return ApiException(message,
            statusCode: status, code: code is String ? code : null);
      }
    }
    return ApiException(_networkMessage(e), statusCode: status);
  }

  String _networkMessage(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Koneksi lambat atau timeout. Coba lagi.';
      case DioExceptionType.connectionError:
        return 'Tidak bisa terhubung ke server Sonabits.';
      case DioExceptionType.cancel:
        return 'Permintaan dibatalkan.';
      default:
        break;
    }
    final status = e.response?.statusCode;
    if (status == 429) {
      return 'Terlalu banyak permintaan. Tunggu sebentar ya.';
    }
    if (status != null && status >= 500) {
      return 'Server sedang bermasalah. Coba lagi nanti.';
    }
    if (status == 404) {
      return 'Data tidak ditemukan.';
    }
    return 'Terjadi kesalahan. Coba lagi.';
  }
}
