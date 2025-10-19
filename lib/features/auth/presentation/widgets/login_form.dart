import 'package:flutter/material.dart';
import 'package:fisioapp/core/design_system/spacing/app_spacing.dart';
import 'package:fisioapp/core/design_system/typography/app_typography.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_button.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_input.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_icon.dart';

class LoginForm extends StatefulWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool showPassword;
  final VoidCallback onTogglePasswordVisibility;
  final VoidCallback onForgotPassword;

  const LoginForm({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.showPassword,
    required this.onTogglePasswordVisibility,
    required this.onForgotPassword,
  });

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppInput(
          controller: widget.emailController,
          inputStyle: AppTextStyle.bodyMedium,
          inputWeight: AppFontWeight.regular,
          labelWeight: AppFontWeight.extraBold,
          labelStyle: AppTextStyle.titleSmall,
          borderWidth: 1.5,
          borderRadius: 12.0,
          borderColor: colorScheme.outlineVariant.withOpacity(0.3),
          focusedBorderColor: colorScheme.primary,
          backgroundColor: colorScheme.surfaceContainerLowest,
          variant: AppInputVariant.filled,
          hint: 'tucorreo@correo.com',
          label: 'Correo electrónico',
          prefixIcon: const AppIcon(icon: Icons.email_outlined),
          type: AppInputType.email,
          validator: (value) {
            if (value?.isEmpty ?? true) {
              return 'Por favor ingresa tu correo electrónico';
            }
            if (!value!.contains('@')) {
              return 'Por favor ingresa un correo electrónico válido';
            }
            return null;
          },
        ),
        const SizedBox(height: AppSpacing.lg),
        AppInput(
          controller: widget.passwordController,
          inputStyle: AppTextStyle.bodyMedium,
          inputWeight: AppFontWeight.regular,
          labelWeight: AppFontWeight.extraBold,
          labelStyle: AppTextStyle.titleSmall,
          borderWidth: 1.5,
          borderRadius: 12.0,
          borderColor: colorScheme.outlineVariant.withOpacity(0.3),
          focusedBorderColor: colorScheme.primary,
          backgroundColor: colorScheme.surfaceContainerLowest,
          variant: AppInputVariant.filled,
          hint: 'Contraseña',
          label: 'Contraseña',
          prefixIcon: const AppIcon(icon: Icons.lock_outline),
          type: widget.showPassword ? AppInputType.text : AppInputType.password,
          suffixIcon: IconButton(
            icon: AppIcon(
              icon: widget.showPassword ? Icons.visibility_off : Icons.visibility,
            ),
            onPressed: widget.onTogglePasswordVisibility,
          ),
          validator: (value) {
            if (value?.isEmpty ?? true) {
              return 'Por favor ingresa tu contraseña';
            }
            if (value!.length < 6) {
              return 'La contraseña debe tener al menos 6 caracteres';
            }
            return null;
          },
        ),
        const SizedBox(height: AppSpacing.lg),
        Align(
          alignment: Alignment.centerRight,
          child: AppButton(
            label: '¿Olvidaste tu contraseña?',
            size: AppButtonSize.sm,
            onPressed: widget.onForgotPassword,
            variant: AppButtonVariant.text,
          ),
        ),
      ],
    );
  }
} 