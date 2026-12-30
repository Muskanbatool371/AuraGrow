import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../../core/routes.dart';
import '../../../services/auth_service.dart';
import '../../../shared_widgets/aura_text_field.dart';
import '../../../shared_widgets/auth_header.dart';

const _green = Color(0xFF223929);
const _bold = TextStyle(fontSize: 18, fontWeight: FontWeight.w600);

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _authService = AuthService();
  bool _loading = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _message(String text) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

  Future<void> _run(Future<void> Function() action) async {
    FocusScope.of(context).unfocus();
    setState(() => _loading = true);
    try {
      await action();
    } on FirebaseAuthException catch (e) {
      if (mounted) {
        _message(switch (e.code) {
          'invalid-credential' => 'Wrong email or password',
          'too-many-requests' => 'Too many attempts, try later',
          'network-request-failed' => 'Check your internet connection',
          _ => 'Login failed (${e.code})',
        });
      }
    } catch (e) {
      debugPrint('Login error: $e');
      if (mounted) _message('Something went wrong, try again');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _openDashboard() {
    if (!mounted) return;
    Navigator.pushNamedAndRemoveUntil(
        context, Routes.dashboard, (route) => false);
  }

  void _logIn() {
    if (!_formKey.currentState!.validate()) return;
    _run(() async {
      await _authService.logIn(_email.text.trim(), _password.text);
      _openDashboard();
    });
  }

  void _googleLogIn() {
    _run(() async {
      if (await _authService.signInWithGoogle()) _openDashboard();
    });
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: 'Welcome back',
      subtitle: 'Continue your practice.',
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AuraTextField(
              label: 'Email',
              hint: 'you@example.com',
              controller: _email,
              validator: (v) =>
              (v ?? '').contains('@') ? null : 'Enter a valid email',
            ),
            const SizedBox(height: 16),
            AuraTextField(
              label: 'Password',
              hint: 'Your password',
              controller: _password,
              isPassword: true,
              validator: (v) =>
              (v ?? '').isEmpty ? 'Enter your password' : null,
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                style: TextButton.styleFrom(foregroundColor: _green),
                onPressed: _loading
                    ? null
                    : () => Navigator.pushNamed(context, Routes.forgot),
                child: const Text(
                  'Forgot password?',
                  style: TextStyle(decoration: TextDecoration.underline),
                ),
              ),
            ),
            const SizedBox(height: 40),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: _green,
                foregroundColor: const Color(0xFFF3F4EE),
                minimumSize: const Size.fromHeight(54),
              ),
              onPressed: _loading ? null : _logIn,
              child: _loading
                  ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
                  : const Text('Log In', style: _bold),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text('or', textAlign: TextAlign.center),
            ),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: _green,
                side: const BorderSide(color: _green, width: 2),
                minimumSize: const Size.fromHeight(54),
              ),
              onPressed: _loading ? null : _googleLogIn,
              icon: Padding(
                padding: const EdgeInsets.only(right: 10),
                child: SizedBox(
                  width: 32,
                  height: 32,
                  child: ClipOval(
                    child: Transform.scale(
                      scale: 1.25,
                      child: Image.asset('assets/images/google.png'),
                    ),
                  ),
                ),
              ),
              label: const Text('Continue with Google', style: _bold),
            ),
            const SizedBox(height: 8),
            Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                const Text('New here?'),
                TextButton(
                  style: TextButton.styleFrom(foregroundColor: _green),
                  onPressed: () => Navigator.pushReplacementNamed(
                      context, Routes.signup),
                  child: const Text(
                    'Create account',
                    style: TextStyle(decoration: TextDecoration.underline),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}