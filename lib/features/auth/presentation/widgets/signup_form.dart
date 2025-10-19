import 'package:fisioapp/core/design_system/widgets/basics/app_divider.dart';
import 'package:flutter/material.dart';
import 'package:fisioapp/core/design_system/spacing/app_spacing.dart';
import 'package:fisioapp/core/design_system/typography/app_typography.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_input.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_icon.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_text.dart';

class SignupForm extends StatefulWidget {
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController passwordRepeatController;
  final TextEditingController phoneController;
  final TextEditingController addressController;
  final TextEditingController cityController;
  final TextEditingController stateController;
  final TextEditingController postalCodeController;
  final TextEditingController websiteController;
  final TextEditingController aboutController;
  final bool showPassword;
  final VoidCallback onTogglePasswordVisibility;

  const SignupForm({
    super.key,
    required this.nameController,
    required this.emailController,
    required this.passwordController,
    required this.passwordRepeatController,
    required this.phoneController,
    required this.addressController,
    required this.cityController,
    required this.stateController,
    required this.postalCodeController,
    required this.websiteController,
    required this.aboutController,
    required this.showPassword,
    required this.onTogglePasswordVisibility,
  });

  @override
  State<SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends State<SignupForm> {
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppDivider(),
        const SizedBox(height: AppSpacing.lg),
        AppText(
          'Datos de inicio de sesión',
          style: AppTextStyle.bodyLarge,
          color: Theme.of(context).colorScheme.onBackground.withOpacity(0.6),
        ),
        const SizedBox(height: AppSpacing.lg),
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
        Row(
          children: [
            Expanded(
              child: AppInput(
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
                type: widget.showPassword
                    ? AppInputType.text
                    : AppInputType.password,
                suffixIcon: IconButton(
                  icon: AppIcon(
                    icon: widget.showPassword
                        ? Icons.visibility_off
                        : Icons.visibility,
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
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: AppInput(
                controller: widget.passwordRepeatController,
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
                hint: 'Repite tu contraseña',
                label: 'Repite tu contraseña',
                prefixIcon: const AppIcon(icon: Icons.lock_outline),
                type: widget.showPassword
                    ? AppInputType.text
                    : AppInputType.password,
                suffixIcon: IconButton(
                  icon: AppIcon(
                    icon: widget.showPassword
                        ? Icons.visibility_off
                        : Icons.visibility,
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
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xl),
        AppDivider(),
        const SizedBox(height: AppSpacing.lg),
        AppText(
          'Datos visibles para los clientes',
          style: AppTextStyle.bodyLarge,
          color: Theme.of(context).colorScheme.onBackground.withOpacity(0.6),
        ),
        const SizedBox(height: AppSpacing.lg),
        Row(
          children: [
            Expanded(
              child: AppInput(
                controller: widget.nameController,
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
                hint: 'Nombre de la empresa que quieres mostrar a los clientes',
                label: 'Nombre de la empresa',
                prefixIcon: const AppIcon(icon: Icons.person_outline),
                type: AppInputType.text,
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'Por favor ingresa el nombre de la empresa';
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: AppInput(
                controller: widget.phoneController,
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
                hint: 'Teléfono de la empresa',
                label: 'Teléfono de la empresa',
                prefixIcon: const AppIcon(icon: Icons.phone_outlined),
                type: AppInputType.number,
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'Por favor ingresa el teléfono de la empresa';
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: AppInput(
                controller: widget.websiteController,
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
                hint: 'Sitio web de la empresa',
                label: 'Sitio web de la empresa',
                prefixIcon: const AppIcon(icon: Icons.wb_cloudy_outlined),
                type: AppInputType.text,
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'Por favor ingresa el sitio web de la empresa';
                  }
                  return null;
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        AppInput(
          controller: widget.addressController,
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
          hint: 'Dirección de la empresa',
          label: 'Dirección de la empresa',
          prefixIcon: const AppIcon(icon: Icons.location_on_outlined),
          type: AppInputType.text,
          validator: (value) {
            if (value?.isEmpty ?? true) {
              return 'Por favor ingresa la dirección de la empresa';
            }
            return null;
          },
        ),
        const SizedBox(height: AppSpacing.lg),
        Row(
          children: [
            Expanded(
              child: AppInput(
                controller: widget.cityController,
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
                hint: 'Ciudad de la empresa',
                label: 'Ciudad de la empresa',
                prefixIcon: const AppIcon(icon: Icons.location_on_outlined),
                type: AppInputType.text,
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'Por favor ingresa la ciudad de la empresa';
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: AppInput(
                controller: widget.stateController,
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
                hint: 'País de la empresa',
                label: 'País de la empresa',
                prefixIcon: const AppIcon(icon: Icons.location_on_outlined),
                type: AppInputType.text,
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'Por favor ingresa el país de la empresa';
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: AppInput(
                controller: widget.postalCodeController,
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
                hint: 'Código postal de la empresa',
                label: 'Código postal de la empresa',
                prefixIcon: const AppIcon(icon: Icons.code),
                type: AppInputType.number,
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'Por favor ingresa el código postal de la empresa';
                  }
                  return null;
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        AppInput(
          controller: widget.aboutController,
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
          hint: 'Acerca de la empresa',
          label: 'Acerca de la empresa',
          prefixIcon: const AppIcon(icon: Icons.info_outlined),
          type: AppInputType.multiline,
          maxLines: null,
          validator: (value) {
            if (value?.isEmpty ?? true) {
              return 'Por favor ingresa el acerca de la empresa';
            }
            return null;
          },
        ),
        const SizedBox(height: AppSpacing.lg),
      ],
    );
  }
}
