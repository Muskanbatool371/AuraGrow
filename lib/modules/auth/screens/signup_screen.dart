import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../../core/routes.dart';
import '../../../services/auth_service.dart';
import '../../../shared_widgets/aura_text_field.dart';
import '../../../shared_widgets/auth_header.dart';

const _green = Color(0xFF223929);
const _bold = TextStyle(fontSize: 18, fontWeight: FontWeight.w600);

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  final _authService = AuthService();
  bool _loading = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _message(String text) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

  Future<void> _run(Future<bool> Function() action) async {
    FocusScope.of(context).unfocus();
    setState(() => _loading = true);
    try {
      final done = await action();
      if (done && mounted) {
        Navigator.pushNamedAndRemoveUntil(
            context, Routes.setup, (route) => false);
      }
    } on FirebaseAuthException catch (e) {
      if (mounted) {
        _message(switch (e.code) {
          'email-already-in-use' => 'This email is already registered',
          'weak-password' => 'Password is too weak',
          'network-request-failed' => 'Check your internet connection',
          _ => 'Sign up failed (${e.code})',
        });
      }
    } catch (e) {
      debugPrint('Sign up error: $e');
      if (mounted) _message('Something went wrong, try again');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _signUp() {
    if (!_formKey.currentState!.validate()) return;
    _run(() async {
      await _authService.signUp(_email.text.trim(), _password.text);
      return true;
    });
  }

  String? _validateEmail(String? v) {
    final ok = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v?.trim() ?? '');
    return ok ? null : 'Enter a valid email';
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: 'Create account',
      subtitle: 'Start your journey in just a minute',
      step: 1,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AuraTextField(
              label: 'Email',
              hint: 'you@example.com',
              controller: _email,
              validator: _validateEmail,
            ),
            const SizedBox(height: 16),
            AuraTextField(
              label: 'Password',
              hint: 'At least 8 characters',
              controller: _password,
              isPassword: true,
              validator: (v) =>
              (v?.length ?? 0) < 8 ? 'At least 8 characters' : null,
            ),
            const SizedBox(height: 16),
            AuraTextField(
              label: 'Confirm password',
              hint: 'Type it again',
              controller: _confirm,
              isPassword: true,
              validator: (v) =>
              v != _password.text ? 'Passwords do not match' : null,
            ),
            const SizedBox(height: 24),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: _green,
                foregroundColor: const Color(0xFFF3F4EE),
                minimumSize: const Size.fromHeight(54),
              ),
              onPressed: _loading ? null : _signUp,
              child: _loading
                  ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
                  : const Text('Sign Up', style: _bold),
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
              onPressed: _loading
                  ? null
                  : () => _run(_authService.signInWithGoogle),
              icon: Padding(
                padding: const EdgeInsets.only(right: 10),
                child: SizedBox(
                  width: 32,
                  height: 32,
                  child: ClipOval(
                    child: Transform.scale(
                      scale: 1.25,
                      child: Image.asset(
                        'assets/images/google.png',
                        errorBuilder: (_, __, ___) =>
                        const Icon(Icons.g_mobiledata, size: 24),
                      ),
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
                const Text('Already have an account?'),
                TextButton(
                  style: TextButton.styleFrom(foregroundColor: _green),
                  onPressed: () => Navigator.pushReplacementNamed(
                      context, Routes.login),
                  child: const Text(
                    'Log in',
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