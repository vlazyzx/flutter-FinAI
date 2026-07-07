import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile/features/auth/presentation/pages/register_page.dart';
import 'package:mobile/features/auth/presentation/providers/auth_provider.dart';
import 'package:mobile/features/auth/presentation/state/auth_state.dart';
import 'package:mobile/features/auth/presentation/widgets/auth_background_glow.dart';
import 'package:mobile/features/auth/presentation/widgets/auth_brand_header.dart';
import 'package:mobile/features/auth/presentation/widgets/auth_footer_link.dart';
import 'package:mobile/features/auth/presentation/widgets/auth_password_field.dart';
import 'package:mobile/features/auth/presentation/widgets/auth_primary_button.dart';
import 'package:mobile/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:mobile/features/dashboard/presentation/pages/dashboard_shell_page.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage>
    with TickerProviderStateMixin {
  static const _surface = Color(0xFFF9F9FF);
  static const _primary = Color(0xFF0057C1);
  static const _secondary = Color(0xFF0453CD);
  static const _primaryContainer = Color(0xFF006EF1);
  static const _onBackground = Color(0xFF111C2D);
  static const _outline = Color(0xFF727786);

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  late final AnimationController _entranceController;
  late final AnimationController _glowController;
  late final Animation<double> _headerOpacity;
  late final Animation<double> _headerOffsetY;
  late final Animation<double> _emailOpacity;
  late final Animation<double> _emailOffsetY;
  late final Animation<double> _passwordOpacity;
  late final Animation<double> _passwordOffsetY;
  late final Animation<double> _forgotOpacity;
  late final Animation<double> _forgotOffsetY;
  late final Animation<double> _buttonOpacity;
  late final Animation<double> _buttonOffsetY;
  late final Animation<double> _footerOpacity;
  late final Animation<double> _footerOffsetY;
  late final Animation<Offset> _primaryGlowOffset;
  late final Animation<Offset> _secondaryGlowOffset;

  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 10000),
    );

    _headerOpacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.0, 0.35, curve: Curves.easeOutCubic),
      ),
    );
    _headerOffsetY = Tween<double>(begin: 24, end: 0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.0, 0.35, curve: Curves.easeOutCubic),
      ),
    );
    _emailOpacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.18, 0.54, curve: Curves.easeOutCubic),
      ),
    );
    _emailOffsetY = Tween<double>(begin: 20, end: 0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.18, 0.54, curve: Curves.easeOutCubic),
      ),
    );
    _passwordOpacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.28, 0.64, curve: Curves.easeOutCubic),
      ),
    );
    _passwordOffsetY = Tween<double>(begin: 20, end: 0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.28, 0.64, curve: Curves.easeOutCubic),
      ),
    );
    _forgotOpacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.40, 0.74, curve: Curves.easeOutCubic),
      ),
    );
    _forgotOffsetY = Tween<double>(begin: 16, end: 0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.40, 0.74, curve: Curves.easeOutCubic),
      ),
    );
    _buttonOpacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.54, 0.88, curve: Curves.easeOutCubic),
      ),
    );
    _buttonOffsetY = Tween<double>(begin: 20, end: 0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.54, 0.88, curve: Curves.easeOutCubic),
      ),
    );
    _footerOpacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.7, 1.0, curve: Curves.easeOutCubic),
      ),
    );
    _footerOffsetY = Tween<double>(begin: 16, end: 0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.7, 1.0, curve: Curves.easeOutCubic),
      ),
    );
    _primaryGlowOffset = TweenSequence<Offset>([
      TweenSequenceItem(
        tween: Tween(begin: Offset.zero, end: const Offset(10, 16)).chain(
          CurveTween(curve: Curves.easeInOut),
        ),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween(begin: const Offset(10, 16), end: Offset.zero).chain(
          CurveTween(curve: Curves.easeInOut),
        ),
        weight: 50,
      ),
    ]).animate(_glowController);
    _secondaryGlowOffset = TweenSequence<Offset>([
      TweenSequenceItem(
        tween: Tween(begin: Offset.zero, end: const Offset(-12, -14)).chain(
          CurveTween(curve: Curves.easeInOut),
        ),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween(begin: const Offset(-12, -14), end: Offset.zero).chain(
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
    _emailController.dispose();
    _passwordController.dispose();
    _entranceController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  void _goToRegister() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const RegisterPage()),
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
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email and password are required.')),
      );
      return;
    }

    final success = await ref
        .read(authControllerProvider.notifier)
        .login(email: email, password: password);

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
                primaryColor: _primaryContainer.withValues(alpha: 0.12),
                secondaryColor: _secondary.withValues(alpha: 0.10),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 448),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            AuthBrandHeader(
                              opacity: _headerOpacity.value,
                              offsetY: _headerOffsetY.value,
                              title: 'Welcome Back',
                              subtitle: 'Manage your financial future with FinAI.',
                              iconBackgroundColor: _primary,
                              iconColor: Colors.white,
                              titleColor: _onBackground,
                              subtitleColor: _outline,
                            ),
                            const SizedBox(height: 24),
                            AuthTextField(
                              label: 'Email Address',
                              hintText: 'name@example.com',
                              icon: Icons.mail_outline,
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              opacity: _emailOpacity.value,
                              offsetY: _emailOffsetY.value,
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
                              opacity: _passwordOpacity.value,
                              offsetY: _passwordOffsetY.value,
                            ),
                            const SizedBox(height: 8),
                            Opacity(
                              opacity: _forgotOpacity.value.clamp(0, 1),
                              child: Transform.translate(
                                offset: Offset(0, _forgotOffsetY.value),
                                child: Align(
                                  alignment: Alignment.centerRight,
                                  child: TextButton(
                                    onPressed: () {},
                                    child: const Text(
                                      'Forgot Password?',
                                      style: TextStyle(
                                        color: _primary,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            AuthPrimaryButton(
                              label: 'Login',
                              onTap: _submit,
                              opacity: _buttonOpacity.value,
                              offsetY: _buttonOffsetY.value,
                              isLoading: isLoading,
                            ),
                            const SizedBox(height: 32),
                            AuthFooterLink(
                              prefixText: "Don't have an account? ",
                              actionText: 'Sign Up',
                              onTap: _goToRegister,
                              opacity: _footerOpacity.value,
                              offsetY: _footerOffsetY.value,
                            ),
                          ],
                        ),
                      ),
                    ),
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
