import 'package:flutter/material.dart';
import 'package:tickets_app/theme.dart';

class LogoIntro extends StatefulWidget {
  final VoidCallback onFinished;
  const LogoIntro({super.key, required this.onFinished});

  @override
  State<LogoIntro> createState() => _LogoIntroState();
}

class _LogoIntroState extends State<LogoIntro> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: const Duration(seconds: 4), vsync: this);
    _controller.forward().then((_) => widget.onFinished());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: WejhaTheme.navy,
      body: GestureDetector(
        onTap: widget.onFinished, // Skip intro on tap
        child: Center(
          child: SizedBox(
            width: 300,
            height: 300,
            child: Stack(
              children: [
                _layer('bg.png', 0.0, 0.2),
                _layer('building.png', 0.1, 0.4),
                _layer('windows_lit.png', 0.3, 0.5),
                _layer('trail.png', 0.4, 0.7),
                _layer('plane.png', 0.5, 0.8),
                _layer('waw.png', 0.7, 1.0),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _layer(String img, double start, double end) {
    return FadeTransition(
      opacity: CurvedAnimation(
        parent: _controller,
        curve: Interval(start, end, curve: Curves.easeIn),
      ),
      child: Image.asset('assets/images/logo/$img'),
    );
  }
}