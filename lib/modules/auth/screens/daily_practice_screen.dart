import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../../core/routes.dart';
import '../../../shared_widgets/auth_header.dart';

const _green = Color(0xFF223929);
const _mint = Color(0xFFDAEADC);
const _border = Color(0xFFCEDBCA);
const _title =
TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: _green);

class DailyPracticeScreen extends StatefulWidget {
  const DailyPracticeScreen({super.key});

  @override
  State<DailyPracticeScreen> createState() => _DailyPracticeScreenState();
}

class _DailyPracticeScreenState extends State<DailyPracticeScreen> {
  static const _plans = [
    (5, 'Quick start'),
    (10, 'Steady growth'),
    (15, 'Deep practice'),
  ];

  int _minutes = 10;
  TimeOfDay _time = const TimeOfDay(hour: 20, minute: 0);
  bool _loading = false;

  Future<void> _pickTime() async {
    final picked = await showTimePicker(context: context, initialTime: _time);
    if (picked != null && mounted) setState(() => _time = picked);
  }

  Future<void> _save() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      _message('Please log in again');
      return;
    }
    setState(() => _loading = true);
    try {
      final reminder = '${_time.hour.toString().padLeft(2, '0')}:'
          '${_time.minute.toString().padLeft(2, '0')}';
      await FirebaseFirestore.instance.collection('users').doc(user.uid).set(
        {'dailyMinutes': _minutes, 'reminderTime': reminder},
        SetOptions(merge: true),
      ).timeout(const Duration(seconds: 10));
      if (!mounted) return;
      Navigator.pushNamedAndRemoveUntil(
          context, Routes.baselineIntro, (route) => false);
    } catch (e) {
      debugPrint('Daily practice error: $e');
      if (mounted) _message('Could not save, check internet and try again');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _message(String text) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: 'Set your daily practice',
      subtitle: 'Small steps every day build confidence.',
      step: 3,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('How much time each day?', style: _title),
          const SizedBox(height: 10),
          for (final (minutes, name) in _plans) _planCard(minutes, name),
          const SizedBox(height: 10),
          const Text('When should we remind you?', style: _title),
          const SizedBox(height: 10),
          _card(
            selected: false,
            onTap: _pickTime,
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundColor: _mint,
                  child: Icon(Icons.notifications_none, color: _green),
                ),
                const SizedBox(width: 12),
                const Expanded(child: Text('Reminder time')),
                Text(_time.format(context), style: _title),
                const SizedBox(width: 8),
                const Icon(Icons.access_time, color: _green),
              ],
            ),
          ),
          const SizedBox(height: 24),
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
                style:
                TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  Widget _planCard(int minutes, String name) {
    final selected = _minutes == minutes;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: _card(
        selected: selected,
        onTap: () => setState(() => _minutes = minutes),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: _green,
              foregroundColor: Colors.white,
              child: Text('$minutes'),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: _title),
                  Text('$minutes minutes a day'),
                ],
              ),
            ),
            Icon(
              selected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: _green,
            ),
          ],
        ),
      ),
    );
  }

  Widget _card({
    required bool selected,
    required VoidCallback onTap,
    required Widget child,
  }) {
    return Material(
      color: selected ? _mint : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: selected ? _green : _border,
          width: selected ? 2 : 1,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: _loading ? null : onTap,
        child: Padding(padding: const EdgeInsets.all(12), child: child),
      ),
    );
  }
}
