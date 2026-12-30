import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../../services/auth_service.dart';
import '../../../shared_widgets/aura_text_field.dart';
import '../../../shared_widgets/auth_header.dart';

const _green = Color(0xFF223929);

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _authService = AuthService();
  bool _loading = false;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  void _message(String text) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

  Future<void> _sendLink() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      await _authService.resetPassword(_email.text.trim());
      if (mounted) {
        _message('If this email is registered, a reset link has been sent');
      }
    } on FirebaseAuthException catch (e) {
      if (mounted) {
        _message(e.code == 'network-request-failed'
            ? 'Check your internet connection'
            : 'Could not send link (${e.code})');
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: 'Reset password',
      subtitle: 'We will email you a reset link.',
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
            // button ko neeche rakhne ke liye screen height ka hissa
            SizedBox(height: MediaQuery.sizeOf(context).height * 0.36),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: _green,
                foregroundColor: const Color(0xFFF3F4EE),
                minimumSize: const Size.fromHeight(54),
              ),
              onPressed: _loading ? null : _sendLink,
              child: _loading
                  ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
                  : const Text('Send Link',
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.w600)),
            ),
            const SizedBox(height: 8),
            TextButton(
              style: TextButton.styleFrom(foregroundColor: _green),
              onPressed: () => Navigator.pop(context),
              child: const Text('Back to Log in',
                  style: TextStyle(decoration: TextDecoration.underline)),
            ),
          ],
        ),
      ),
    );
  }
}
