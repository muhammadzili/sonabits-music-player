import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/app_config.dart';
import '../core/update_service.dart';
import '../screens/update_download_screen.dart';

/// Bottom sheet update. Kalau `mandatory`, sheet tidak bisa ditutup/di-drag.
Future<void> showUpdateSheet(BuildContext context, AppUpdateInfo info) async {
  if (!info.updateAvailable) return;

  await showModalBottomSheet<void>(
    context: context,
    isDismissible: !info.mandatory,
    enableDrag: !info.mandatory,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) => PopScope(
      canPop: !info.mandatory,
      child: _UpdateSheet(info: info),
    ),
  );
}

class _UpdateSheet extends StatefulWidget {
  final AppUpdateInfo info;
  const _UpdateSheet({required this.info});

  @override
  State<_UpdateSheet> createState() => _UpdateSheetState();
}

class _UpdateSheetState extends State<_UpdateSheet> {
  bool _opening = false;

  Future<void> _openDownload() async {
    if (_opening) return;
    _opening = true;
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => UpdateDownloadScreen(info: widget.info),
      ),
    );
    _opening = false;
  }

  Future<void> _openInBrowser() async {
    final url = widget.info.downloadUrl;
    if (url == null || url.isEmpty) return;
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final info = widget.info;
    final changelog = info.changelog.take(6).toList();

    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF181818),
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
        border: Border(top: BorderSide(color: Color(0xFF2A2A2A))),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 12, 22, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 46,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      'S',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF07210F),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Update ${info.versionName ?? ''}',
                          style: theme.textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          info.mandatory
                              ? 'Wajib diperbarui · ${AppConfig.versionName} → ${info.versionName ?? ''}'
                              : 'Versi baru tersedia',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: info.mandatory
                                ? theme.colorScheme.error
                                : theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (changelog.isNotEmpty) ...[
                const SizedBox(height: 20),
                ...changelog.map(
                  (line) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 7, right: 10),
                          child: Icon(Icons.circle, size: 6),
                        ),
                        Expanded(
                          child: Text(line, style: theme.textTheme.bodyMedium),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 14),
              Row(
                children: [
                  if (info.sizeLabel.isNotEmpty)
                    Text(info.sizeLabel, style: theme.textTheme.bodySmall),
                  if (info.sha256 != null && info.sha256!.length >= 8) ...[
                    const SizedBox(width: 8),
                    Text('· ${info.sha256!.substring(0, 8)}',
                        style: theme.textTheme.bodySmall),
                  ],
                ],
              ),
              const SizedBox(height: 18),
              FilledButton.icon(
                onPressed: _openDownload,
                icon: const Icon(Icons.download_rounded),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 15),
                ),
                label: const Text('Update sekarang'),
              ),
              if (!info.mandatory)
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Nanti'),
                ),
              TextButton(
                onPressed: _openInBrowser,
                child: const Text('Buka halaman unduh di browser'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
