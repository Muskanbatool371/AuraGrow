import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/routes.dart';
import '../../../core/theme.dart';
import '../../../shared_widgets/app_background.dart';
import '../../../shared_widgets/aura_button.dart';

const _heading =
TextStyle(fontSize: 30, fontWeight: FontWeight.w700, color: cream);
const _body = TextStyle(fontSize: 16, color: mint);

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _finish() => Navigator.pushReplacementNamed(context, Routes.signup);

  void _next() {
    if (_page == 2) {
      _finish();
    } else {
      _controller.nextPage(
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light
          .copyWith(statusBarColor: Colors.transparent),
      child: Scaffold(
        body: AppBackground(
          child: SafeArea(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: _finish,
                    child: const Text('Skip', style: _body),
                  ),
                ),
                Expanded(
                  child: PageView(
                    controller: _controller,
                    onPageChanged: (i) => setState(() => _page = i),
                    children: const [
                      _SlidePage(child: _WelcomeSlide()),
                      _SlidePage(child: _BreathingSlide()),
                      _SlidePage(child: _ModulesSlide()),
                    ],
                  ),
                ),
                _Dots(current: _page),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: AuraButton(
                    label: _page == 2 ? 'Get Started' : 'Next',
                    onTap: _next,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SlidePage extends StatelessWidget {
  const _SlidePage({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: child,
    ),
  );
}

class _WelcomeSlide extends StatelessWidget {
  const _WelcomeSlide();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset('assets/images/logo.png',
            width: MediaQuery.sizeOf(context).width * 0.7),
        const Text.rich(
          TextSpan(text: 'Aura', children: [
            TextSpan(text: 'Grow', style: TextStyle(color: grow)),
          ]),
          style: TextStyle(
              fontSize: 52, fontWeight: FontWeight.w700, color: cream),
        ),
        const SizedBox(height: 8),
        const Text('5 minutes a day. Better confidence and communication.',
            textAlign: TextAlign.center, style: _body),
      ],
    );
  }
}

class _BreathingSlide extends StatefulWidget {
  const _BreathingSlide();

  @override
  State<_BreathingSlide> createState() => _BreathingSlideState();
}

class _BreathingSlideState extends State<_BreathingSlide> {
  double _scale = 0.9;
  String _text = '';
  bool _running = false;

  Future<void> _breathe() async {
    setState(() {
      _running = true;
      _scale = 1.2;
      _text = 'Breathe in...';
    });
    await Future.delayed(const Duration(seconds: 4));
    if (!mounted) return;
    setState(() {
      _scale = 0.9;
      _text = 'Breathe out...';
    });
    await Future.delayed(const Duration(seconds: 4));
    if (!mounted) return;
    setState(() {
      _running = false;
      _text = 'Well done!';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text('Take one calm breath',
            style: _heading, textAlign: TextAlign.center),
        const SizedBox(height: 40),
        AnimatedScale(
          scale: _scale,
          duration: const Duration(seconds: 4),
          curve: Curves.easeInOut,
          child: Image.asset('assets/images/logo.png', width: 220),
        ),
        const SizedBox(height: 40),
        Text(_text, style: const TextStyle(fontSize: 20, color: grow)),
        const SizedBox(height: 16),
        OutlinedButton(
          style: OutlinedButton.styleFrom(
            foregroundColor: cream,
            disabledForegroundColor: mint,
            side: const BorderSide(color: mint),
          ),
          onPressed: _running ? null : _breathe,
          child: const Text('Start breathing'),
        ),
      ],
    );
  }
}

class _ModulesSlide extends StatefulWidget {
  const _ModulesSlide();

  @override
  State<_ModulesSlide> createState() => _ModulesSlideState();
}

class _ModulesSlideState extends State<_ModulesSlide> {
  static const _modules = {
    'Communication': 'Speak clearly with fun topics from the spinner.',
    'Confidence': 'Calm your nerves with short guided exercises.',
    'Body Language': 'Check your posture and eye focus with the camera.',
    'English Fluency': 'Learn new words and use them while speaking.',
  };
  String? _selected;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text("What you'll practice",
            style: _heading, textAlign: TextAlign.center),
        const Text('Tap a card to explore.', style: _body),
        const SizedBox(height: 24),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.6,
          children: [
            for (final name in _modules.keys)
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  backgroundColor: _selected == name ? mint : null,
                  foregroundColor: _selected == name ? brown : cream,
                  side: const BorderSide(color: mint),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                ),
                onPressed: () => setState(() => _selected = name),
                child: Text(name, textAlign: TextAlign.center),
              ),
          ],
        ),
        const SizedBox(height: 20),
        Text(_modules[_selected] ?? '',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 18, color: grow)),
      ],
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots({required this.current});
  final int current;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      for (var i = 0; i < 3; i++)
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: i == current ? 28 : 10,
          height: 10,
          decoration: BoxDecoration(
            color: i == current ? mint : const Color(0xFF6E8576),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
    ],
  );
}