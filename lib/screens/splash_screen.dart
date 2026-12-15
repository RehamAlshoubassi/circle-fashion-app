import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../core/l10n/l10n_extension.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_fonts.dart';
import 'main_shell.dart';

//splash with the circle logo animation
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  static const _logoSize = 170.0;
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2600),
  );

  //name writing
  late final _write = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0.05, 0.50, curve: Curves.easeInOut),
  );
  //circle growing behind the name
  late final _circle = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0.50, 0.75, curve: Curves.easeOutBack),
  );
  //name turns white
  late final _white = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0.70, 0.80),
  );
  //title and tagline
  late final _intro = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0.78, 1.0, curve: Curves.easeOut),
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _start());
  }

  Future<void> _start() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    if (!mounted) return;
    await _controller.forward();
    await Future<void>.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 500),
        pageBuilder: (_, _, _) => const MainShell(),
        transitionsBuilder: (_, animation, _, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              //logo
              SizedBox(
                width: _logoSize,
                height: _logoSize,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Transform.scale(
                      scale: math.max(0, _circle.value),
                      child: Container(
                        decoration: const BoxDecoration(
                          color: AppColors.primaryLight,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    _WritingReveal(
                      progress: _write.value,
                      child: Stack(
                        children: [
                          Opacity(
                            opacity: 1 - _white.value,
                            child: const _LogoName(
                              color: AppColors.primaryDark,
                            ),
                          ),
                          Opacity(
                            opacity: _white.value,
                            child: const _LogoName(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              //title and tagline
              Opacity(
                opacity: _intro.value,
                child: Transform.translate(
                  offset: Offset(0, 16 * (1 - _intro.value)),
                  child: Column(
                    children: [
                      Text(
                        context.l10n.appTitle,
                        style: const TextStyle(
                          fontFamily: AppFonts.heading,
                          fontFamilyFallback: AppFonts.headingFallback,
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryDark,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        context.l10n.splashTagline,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//circle word from the logo
class _LogoName extends StatelessWidget {
  const _LogoName({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) => Image.asset(
    'assets/images/logo_text.png',
    width: _SplashScreenState._logoSize,
    height: _SplashScreenState._logoSize,
    color: color,
    colorBlendMode: BlendMode.srcIn,
  );
}

//shows the child from left to right like handwriting
class _WritingReveal extends StatelessWidget {
  const _WritingReveal({required this.progress, required this.child});

  final double progress;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (progress <= 0) return const SizedBox.shrink();
    if (progress >= 1) return child;
    const edge = 0.06;
    final stop = 0.07 + progress * 0.92;
    return ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (bounds) => LinearGradient(
        colors: const [Colors.white, Colors.transparent],
        stops: [math.max(0, stop - edge), stop],
      ).createShader(bounds),
      child: child,
    );
  }
}
