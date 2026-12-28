import 'package:flutter/material.dart';
import '../../../core/routes.dart';
import '../../../shared_widgets/base_card.dart';

// Owner: M4
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _items = {
    'Communication': Routes.communication,
    'Confidence': Routes.confidence,
    'Body Language': Routes.bodyLanguage,
    'English Fluency': Routes.englishFluency,
    'Challenge': Routes.challenge,
    'Progress': Routes.progress,
    'Profile': Routes.profile,
    'Log In': Routes.login,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AuraGrow')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final item in _items.entries)
            BaseCard(
              title: item.key,
              onTap: () => Navigator.pushNamed(context, item.value),
            ),
        ],
      ),
    );
  }
}
