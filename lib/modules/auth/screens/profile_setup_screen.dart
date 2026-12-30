import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../../core/routes.dart';
import '../../../shared_widgets/aura_text_field.dart';
import '../../../shared_widgets/auth_header.dart';

const _green = Color(0xFF223929);

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController(
      text: FirebaseAuth.instance.currentUser?.displayName ?? '');
  String _role = 'Student';
  bool _loading = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _message(String text) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      _message('Please log in again');
      return;
    }
    FocusScope.of(context).unfocus();
    setState(() => _loading = true);
    try {
      await FirebaseFirestore.instance.collection('users').doc(user.uid).set(
        {'name': _name.text.trim(), 'role': _role},
        SetOptions(merge: true),
      ).timeout(const Duration(seconds: 10));
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, Routes.dailyPractice);
    } catch (e) {
      debugPrint('Profile setup error: $e');
      if (mounted) _message('Could not save, check internet and try again');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: 'About you',
      subtitle: 'Step 2 of 3',
      step: 2,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AuraTextField(
              label: 'Your name',
              hint: 'Full name',
              controller: _name,
              validator: (v) =>
              (v ?? '').trim().length < 2 ? 'Enter your name' : null,
            ),
            const SizedBox(height: 20),
            const Text('I am a'),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(child: _roleCard('Student')),
                const SizedBox(width: 10),
                Expanded(child: _roleCard('Professional')),
              ],
            ),
            SizedBox(height: MediaQuery.sizeOf(context).height * 0.27),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: _green,
                foregroundColor: const Color(0xFFF3F4EE),
                minimumSize: const Size.fromHeight(54),
              ),
              onPressed: _loading ? null : _save,
              child: _loading
                  ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
                  : const Text('Continue',
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.w600)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _roleCard(String role) {
    final selected = _role == role;
    return Material(
      color: selected ? const Color(0xFFDAEADC) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: selected ? _green : const Color(0xFFCEDBCA),
          width: selected ? 2 : 1,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: _loading ? null : () => setState(() => _role = role),
        child: SizedBox(
          height: 70,
          child: Center(
            child: Text(role,
                style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: _green)),
          ),
        ),
      ),
    );
  }
}
