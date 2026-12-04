import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/app_config.dart';
import '../core/native_bridge.dart';
import '../core/update_service.dart';

/// Halaman unduh update di dalam app: progres, verifikasi sha256, lalu
/// langsung membuka installer Android (tanpa browser).
class UpdateDownloadScreen extends StatefulWidget {
  final AppUpdateInfo info;

  const UpdateDownloadScreen({super.key, required this.info});

  @override
  State<UpdateDownloadScreen> createState() => _UpdateDownloadScreenState();
}

enum _Stage { downloading, verifying, ready, installing }

class _UpdateDownloadScreenState extends State<UpdateDownloadScreen> {
  final CancelToken _cancelToken = CancelToken();
  _Stage _stage = _Stage.downloading;
  int _received = 0;
  int _total = 0;
  String? _error;
  String? _filePath;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _download());
  }

  @override
  void dispose() {
    if (!_cancelToken.isCancelled) _cancelToken.cancel('closed');
    super.dispose();
  }

  double get _progress {
    if (_total > 0) return (_received / _total).clamp(0.0, 1.0);
    final expected = widget.info.sizeBytes ?? 0;
    if (expected > 0) return (_received / expected).clamp(0.0, 1.0);
    return 0;
  }

  String _mb(int bytes) => '${(bytes / 1048576).toStringAsFixed(1)} MB';

  Future<void> _download() async {
    final url = widget.info.downloadUrl;
    if (url == null || url.isEmpty) {
      setState(() => _error = 'URL unduhan tidak tersedia.');
      return;
    }

    setState(() {
      _error = null;
      _stage = _Stage.downloading;
      _received = 0;
      _total = widget.info.sizeBytes ?? 0;
    });

    try {
      final dir = await getTemporaryDirectory();
      final name = 'sonabits-${widget.info.versionName ?? 'update'}.apk';
      final file = File('${dir.path}/$name');
      if (await file.exists()) await file.delete();

      final dio = Dio(BaseOptions(
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(minutes: 5),
      ));

      await dio.download(
        url,
        file.path,
        cancelToken: _cancelToken,
        onReceiveProgress: (received, total) {
          if (!mounted) return;
          setState(() {
            _received = received;
            if (total > 0) _total = total;
          });
        },
      );

      if (!mounted) return;
      setState(() => _stage = _Stage.verifying);

      final expected = widget.info.sha256;
      if (expected != null && expected.isNotEmpty) {
        final digest = await sha256.bind(file.openRead()).first;
        if (digest.toString().toLowerCase() != expected.toLowerCase()) {
          await file.delete();
          if (!mounted) return;
          setState(() {
            _stage = _Stage.downloading;
            _error = 'File unduhan rusak (sha256 tidak cocok). Coba lagi.';
          });
          return;
        }
      }

      if (!mounted) return;
      setState(() {
        _filePath = file.path;
        _stage = _Stage.ready;
      });
    } on DioException catch (e) {
      if (!mounted) return;
      if (CancelToken.isCancel(e)) return;
      setState(() {
        _stage = _Stage.downloading;
        _error = e.type == DioExceptionType.connectionTimeout ||
                e.type == DioExceptionType.receiveTimeout
            ? 'Koneksi lambat. Coba lagi.'
            : 'Unduhan gagal: ${e.message ?? e.type.name}';
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _stage = _Stage.downloading;
        _error = 'Unduhan gagal: $e';
      });
    }
  }

  Future<void> _install() async {
    final path = _filePath;
    if (path == null) return;
    setState(() => _stage = _Stage.installing);
    final result = await NativeBridge.installApk(path);
    if (!mounted) return;
    setState(() => _stage = _Stage.ready);

    if (result == 'permission_required') {
      await _askInstallPermission();
    } else if (result == 'no_bridge') {
      await _askManualDownload();
    } else if (result.startsWith('error')) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result.replaceFirst('error:', ''))),
      );
    }
  }

  /// Fallback kalau channel native tidak tersedia (mis. versi lama).
  Future<void> _askManualDownload() async {
    final url = widget.info.downloadUrl;
    final open = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Pasang manual'),
        content: const Text(
          'Pemasangan otomatis tidak tersedia di versi aplikasi ini. '
          'Unduh APK-nya lewat browser, lalu pasang seperti biasa.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Tutup'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Buka browser'),
          ),
        ],
      ),
    );
    if (open == true && url != null && url.isNotEmpty) {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _askInstallPermission() async {
    final open = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Izinkan pemasangan'),
        content: const Text(
          'Sonabits butuh izin "Instal aplikasi tidak dikenal" untuk memasang '
          'update. Aktifkan izinnya, lalu kembali dan tekan Pasang.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Buka pengaturan'),
          ),
        ],
      ),
    );
    if (open == true) await NativeBridge.openInstallSettings();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final version = widget.info.versionName ?? '';

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF121212),
        title: Text('Update $version'),
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Spacer(flex: 2),
            Center(
              child: Container(
                width: 92,
                height: 92,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  borderRadius: BorderRadius.circular(24),
                ),
                alignment: Alignment.center,
                child: const Text(
                  'S',
                  style: TextStyle(
                    fontSize: 44,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF07210F),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 26),
            Text(
              _stage == _Stage.ready || _stage == _Stage.installing
                  ? 'Siap dipasang'
                  : 'Mengunduh update',
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            Text(
              'Sonabits ${AppConfig.versionName} → $version',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 30),
            if (_error != null)
              _buildError(theme)
            else if (_stage == _Stage.ready || _stage == _Stage.installing)
              _buildReady(theme)
            else
              _buildProgress(theme),
            const Spacer(flex: 3),
            if (_error != null)
              FilledButton(
                onPressed: _download,
                child: const Text('Coba lagi'),
              ),
            if (_stage == _Stage.downloading && _error == null)
              TextButton(
                onPressed: () {
                  _cancelToken.cancel('user');
                  Navigator.of(context).maybePop();
                },
                child: const Text('Batal'),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgress(ThemeData theme) {
    final percent = (_progress * 100).toStringAsFixed(0);
    final sizeText =
        _total > 0 ? '${_mb(_received)} / ${_mb(_total)}' : _mb(_received);

    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            value: _total > 0 ? _progress : null,
            minHeight: 8,
            backgroundColor: theme.colorScheme.surfaceContainerHighest,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(sizeText, style: theme.textTheme.bodySmall),
            Text('$percent%',
                style: theme.textTheme.bodySmall
                    ?.copyWith(fontWeight: FontWeight.w600)),
          ],
        ),
        const SizedBox(height: 18),
        Text(
          _stage == _Stage.verifying
              ? 'Memeriksa sha256…'
              : 'Jangan tutup halaman ini.',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall
              ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }

  Widget _buildReady(ThemeData theme) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.verified_rounded,
                size: 18, color: theme.colorScheme.primary),
            const SizedBox(width: 8),
            Text(
              widget.info.sha256 != null
                  ? 'File terverifikasi (sha256)'
                  : 'Unduhan selesai',
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
        const SizedBox(height: 20),
        FilledButton.icon(
          onPressed: _stage == _Stage.installing ? null : _install,
          icon: _stage == _Stage.installing
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.system_update_alt_rounded),
          label: const Text('Pasang sekarang'),
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            textStyle:
                const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Android akan menampilkan konfirmasi pemasangan.',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall
              ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }

  Widget _buildError(ThemeData theme) {
    return Column(
      children: [
        Icon(Icons.error_outline_rounded,
            size: 28, color: theme.colorScheme.error),
        const SizedBox(height: 10),
        Text(
          _error!,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium
              ?.copyWith(color: theme.colorScheme.error),
        ),
      ],
    );
  }
}
