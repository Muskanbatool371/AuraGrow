import 'package:flutter/material.dart';

import '../../../core/routes.dart';
import '../../../shared_widgets/auth_header.dart';

const _green = Color(0xFF223929);
const _mint = Color(0xFFDAEADC);
const _border = Color(0xFFCEDBCA);

class BaselineIntroScreen extends StatelessWidget {
  const BaselineIntroScreen({super.key});

  static const _steps = [
    ('Introduce yourself', 'Speak for 30 seconds'),
    ('Read aloud', 'One short paragraph'),
    ('Your confidence', 'Rate yourself 1 to 5'),
    ('Your body language', 'Rate yourself 1 to 5'),
  ];

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: "Let's find your starting point",
      subtitle: '4 short steps. No right or wrong answers.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < _steps.length; i++)
            _stepCard(i + 1, _steps[i].$1, _steps[i].$2),
          const SizedBox(height: 4),
          const Center(
            child: Chip(
              label: Text('On-device • Not uploaded'),
              backgroundColor: Colors.white,
              side: BorderSide(color: _border),
              shape: StadiumBorder(),
            ),
          ),
          const SizedBox(height: 40),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: _green,
              foregroundColor: const Color(0xFFF3F4EE),
              minimumSize: const Size.fromHeight(54),
            ),
            // TODO: Baseline Test screen banne par yahan navigate karein
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Test coming soon')),
            ),
            child: const Text('Start Test',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: _green),
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
                context, Routes.dashboard, (route) => false),
            child: const Text('Skip for now'),
          ),
        ],
      ),
    );
  }

  Widget _stepCard(int number, String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _border),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: _mint,
            foregroundColor: _green,
            child: Text('$number'),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: _green)),
                Text(subtitle),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
