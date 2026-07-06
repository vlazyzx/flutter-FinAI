import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mobile/features/onboarding/presentation/pages/welcome_page.dart';
import 'package:mobile/features/splash/presentation/widgets/splash_footer_badge.dart';
import 'package:mobile/features/splash/presentation/widgets/splash_glow_background.dart';
import 'package:mobile/features/splash/presentation/widgets/splash_logo_block.dart';
import 'package:mobile/features/splash/presentation/widgets/splash_progress_bar.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key, this.onCompleted});

  final VoidCallback? onCompleted;

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with TickerProviderStateMixin {
  static const _primary = Color(0xFF0057C1);
  static const _secondary = Color(0xFF0453CD);
  static const _surface = Color(0xFFF9F9FF);
  static const _surfaceContainer = Color(0xFFE7EEFF);
  static const _surfaceContainerLow = Color(0xFFF0F3FF);
  static const _outlineVariant = Color(0xFFC1C6D7);
  static const _onSurfaceVariant = Color(0xFF414755);

  late final AnimationController _revealController;
  late final AnimationController _progressController;
  late final AnimationController _pulseController;
  late final AnimationController _glowController;
  late final AnimationController _badgeController;

  late final Animation<double> _logoOpacity;
  late final Animation<double> _logoScale;
  late final Animation<double> _subtitleFadeIn;
  late final Animation<double> _subtitlePulse;
  late final Animation<double> _badgeOpacity;
  late final Animation<double> _progressValue;
  late final Animation<Offset> _primaryGlowOffset;
  late final Animation<Offset> _secondaryGlowOffset;

  Timer? _badgeTimer;
  Timer? _pulseTimer;
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();

    _revealController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    );
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 15000),
    );
    _badgeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _logoOpacity = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _revealController,
        curve: const Interval(0, 0.75, curve: Curves.easeOut),
      ),
    );
    _logoScale = Tween<double>(
      begin: 0.8,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _revealController,
        curve: const Cubic(0.34, 1.56, 0.64, 1),
      ),
    );
    _subtitleFadeIn = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _revealController,
        curve: const Interval(0.42, 1, curve: Curves.easeOutCubic),
      ),
    );
    _subtitlePulse = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(begin: 1.0, end: 0.7).chain(
          CurveTween(curve: Curves.easeInOut),
        ),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween(begin: 0.7, end: 1.0).chain(
          CurveTween(curve: Curves.easeInOut),
        ),
        weight: 50,
      ),
    ]).animate(_pulseController);
    _badgeOpacity = Tween<double>(
      begin: 0,
      end: 0.6,
    ).animate(
      CurvedAnimation(
        parent: _badgeController,
        curve: Curves.easeOutCubic,
      ),
    );
    _progressValue = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _progressController,
        curve: Curves.easeOutCubic,
      ),
    );
    _primaryGlowOffset = TweenSequence<Offset>([
      TweenSequenceItem(
        tween: Tween(
          begin: Offset.zero,
          end: const Offset(16, 24),
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 33,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: const Offset(16, 24),
          end: const Offset(-8, 32),
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 33,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: const Offset(-8, 32),
          end: Offset.zero,
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 34,
      ),
    ]).animate(_glowController);
    _secondaryGlowOffset = TweenSequence<Offset>([
      TweenSequenceItem(
        tween: Tween(
          begin: Offset.zero,
          end: const Offset(-20, -18),
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 33,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: const Offset(-20, -18),
          end: const Offset(10, -30),
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 33,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: const Offset(10, -30),
          end: Offset.zero,
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 34,
      ),
    ]).animate(_glowController);

    _revealController.forward();
    _progressController.forward();
    _glowController.repeat(reverse: true);

    _badgeTimer = Timer(const Duration(milliseconds: 700), () {
      if (mounted) {
        _badgeController.forward();
      }
    });
    _pulseTimer = Timer(const Duration(milliseconds: 1200), () {
      if (mounted) {
        _pulseController.repeat(reverse: true);
      }
    });
    _navigationTimer = Timer(const Duration(milliseconds: 3000), () {
      if (!mounted) {
        return;
      }
      if (widget.onCompleted != null) {
        widget.onCompleted!.call();
        return;
      }
      Navigator.of(context).pushReplacement(
        PageRouteBuilder<void>(
          pageBuilder: (context, animation, secondaryAnimation) =>
              const WelcomePage(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final fade = CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            );
            final slide = Tween<Offset>(
              begin: const Offset(0, 0.04),
              end: Offset.zero,
            ).animate(fade);

            return FadeTransition(
              opacity: fade,
              child: SlideTransition(
                position: slide,
                child: child,
              ),
            );
          },
        ),
      );
    });
  }

  @override
  void dispose() {
    _badgeTimer?.cancel();
    _pulseTimer?.cancel();
    _navigationTimer?.cancel();
    _revealController.dispose();
    _progressController.dispose();
    _pulseController.dispose();
    _glowController.dispose();
    _badgeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _surface,
      body: AnimatedBuilder(
        animation: Listenable.merge([
          _revealController,
          _progressController,
          _pulseController,
          _glowController,
          _badgeController,
        ]),
        builder: (context, child) {
          final subtitleOpacity =
              _subtitleFadeIn.value * (_pulseController.isAnimating
                  ? _subtitlePulse.value
                  : 1);

          return Stack(
            children: [
              SplashGlowBackground(
                primaryGlowOffset: _primaryGlowOffset.value,
                secondaryGlowOffset: _secondaryGlowOffset.value,
                primaryColor: _primary.withValues(alpha: 0.35),
                secondaryColor: _secondary.withValues(alpha: 0.35),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Center(
                    child: SplashLogoBlock(
                      opacity: _logoOpacity.value,
                      scale: _logoScale.value,
                      subtitleOpacity: subtitleOpacity,
                      primary: _primary,
                      secondary: _secondary,
                      titleColor: Theme.of(context).colorScheme.onSurface,
                      subtitleColor: Theme.of(context).colorScheme.outline,
                    ),
                  ),
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 48),
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: SplashFooterBadge(
                      opacity: _badgeOpacity.value,
                      backgroundColor: _surfaceContainerLow,
                      borderColor: _outlineVariant.withValues(alpha: 0.3),
                      iconColor: _primary,
                      textColor: _onSurfaceVariant,
                    ),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: SplashProgressBar(
                  progress: _progressValue.value,
                  trackColor: _surfaceContainer,
                  fillColor: _primary,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
