import 'package:flutter/material.dart';

// Owner: M1
class CommunicationScreen extends StatelessWidget {
  const CommunicationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Communication')),
      body: const Center(child: Text('Communication screen')),
    );
  }
}
