import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/app_config.dart';
import '../core/update_service.dart';
import '../screens/update_download_screen.dart';
import 'sonabits_logo.dart';

/// Bottom sheet update. Kalau `mandatory`, sheet tidak bisa ditutup/di-drag.
Future<void> showUpdateSheet(BuildContext context, AppUpdateInfo info) async {
  if (!info.updateAvailable) return;

  await showModalBottomSheet<void>(
    context: context,
    isDismissible: !info.mandatory,
    enableDrag: !info.mandatory,
    isScrollControlled: true,
    showDragHandle: true,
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
    setState(() => _opening = true);
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => UpdateDownloadScreen(info: widget.info),
      ),
    );
    if (mounted) setState(() => _opening = false);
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
    final changelog = info.changelog.take(8).toList();

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 4, 22, 16),
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: const Duration(milliseconds: 320),
          curve: Curves.easeOutCubic,
          builder: (context, value, child) => Opacity(
            opacity: value,
            child: Transform.translate(
              offset: Offset(0, (1 - value) * 18),
              child: child,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const SonabitsLogo(size: 56, inContainer: true),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Versi ${info.versionName ?? ''} siap dipasang',
                          style: theme.textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'Sonabits ${AppConfig.versionName} → '
                          '${info.versionName ?? 'baru'}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (info.mandatory)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.errorContainer,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'WAJIB',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.8,
                          color: theme.colorScheme.onErrorContainer,
                        ),
                      ),
                    ),
                ],
              ),
              if (changelog.isNotEmpty) ...[
                const SizedBox(height: 20),
                Text(
                  'Yang baru',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    letterSpacing: 0.4,
                  ),
                ),
                const SizedBox(height: 8),
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: MediaQuery.of(context).size.height * 0.34,
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: changelog
                          .map(
                            (line) => Padding(
                              padding: const EdgeInsets.only(bottom: 9),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 6),
                                    child: Icon(
                                      Icons.circle,
                                      size: 5,
                                      color: theme.colorScheme.primary,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      line,
                                      style: theme.textTheme.bodyMedium
                                          ?.copyWith(height: 1.35),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 16),
              Row(
                children: [
                  if (info.sizeLabel.isNotEmpty)
                    _metaChip(theme, Icons.sd_storage_outlined, info.sizeLabel),
                  if (info.sha256 != null && info.sha256!.length >= 8) ...[
                    const SizedBox(width: 8),
                    _metaChip(
                      theme,
                      Icons.verified_outlined,
                      info.sha256!.substring(0, 8),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 18),
              FilledButton.icon(
                onPressed: _opening ? null : _openDownload,
                icon: _opening
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.download_rounded),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  textStyle: const TextStyle(
                      fontWeight: FontWeight.w700, fontSize: 15),
                ),
                label: const Text('Update sekarang'),
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (!info.mandatory)
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Nanti'),
                    ),
                  if (!info.mandatory) const SizedBox(width: 6),
                  TextButton(
                    onPressed: _openInBrowser,
                    child: const Text('Buka di browser'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _metaChip(ThemeData theme, IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: theme.colorScheme.onSurfaceVariant),
          const SizedBox(width: 6),
          Text(
            text,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
