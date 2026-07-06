import 'package:flutter/material.dart';
import 'package:mobile/features/auth/presentation/pages/login_page.dart';
import 'package:mobile/features/auth/presentation/pages/register_page.dart';
import 'package:mobile/features/onboarding/presentation/widgets/welcome_action_section.dart';
import 'package:mobile/features/onboarding/presentation/widgets/welcome_background_glow.dart';
import 'package:mobile/features/onboarding/presentation/widgets/welcome_brand_header.dart';
import 'package:mobile/features/onboarding/presentation/widgets/welcome_finance_preview_card.dart';
import 'package:mobile/features/onboarding/presentation/widgets/welcome_smart_alert_chip.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({
    super.key,
    this.onGetStarted,
    this.onLogin,
  });

  final VoidCallback? onGetStarted;
  final VoidCallback? onLogin;

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage>
    with TickerProviderStateMixin {
  static const _surface = Color(0xFFF9F9FF);
  static const _primary = Color(0xFF0057C1);
  static const _primaryContainer = Color(0xFF006EF1);
  static const _secondary = Color(0xFF0453CD);
  static const _secondaryContainer = Color(0xFF356EE7);
  static const _outline = Color(0xFF727786);
  static const _onBackground = Color(0xFF111C2D);
  static const _surfaceContainerLow = Color(0xFFF0F3FF);
  static const _surfaceContainerLowest = Color(0xFFFFFFFF);
  static const _tertiaryFixedDim = Color(0xFF3CE36A);
  static const _onTertiaryFixed = Color(0xFF002108);

  late final AnimationController _entranceController;
  late final AnimationController _glowController;
  late final AnimationController _syncPulseController;
  late final AnimationController _cardFloatController;

  late final Animation<double> _brandOpacity;
  late final Animation<double> _brandOffsetY;
  late final Animation<double> _cardOpacity;
  late final Animation<double> _cardOffsetY;
  late final Animation<double> _cardScale;
  late final Animation<double> _alertOpacity;
  late final Animation<double> _alertOffsetY;
  late final Animation<double> _actionOpacity;
  late final Animation<double> _actionOffsetY;
  late final Animation<Offset> _primaryGlowOffset;
  late final Animation<Offset> _secondaryGlowOffset;
  late final Animation<double> _cardFloatY;
  late final Animation<double> _alertFloatY;
  late final Animation<double> _syncPulseScale;
  late final Animation<double> _syncPulseOpacity;

  @override
  void initState() {
    super.initState();

    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 10000),
    );
    _syncPulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );
    _cardFloatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 6000),
    );

    _brandOpacity = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.10, 0.46, curve: Curves.easeOutCubic),
      ),
    );
    _brandOffsetY = Tween<double>(
      begin: 24,
      end: 0,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.10, 0.46, curve: Curves.easeOutCubic),
      ),
    );
    _cardOpacity = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.25, 0.68, curve: Curves.easeOutCubic),
      ),
    );
    _cardOffsetY = Tween<double>(
      begin: 32,
      end: 0,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.25, 0.68, curve: Curves.easeOutCubic),
      ),
    );
    _cardScale = Tween<double>(
      begin: 0.96,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.25, 0.70, curve: Curves.easeOutBack),
      ),
    );
    _alertOpacity = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.46, 0.78, curve: Curves.easeOutCubic),
      ),
    );
    _alertOffsetY = Tween<double>(
      begin: 20,
      end: 0,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.46, 0.78, curve: Curves.easeOutCubic),
      ),
    );
    _actionOpacity = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.57, 1.0, curve: Curves.easeOutCubic),
      ),
    );
    _actionOffsetY = Tween<double>(
      begin: 24,
      end: 0,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.57, 1.0, curve: Curves.easeOutCubic),
      ),
    );
    _primaryGlowOffset = TweenSequence<Offset>([
      TweenSequenceItem(
        tween: Tween(
          begin: Offset.zero,
          end: const Offset(-10, 18),
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: const Offset(-10, 18),
          end: Offset.zero,
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 50,
      ),
    ]).animate(_glowController);
    _secondaryGlowOffset = TweenSequence<Offset>([
      TweenSequenceItem(
        tween: Tween(
          begin: Offset.zero,
          end: const Offset(12, -16),
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: const Offset(12, -16),
          end: Offset.zero,
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 50,
      ),
    ]).animate(_glowController);
    _cardFloatY = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(
          begin: 0,
          end: -6,
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween<double>(
          begin: -6,
          end: 0,
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 50,
      ),
    ]).animate(_cardFloatController);
    _alertFloatY = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(
          begin: 0,
          end: -4,
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween<double>(
          begin: -4,
          end: 0,
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 50,
      ),
    ]).animate(_cardFloatController);
    _syncPulseScale = Tween<double>(
      begin: 1.0,
      end: 1.8,
    ).animate(
      CurvedAnimation(
        parent: _syncPulseController,
        curve: Curves.easeOut,
      ),
    );
    _syncPulseOpacity = Tween<double>(
      begin: 0.75,
      end: 0.0,
    ).animate(
      CurvedAnimation(
        parent: _syncPulseController,
        curve: Curves.easeOut,
      ),
    );

    _entranceController.forward();
    _glowController.repeat(reverse: true);
    _syncPulseController.repeat();
    _cardFloatController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _entranceController.dispose();
    _glowController.dispose();
    _syncPulseController.dispose();
    _cardFloatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _surface,
      body: AnimatedBuilder(
        animation: Listenable.merge([
          _entranceController,
          _glowController,
          _syncPulseController,
          _cardFloatController,
        ]),
        builder: (context, child) {
          final cardVisualOffsetY = _cardOffsetY.value + _cardFloatY.value;
          final alertVisualOffsetY = _alertOffsetY.value + _alertFloatY.value;

          return Stack(
            children: [
              WelcomeBackgroundGlow(
                primaryGlowOffset: _primaryGlowOffset.value,
                secondaryGlowOffset: _secondaryGlowOffset.value,
                primaryColor: _primary.withValues(alpha: 0.10),
                secondaryColor: _secondary.withValues(alpha: 0.10),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      const SizedBox(height: 32),
                      WelcomeBrandHeader(
                        opacity: _brandOpacity.value,
                        offsetY: _brandOffsetY.value,
                        iconBackgroundColor: _primaryContainer,
                        iconColor: _surfaceContainerLowest,
                        titleColor: _onBackground,
                        subtitleColor: _outline,
                      ),
                      const SizedBox(height: 24),
                      Expanded(
                        child: Center(
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              WelcomeFinancePreviewCard(
                                opacity: _cardOpacity.value,
                                offsetY: cardVisualOffsetY,
                                scale: _cardScale.value,
                                backgroundColor: _surfaceContainerLowest.withValues(
                                  alpha: 0.70,
                                ),
                                borderColor: Colors.white.withValues(alpha: 0.40),
                                shadowColor: Colors.black.withValues(alpha: 0.12),
                                labelColor: _outline,
                                balanceColor: _onBackground,
                                accentColor: _primary,
                                accentSoftColor: _primary.withValues(alpha: 0.20),
                                successBackgroundColor: _tertiaryFixedDim,
                                successIconColor: _onTertiaryFixed,
                                syncDotColor: _primary,
                                syncPulseScale: _syncPulseScale.value,
                                syncPulseOpacity: _syncPulseOpacity.value,
                              ),
                              Positioned(
                                right: 0,
                                bottom: -24,
                                child: WelcomeSmartAlertChip(
                                  opacity: _alertOpacity.value,
                                  offsetY: alertVisualOffsetY,
                                  backgroundColor: _surfaceContainerLowest
                                      .withValues(alpha: 0.70),
                                  borderColor: Colors.white.withValues(
                                    alpha: 0.50,
                                  ),
                                  shadowColor: Colors.black.withValues(alpha: 0.12),
                                  iconBackgroundColor: _secondaryContainer,
                                  iconColor: _surfaceContainerLowest,
                                  titleColor: _onBackground,
                                  subtitleColor: _outline,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      WelcomeActionSection(
                        opacity: _actionOpacity.value,
                        offsetY: _actionOffsetY.value,
                        headlineColor: _onBackground,
                        legalColor: _outline,
                        primaryButtonBackground: _primary,
                        primaryButtonForeground: _surfaceContainerLowest,
                        secondaryButtonForeground: _primary,
                        secondaryButtonBackground: _surfaceContainerLow,
                        onGetStarted: widget.onGetStarted ?? () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => const RegisterPage(),
                            ),
                          );
                        },
                        onLogin: widget.onLogin ?? () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => const LoginPage(),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
