import 'package:flutter/material.dart';

class AuraButton extends StatelessWidget {
  const AuraButton({super.key, required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 6,
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: Ink(
        width: 174,
        height: 56,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
              colors: [Color(0xFFE1E7DD), Color(0xFFCEDBCA)]),
        ),
        child: InkWell(
          onTap: onTap,
          child: Center(
            child: Text(label,
                style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1F2C20))),
          ),
        ),
      ),
    );
  }
}
