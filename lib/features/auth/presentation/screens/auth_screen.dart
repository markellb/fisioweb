import 'dart:math';

import 'package:fisioapp/core/design_system/spacing/app_spacing.dart';
import 'package:fisioapp/core/design_system/typography/app_typography.dart';
import 'package:fisioapp/screens/entry_point.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_button.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_text.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_divider.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_icon.dart';
import '../controllers/auth_controller.dart';
import '../widgets/login_form.dart';
import '../widgets/signup_form.dart';

class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key});

  @override
  ConsumerState<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isLogin = true;
  bool _showPassword = false;

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _passwordRepeatController = TextEditingController();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();
  final _postalCodeController = TextEditingController();
  final _countryController = TextEditingController();
  final _websiteController = TextEditingController();
  final _aboutController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _passwordRepeatController.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _postalCodeController.dispose();
    _countryController.dispose();
    _websiteController.dispose();
    _aboutController.dispose();
    super.dispose();
  }

  Future<void> _handleAuth() async {
    //! Esto hay que quitarlo cuando se tenga el formulario validado
    //if (!_formKey.currentState!.validate()) return;

    
    try {
      if (_isLogin) {
        await ref.read(authControllerProvider.notifier).signInWithEmail(
          //! Esto hay que quitarlo cuando se tenga el formulario validado
              //email: _emailController.text.trim(),
              //password: _passwordController.text,
              email: 'pepes640@gmail.com',
              password: '123456',
            );
      } else {
        await ref.read(authControllerProvider.notifier).signUp(
              email: _emailController.text.trim(),
              password: _passwordController.text,
            );
      }

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => EntryPointScreen(activeScreen: 1),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        final message = e.toString();
        final isVerificationMessage =
            message.contains('verifica tu correo electrónico');

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(message),
            backgroundColor: Theme.of(context).colorScheme.error,
            action: isVerificationMessage
                ? SnackBarAction(
                    label: 'Reenviar',
                    onPressed: () async {
                      try {
                        await ref
                            .read(authControllerProvider.notifier)
                            .resendVerificationEmail();
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Correo de verificación reenviado'),
                              backgroundColor: Colors.green,
                            ),
                          );
                        }
                      } catch (e) {
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(e.toString()),
                              backgroundColor:
                                  Theme.of(context).colorScheme.error,
                            ),
                          );
                        }
                      }
                    },
                  )
                : null,
          ),
        );
      }
    }
  }

  Future<void> _handleGoogleSignIn() async {
    try {
      await ref.read(authControllerProvider.notifier).signInWithGoogle();
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => EntryPointScreen(activeScreen: 1),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString()),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }
  }

  Future<void> _handleAppleSignIn() async {
    try {
      await ref.read(authControllerProvider.notifier).signInWithApple();
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => EntryPointScreen(activeScreen: 1),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString()),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: AppSpacing.xxl),
                _buildLogo(),
                //const SizedBox(height: AppSpacing.xxl),
                //_buildTabSelector(),
                const SizedBox(height: AppSpacing.lg),
                _buildHeader(),
                const SizedBox(height: AppSpacing.xxl),
                _buildForm(),
                const SizedBox(height: AppSpacing.lg),
                _buildSocialButtons(),
                const SizedBox(height: AppSpacing.lg),
                _buildFooter(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Center(
      child: AppText(
        'FisioApp',
        style: AppTextStyle.headlineLarge,
        color: Theme.of(context).colorScheme.primary,
        fontWeight: AppFontWeight.bold,
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppSpacing.md),
        AppText(
          _isLogin
              ? 'Inicia sesión para acceder a la aplicación'
              : 'Crea una cuenta para comenzar a usar la aplicación',
          style: AppTextStyle.bodyLarge,
          color: Theme.of(context).colorScheme.onBackground.withOpacity(0.6),
        ),
      ],
    );
  }

  Widget _buildTabSelector() {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onSecondary,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          //Expanded(
          //  child: _buildTab(
          //    'Iniciar sesión',
          //    _isLogin,
          //    () => setState(() => _isLogin = true),
          //  ),
          //),
          Expanded(
            child: AppButton(
              label: 'Iniciar sesión',
              onPressed: () => setState(() => _isLogin = true),
              variant: AppButtonVariant.primary,
              backgroundColor: _isLogin ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.surface,
              foregroundColor: _isLogin ? Theme.of(context).colorScheme.onPrimary : Theme.of(context).colorScheme.onSurface,
              size: AppButtonSize.lg,
              isFullWidth: true,
            ),
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: AppButton(
              label: 'Registrarse',
              onPressed: () => setState(() => _isLogin = false),
              variant: AppButtonVariant.primary,
              backgroundColor: _isLogin ? Theme.of(context).colorScheme.surface : Theme.of(context).colorScheme.primary,
              foregroundColor: _isLogin ? Theme.of(context).colorScheme.onSurface : Theme.of(context).colorScheme.onPrimary,
              size: AppButtonSize.lg,
              isFullWidth: true,
            ),
          ),
          //Expanded(
          //  child: _buildTab(
          //    'Registrarse',
          //    !_isLogin,
          //    () => setState(() => _isLogin = false),
          //  ),
          //),
        ],
      ),
    );
  }

  Widget _buildTab(String text, bool isActive, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isActive
              ? Theme.of(context).colorScheme.surface
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: AppText(
            text,
            style: AppTextStyle.bodyLarge,
            color: isActive
                ? Theme.of(context).colorScheme.primary
                : Theme.of(
                    context,
                  ).colorScheme.onBackground.withOpacity(0.6),
          ),
        ),
      ),
    );
  }

  Widget _buildForm() {
    if (_isLogin) {
      return LoginForm(
        emailController: _emailController,
        passwordController: _passwordController,
        showPassword: _showPassword,
        onTogglePasswordVisibility: () => setState(() => _showPassword = !_showPassword),
        onForgotPassword: () {
          // TODO: Implement forgot password
        },
      );
    } else {
      return SignupForm(
        nameController: _nameController,
        emailController: _emailController,
        passwordController: _passwordController,
        passwordRepeatController: _passwordRepeatController,
        phoneController: _phoneController,
        addressController: _addressController,
        cityController: _cityController,
        stateController: _stateController,
        postalCodeController: _postalCodeController,
        websiteController: _websiteController,
        aboutController: _aboutController,
        showPassword: _showPassword,
        onTogglePasswordVisibility: () => setState(() => _showPassword = !_showPassword),
      );
    }
  }

  Widget _buildSocialButtons() {
    final authState = ref.watch(authControllerProvider);
    final isLoading = authState.isLoading;

    return Column(
      children: [
        AppButton(
          label: _isLogin ? 'Iniciar sesión' : 'Crear cuenta',
          onPressed: isLoading ? null : _handleAuth,
          variant: AppButtonVariant.primary,
          size: AppButtonSize.lg,
          isFullWidth: true,
          isLoading: isLoading,
        ),
        const SizedBox(height: AppSpacing.lg),
        Row(
          children: [
            const Expanded(child: AppDivider()),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: AppText(
                'o continúa con',
                style: AppTextStyle.bodyMedium,
                color:
                    Theme.of(context).colorScheme.onBackground.withOpacity(0.6),
              ),
            ),
            const Expanded(child: AppDivider()),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildSocialButton(
              'https://cdn-icons-png.flaticon.com/512/2991/2991148.png',
              isLoading ? null : _handleGoogleSignIn,
            ),
            const SizedBox(width: AppSpacing.lg),
            _buildSocialButton(
              'https://cdn-icons-png.flaticon.com/512/0/747.png',
              isLoading ? null : _handleAppleSignIn,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialButton(String iconUrl, VoidCallback? onPressed) {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withOpacity(0.1),
        ),
      ),
      child: IconButton(
        onPressed: onPressed == null ? null : () => onPressed(),
        icon: Image.network(iconUrl, width: 24, height: 24),
      ),
    );
  }

  Widget _buildFooter() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AppText(
          _isLogin ? '¿No tienes una cuenta?' : '¿Ya tienes una cuenta?',
          style: AppTextStyle.bodyMedium,
          color: Theme.of(context).colorScheme.onBackground.withOpacity(0.6),
        ),
        TextButton(
          onPressed: () => setState(() => _isLogin = !_isLogin),
          child: AppText(
            _isLogin ? 'Regístrate' : 'Inicia sesión',
            style: AppTextStyle.bodyMedium,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
      ],
    );
  }
}
