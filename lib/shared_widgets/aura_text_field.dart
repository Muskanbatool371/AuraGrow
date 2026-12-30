import 'package:flutter/material.dart';

class AuraTextField extends StatefulWidget {
  const AuraTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    required this.validator,
    this.isPassword = false,
  });

  final String label, hint;
  final TextEditingController controller;
  final String? Function(String?) validator;
  final bool isPassword;

  @override
  State<AuraTextField> createState() => _AuraTextFieldState();
}

class _AuraTextFieldState extends State<AuraTextField> {
  bool _hidden = false; // shuru mein password nazar aata hai

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(18),
    borderSide: BorderSide(color: color),
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label,
            style: const TextStyle(fontSize: 16, color: Color(0xFF1F2C20))),
        const SizedBox(height: 8),
        TextFormField(
          controller: widget.controller,
          validator: widget.validator,
          obscureText: widget.isPassword && _hidden,
          keyboardType: widget.isPassword ? null : TextInputType.emailAddress,
          style: const TextStyle(color: Color(0xFF1F2C20)),
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: const TextStyle(color: Color(0xFF6B6E6A)),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.all(17),
            enabledBorder: _border(const Color(0xFFBCC2B8)),
            focusedBorder: _border(const Color(0xFF223929)),
            errorBorder: _border(Colors.red),
            focusedErrorBorder: _border(Colors.red),
            suffixIcon: widget.isPassword
                ? IconButton(
              tooltip: 'Show or hide password',
              // khuli aankh = visible, band aankh = hidden
              icon: Icon(_hidden
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined),
              onPressed: () => setState(() => _hidden = !_hidden),
            )
                : null,
          ),
        ),
      ],
    );
  }
}