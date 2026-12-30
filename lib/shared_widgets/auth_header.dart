import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Shared layout for Sign Up, Log In, Profile screens
class AuthLayout extends StatelessWidget {
  const AuthLayout({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
    this.step, // null = no progress bar (Log In)
  });

  final String title, subtitle;
  final Widget child;
  final int? step;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light
          .copyWith(statusBarColor: Colors.transparent),
      child: Scaffold(
        backgroundColor: const Color(0xFFF3F4EE),
        body: SingleChildScrollView(
          child: Column(
            children: [
              _Header(title: title, subtitle: subtitle, step: step),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 412),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
                  child: child,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.title, required this.subtitle, this.step});

  final String title, subtitle;
  final int? step;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFF233A2A),
      padding: EdgeInsets.fromLTRB(
          24, MediaQuery.paddingOf(context).top + 16, 24, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontFamily: 'serif',
                  fontSize: 34,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFFF3F4EE))),
          if (step != null)
            Text('Step $step of 3',
                style:
                const TextStyle(fontSize: 15, color: Color(0xFF9DB8A2))),
          const SizedBox(height: 16),
          Text(subtitle,
              style: const TextStyle(fontSize: 16, color: Color(0xFFDAEADC))),
          if (step != null) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                for (var i = 1; i <= 3; i++)
                  Expanded(
                    child: Container(
                      height: 5,
                      margin: EdgeInsets.only(right: i < 3 ? 9 : 0),
                      decoration: BoxDecoration(
                        color: i <= step!
                            ? const Color(0xFFC5DAC7)
                            : const Color(0xFF475F4F),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}