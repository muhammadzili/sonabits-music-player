import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/api_exception.dart';
import '../core/auth_service.dart';
import '../widgets/fade_slide_in.dart';
import '../widgets/sonabits_logo.dart';

const _privacyText = '''
Sonabits menyimpan email, username, hash password (Argon2id), dan playlist milikmu.
Password asli tidak pernah disimpan. Token login disimpan terenkripsi di perangkat.

Lagu di-stream dari server Sonabits; riwayat pemutaran hanya disimpan di perangkat.
Data tidak dijual atau dibagikan ke pihak ketiga.

Untuk menghapus akun, hubungi operator Sonabits.
''';

const _termsText = '''
Sonabits adalah pemutar musik pribadi. Gunakan hanya untuk konten yang kamu berhak akses.

Dilarang menyebarluaskan ulang lagu, menjual akses, atau memakai layanan untuk aktivitas ilegal.
Musik tetap milik artis dan label masing-masing.

Layanan disediakan apa adanya; fitur bisa berubah tanpa pemberitahuan.
''';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _isLogin = true;
  bool _isLoading = false;
  bool _obscure = true;

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _usernameController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _usernameController.dispose();
    super.dispose();
  }

  void _showPolicy(String title, String body) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: SingleChildScrollView(child: Text(body)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  String? _passwordError(String? value) {
    if (value == null || value.length < 8) {
      return 'Password minimal 8 karakter';
    }
    if (!value.contains(RegExp(r'[A-Za-z]')) ||
        !value.contains(RegExp(r'[0-9]'))) {
      return 'Password harus ada huruf dan angka';
    }
    return null;
  }

  Future<void> _submit() async {
    if (_isLoading || !_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    final auth = context.read<AuthService>();
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    try {
      if (_isLogin) {
        await auth.login(email, password);
      } else {
        await auth.register(email, password, _usernameController.text.trim());
      }
      if (!mounted) return;
      Navigator.of(context).pushReplacementNamed('/main');
    } on ApiException catch (e) {
      _showError(e.message);
    } catch (e) {
      _showError('Terjadi kesalahan. Coba lagi.');
      debugPrint('auth error: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = theme.colorScheme.primary;

    return Scaffold(
      body: Stack(
        children: [
          // Background: gradient + dua glow aksen, biar tidak flat.
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    theme.scaffoldBackgroundColor,
                    theme.colorScheme.surfaceContainerHighest
                        .withValues(alpha: 0.35),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: -110,
            right: -70,
            child: _glow(accent.withValues(alpha: 0.22), 260),
          ),
          Positioned(
            bottom: -130,
            left: -80,
            child: _glow(accent.withValues(alpha: 0.12), 300),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 460),
                  child: FadeSlideIn(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SonabitsLogo(size: 52, inContainer: true),
                        const SizedBox(height: 18),
                        Text(
                          _isLogin ? 'Selamat Datang Kembali' : 'Buat Akun Baru',
                          style: theme.textTheme.headlineSmall
                              ?.copyWith(fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _isLogin
                              ? 'Masuk untuk lanjut mendengarkan'
                              : 'Daftar sekali, langsung dengerin',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 26),
                        _modeSwitcher(theme),
                        const SizedBox(height: 22),
                        Form(
                          key: _formKey,
                          child: AnimatedSize(
                            duration: const Duration(milliseconds: 250),
                            curve: Curves.easeOutCubic,
                            child: Column(
                              children: [
                                if (!_isLogin)
                                  TextFormField(
                                    controller: _usernameController,
                                    textInputAction: TextInputAction.next,
                                    maxLength: 24,
                                    decoration: const InputDecoration(
                                      labelText: 'Username',
                                      prefixIcon:
                                          Icon(Icons.person_outline_rounded),
                                      counterText: '',
                                    ),
                                    validator: (value) {
                                      final v = value?.trim() ?? '';
                                      if (v.length < 3) {
                                        return 'Username minimal 3 karakter';
                                      }
                                      if (!RegExp(r'^[A-Za-z0-9_]+$')
                                          .hasMatch(v)) {
                                        return 'Hanya huruf, angka, underscore';
                                      }
                                      return null;
                                    },
                                  ),
                                if (!_isLogin) const SizedBox(height: 12),
                                TextFormField(
                                  controller: _emailController,
                                  keyboardType: TextInputType.emailAddress,
                                  textInputAction: TextInputAction.next,
                                  autocorrect: false,
                                  decoration: const InputDecoration(
                                    labelText: 'Email',
                                    prefixIcon: Icon(Icons.mail_outline_rounded),
                                  ),
                                  validator: (value) {
                                    final v = value?.trim() ?? '';
                                    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                                        .hasMatch(v)) {
                                      return 'Masukkan email yang valid';
                                    }
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 12),
                                TextFormField(
                                  controller: _passwordController,
                                  obscureText: _obscure,
                                  textInputAction: TextInputAction.done,
                                  onFieldSubmitted: (_) => _submit(),
                                  decoration: InputDecoration(
                                    labelText: 'Password',
                                    prefixIcon:
                                        const Icon(Icons.lock_outline_rounded),
                                    suffixIcon: IconButton(
                                      onPressed: () =>
                                          setState(() => _obscure = !_obscure),
                                      icon: Icon(_obscure
                                          ? Icons.visibility_outlined
                                          : Icons.visibility_off_outlined),
                                    ),
                                  ),
                                  validator: _passwordError,
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (!_isLogin) ...[
                          const SizedBox(height: 18),
                          RichText(
                            textAlign: TextAlign.center,
                            text: TextSpan(
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                              children: [
                                const TextSpan(
                                    text: 'Dengan mendaftar, saya setuju '),
                                TextSpan(
                                  text: 'Kebijakan Privasi',
                                  style: TextStyle(
                                    color: accent,
                                    decoration: TextDecoration.underline,
                                  ),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () => _showPolicy(
                                        'Kebijakan Privasi', _privacyText),
                                ),
                                const TextSpan(text: ' dan '),
                                TextSpan(
                                  text: 'Syarat & Ketentuan',
                                  style: TextStyle(
                                    color: accent,
                                    decoration: TextDecoration.underline,
                                  ),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () => _showPolicy(
                                        'Syarat & Ketentuan', _termsText),
                                ),
                                const TextSpan(text: '.'),
                              ],
                            ),
                          ),
                        ],
                        const SizedBox(height: 26),
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: FilledButton(
                            onPressed: _isLoading ? null : _submit,
                            style: FilledButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: _isLoading
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                        strokeWidth: 2),
                                  )
                                : Text(
                                    _isLogin ? 'Masuk' : 'Daftar',
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        TextButton(
                          onPressed: _isLoading
                              ? null
                              : () => setState(() => _isLogin = !_isLogin),
                          child: Text(
                            _isLogin
                                ? 'Belum punya akun? Daftar'
                                : 'Sudah punya akun? Masuk',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _glow(Color color, double size) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
        ),
      );

  Widget _modeSwitcher(ThemeData theme) {
    final accent = theme.colorScheme.primary;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          _modeButton(theme, 'Masuk', _isLogin, accent, () {
            if (!_isLogin) setState(() => _isLogin = true);
          }),
          _modeButton(theme, 'Daftar', !_isLogin, accent, () {
            if (_isLogin) setState(() => _isLogin = false);
          }),
        ],
      ),
    );
  }

  Widget _modeButton(
    ThemeData theme,
    String label,
    bool selected,
    Color accent,
    VoidCallback onTap,
  ) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: selected ? accent : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: selected
                  ? theme.colorScheme.onPrimary
                  : theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}
