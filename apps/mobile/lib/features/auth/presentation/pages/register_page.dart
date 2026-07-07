import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile/features/auth/presentation/pages/login_page.dart';
import 'package:mobile/features/auth/presentation/providers/auth_provider.dart';
import 'package:mobile/features/auth/presentation/state/auth_state.dart';
import 'package:mobile/features/auth/presentation/widgets/auth_background_glow.dart';
import 'package:mobile/features/auth/presentation/widgets/auth_brand_header.dart';
import 'package:mobile/features/auth/presentation/widgets/auth_footer_link.dart';
import 'package:mobile/features/auth/presentation/widgets/auth_legal_checkbox.dart';
import 'package:mobile/features/auth/presentation/widgets/auth_password_field.dart';
import 'package:mobile/features/auth/presentation/widgets/auth_primary_button.dart';
import 'package:mobile/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:mobile/features/auth/presentation/widgets/register_hero_banner.dart';
import 'package:mobile/features/dashboard/presentation/pages/dashboard_shell_page.dart';

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage>
    with TickerProviderStateMixin {
  static const _surface = Color(0xFFF9F9FF);
  static const _primary = Color(0xFF0057C1);
  static const _primaryFixed = Color(0xFFD9E2FF);
  static const _secondaryFixed = Color(0xFFDAE2FF);
  static const _onBackground = Color(0xFF111C2D);
  static const _onSurfaceVariant = Color(0xFF414755);
  static const _outline = Color(0xFF727786);

  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  late final AnimationController _entranceController;
  late final AnimationController _glowController;
  late final Animation<double> _heroOpacity;
  late final Animation<double> _heroOffsetY;
  late final Animation<double> _titleOpacity;
  late final Animation<double> _titleOffsetY;
  late final Animation<double> _fieldOpacity;
  late final Animation<double> _fieldOffsetY;
  late final Animation<double> _checkboxOpacity;
  late final Animation<double> _checkboxOffsetY;
  late final Animation<double> _buttonOpacity;
  late final Animation<double> _buttonOffsetY;
  late final Animation<double> _footerOpacity;
  late final Animation<double> _footerOffsetY;
  late final Animation<Offset> _primaryGlowOffset;
  late final Animation<Offset> _secondaryGlowOffset;

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _termsAccepted = false;

  @override
  void initState() {
    super.initState();

    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1300),
    );
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 10000),
    );

    _heroOpacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.08, 0.38, curve: Curves.easeOutCubic),
      ),
    );
    _heroOffsetY = Tween<double>(begin: 24, end: 0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.08, 0.38, curve: Curves.easeOutCubic),
      ),
    );
    _titleOpacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.20, 0.48, curve: Curves.easeOutCubic),
      ),
    );
    _titleOffsetY = Tween<double>(begin: 20, end: 0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.20, 0.48, curve: Curves.easeOutCubic),
      ),
    );
    _fieldOpacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.30, 0.76, curve: Curves.easeOutCubic),
      ),
    );
    _fieldOffsetY = Tween<double>(begin: 18, end: 0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.30, 0.76, curve: Curves.easeOutCubic),
      ),
    );
    _checkboxOpacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.60, 0.88, curve: Curves.easeOutCubic),
      ),
    );
    _checkboxOffsetY = Tween<double>(begin: 16, end: 0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.60, 0.88, curve: Curves.easeOutCubic),
      ),
    );
    _buttonOpacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.72, 0.96, curve: Curves.easeOutCubic),
      ),
    );
    _buttonOffsetY = Tween<double>(begin: 16, end: 0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.72, 0.96, curve: Curves.easeOutCubic),
      ),
    );
    _footerOpacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.80, 1.0, curve: Curves.easeOutCubic),
      ),
    );
    _footerOffsetY = Tween<double>(begin: 12, end: 0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.80, 1.0, curve: Curves.easeOutCubic),
      ),
    );
    _primaryGlowOffset = TweenSequence<Offset>([
      TweenSequenceItem(
        tween: Tween(begin: Offset.zero, end: const Offset(10, 14)).chain(
          CurveTween(curve: Curves.easeInOut),
        ),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween(begin: const Offset(10, 14), end: Offset.zero).chain(
          CurveTween(curve: Curves.easeInOut),
        ),
        weight: 50,
      ),
    ]).animate(_glowController);
    _secondaryGlowOffset = TweenSequence<Offset>([
      TweenSequenceItem(
        tween: Tween(begin: Offset.zero, end: const Offset(-12, -18)).chain(
          CurveTween(curve: Curves.easeInOut),
        ),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween(begin: const Offset(-12, -18), end: Offset.zero).chain(
          CurveTween(curve: Curves.easeInOut),
        ),
        weight: 50,
      ),
    ]).animate(_glowController);

    _entranceController.forward();
    _glowController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _entranceController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  void _goToLogin() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const LoginPage()),
    );
  }

  String _buildErrorMessage(AuthState authState) {
    final fieldErrors = authState.fieldErrors;

    if (fieldErrors != null && fieldErrors.isNotEmpty) {
      return fieldErrors.entries
          .expand((entry) => entry.value)
          .join('\n');
    }

    return authState.message ?? 'Validation failed';
  }

  Future<void> _submit() async {
    final fullName = _fullNameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    if (fullName.isEmpty || email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('All fields are required.')),
      );
      return;
    }

    if (password != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Passwords do not match.')),
      );
      return;
    }

    if (!_termsAccepted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('You must accept terms to continue.')),
      );
      return;
    }

    final success = await ref
        .read(authControllerProvider.notifier)
        .register(fullName: fullName, email: email, password: password);

    if (!mounted) {
      return;
    }

    final authState = ref.read(authControllerProvider);

    if (success) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute<void>(builder: (_) => const DashboardShellPage()),
        (route) => false,
      );
      return;
    }

    if (authState.status == AuthStatus.error) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(_buildErrorMessage(authState))));
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);
    final isLoading = authState.status == AuthStatus.loading;

    return Scaffold(
      backgroundColor: _surface,
      body: AnimatedBuilder(
        animation: Listenable.merge([_entranceController, _glowController]),
        builder: (context, child) {
          return Stack(
            children: [
              AuthBackgroundGlow(
                primaryGlowOffset: _primaryGlowOffset.value,
                secondaryGlowOffset: _secondaryGlowOffset.value,
                primaryColor: _primaryFixed.withValues(alpha: 0.22),
                secondaryColor: _secondaryFixed.withValues(alpha: 0.20),
              ),
              SafeArea(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: SizedBox(
                        height: 64,
                        child: AuthBrandHeader(
                          opacity: 1,
                          offsetY: 0,
                          title: 'FinAI',
                          subtitle: '',
                          iconBackgroundColor: _primary,
                          iconColor: Colors.white,
                          titleColor: _primary,
                          subtitleColor: _outline,
                          centered: false,
                          compact: true,
                        ),
                      ),
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 448),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                RegisterHeroBanner(
                                  opacity: _heroOpacity.value,
                                  offsetY: _heroOffsetY.value,
                                ),
                                const SizedBox(height: 32),
                                Opacity(
                                  opacity: _titleOpacity.value.clamp(0, 1),
                                  child: Transform.translate(
                                    offset: Offset(0, _titleOffsetY.value),
                                    child: const Column(
                                      children: [
                                        Text(
                                          'Create Account',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: 34,
                                            height: 41 / 34,
                                            fontWeight: FontWeight.w700,
                                            letterSpacing: -0.68,
                                            color: _onBackground,
                                          ),
                                        ),
                                        SizedBox(height: 8),
                                        Text(
                                          'Join the future of intelligent wealth management in seconds.',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: 14,
                                            height: 20 / 14,
                                            color: _onSurfaceVariant,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 32),
                                AuthTextField(
                                  label: 'Full Name',
                                  hintText: 'John Doe',
                                  icon: Icons.person_outline,
                                  controller: _fullNameController,
                                  textInputAction: TextInputAction.next,
                                  opacity: _fieldOpacity.value,
                                  offsetY: _fieldOffsetY.value,
                                ),
                                const SizedBox(height: 16),
                                AuthTextField(
                                  label: 'Email Address',
                                  hintText: 'name@example.com',
                                  icon: Icons.mail_outline,
                                  controller: _emailController,
                                  keyboardType: TextInputType.emailAddress,
                                  textInputAction: TextInputAction.next,
                                  opacity: _fieldOpacity.value,
                                  offsetY: _fieldOffsetY.value,
                                ),
                                const SizedBox(height: 16),
                                AuthPasswordField(
                                  label: 'Password',
                                  hintText: '••••••••',
                                  icon: Icons.lock_outline,
                                  controller: _passwordController,
                                  obscureText: _obscurePassword,
                                  onToggleVisibility: () {
                                    setState(() {
                                      _obscurePassword = !_obscurePassword;
                                    });
                                  },
                                  opacity: _fieldOpacity.value,
                                  offsetY: _fieldOffsetY.value,
                                ),
                                const SizedBox(height: 16),
                                AuthPasswordField(
                                  label: 'Confirm Password',
                                  hintText: '••••••••',
                                  icon: Icons.verified_user_outlined,
                                  controller: _confirmPasswordController,
                                  obscureText: _obscureConfirmPassword,
                                  onToggleVisibility: () {
                                    setState(() {
                                      _obscureConfirmPassword =
                                          !_obscureConfirmPassword;
                                    });
                                  },
                                  opacity: _fieldOpacity.value,
                                  offsetY: _fieldOffsetY.value,
                                ),
                                const SizedBox(height: 16),
                                AuthLegalCheckbox(
                                  value: _termsAccepted,
                                  onChanged: (value) {
                                    setState(() {
                                      _termsAccepted = value;
                                    });
                                  },
                                  opacity: _checkboxOpacity.value,
                                  offsetY: _checkboxOffsetY.value,
                                ),
                                const SizedBox(height: 24),
                                AuthPrimaryButton(
                                  label: 'Sign Up',
                                  trailingIcon: Icons.arrow_forward,
                                  onTap: _submit,
                                  opacity: _buttonOpacity.value,
                                  offsetY: _buttonOffsetY.value,
                                  isLoading: isLoading,
                                ),
                                const SizedBox(height: 48),
                                AuthFooterLink(
                                  prefixText: 'Already have an account? ',
                                  actionText: 'Log In',
                                  onTap: _goToLogin,
                                  opacity: _footerOpacity.value,
                                  offsetY: _footerOffsetY.value,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
