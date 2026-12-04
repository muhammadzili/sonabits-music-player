import 'package:flutter/material.dart';

import '../core/app_config.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  void _showLicenseDialog(BuildContext context) {
    const licenseText = '''
MIT License

Copyright (c) 2025 Muhammad Zili

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
''';

    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Lisensi MIT'),
        content: const SingleChildScrollView(
          child: Text(
            licenseText,
            style: TextStyle(fontFamily: 'monospace', fontSize: 12),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Tentang Aplikasi')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/icon/sona.png',
                    width: 80,
                    height: 80,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Sonabits',
                    style: theme.textTheme.displaySmall
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Versi ${AppConfig.versionName} (${AppConfig.versionCode})',
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 24),
                  Text('Dibuat oleh:', style: theme.textTheme.bodyMedium),
                  const SizedBox(height: 4),
                  Text(
                    'Muhammad Zili',
                    style: theme.textTheme.titleLarge
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
            FilledButton.icon(
              icon: const Icon(Icons.info_outline_rounded),
              label: const Text('Tentang Sonabits'),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
              ),
              onPressed: () => showDialog<void>(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Sonabits'),
                  content: Text(
                    'Sonabits ${AppConfig.versionName}\n\n'
                    'Aplikasi streaming musik milik Muhammad Zili.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(ctx).pop(),
                      child: const Text('Tutup'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => _showLicenseDialog(context),
              child: const Text('Lihat Lisensi'),
            ),
          ],
        ),
      ),
    );
  }
}
