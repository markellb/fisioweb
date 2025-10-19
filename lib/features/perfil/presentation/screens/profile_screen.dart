import 'package:fisioapp/core/supabase/models/patient_model.dart';
import 'package:fisioapp/core/supabase/providers/patient_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fisioapp/core/design_system/spacing/app_spacing.dart';
import 'package:fisioapp/core/design_system/typography/app_typography.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_text.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_avatar.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_button.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        backgroundColor: colorScheme.surface,
        elevation: 0,
        title: const AppText(
          'Mi Perfil',
          style: AppTextStyle.titleLarge,
          fontWeight: AppFontWeight.bold,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.xxl * 2,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileHeader(colorScheme),
            const SizedBox(height: AppSpacing.xl),
            _buildSettings(colorScheme),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(ColorScheme colorScheme) {

    List<PatientModel> patients = ref.watch(patientNotifierProvider);
    print("🏥 EntryPoint - patients count: ${patients.length}");
    
    if (patients.isNotEmpty) {
      print("🏥 EntryPoint - First patient: ${patients.first.name} (${patients.first.email}) ${patients.first.profileImage}");
    } else {
      print("🏥 EntryPoint - No patients found");
    }
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          tileColor: colorScheme.surfaceContainerLowest,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.md),
            side: BorderSide(
              color: colorScheme.surface,
              width: 1,
            ),
          ),
          //contentPadding: const EdgeInsets.all(AppSpacing.md),
          leading: AppAvatar(
            size: AppAvatarSize.md,
            variant: AppAvatarVariant.circular,
            imageUrl: ref.read(patientNotifierProvider.notifier).getProfileImageUrl(patients.first),
            assetImage: 'assets/images/therapists/patient.jpg',
          ),
          title: AppText(
            patients.first.name + ' ' + patients.first.lastName,
            style: AppTextStyle.bodyMedium,
            fontWeight: AppFontWeight.semiBold,
          ),
          subtitle: AppText(
            patients.first.email,
            style: AppTextStyle.bodySmall,
            fontWeight: AppFontWeight.regular,
          ),
          trailing: AppButton(
            label: 'Editar',
            variant: AppButtonVariant.primary,
            onPressed: () {
              // TODO: Navigate to edit profile screen
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSettings(ColorScheme colorScheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSettingsSection(
          colorScheme: colorScheme,
          title: 'Notificaciones',
          children: [
            SwitchListTile(
              tileColor: colorScheme.surfaceContainerLowest,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.md),
                side: BorderSide(
                  color: colorScheme.surface,
                  width: 1,
                ),
              ),
              title: const AppText(
                'Recordatorios de citas',
                style: AppTextStyle.bodyMedium,
                fontWeight: AppFontWeight.semiBold,
              ),
              subtitle: const AppText(
                'Recibe notificaciones de tus próximas citas',
                style: AppTextStyle.bodySmall,
                fontWeight: AppFontWeight.regular,
              ),
              value: true,
              onChanged: (value) {
                // TODO: Implement notification settings
              },
            ),
            SwitchListTile(
              tileColor: colorScheme.surfaceContainerLowest,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.md),
                side: BorderSide(
                  color: colorScheme.surface,
                  width: 1,
                ),
              ),
              title: const AppText(
                'Actualizaciones de ejercicios',
                style: AppTextStyle.bodyMedium,
                fontWeight: AppFontWeight.semiBold,
              ),
              subtitle: const AppText(
                'Recibe notificaciones de nuevos ejercicios',
                style: AppTextStyle.bodySmall,
                fontWeight: AppFontWeight.regular,
              ),
              value: true,
              onChanged: (value) {
                // TODO: Implement notification settings
              },
            ),
          ],
        ),
        _buildSettingsSection(
          colorScheme: colorScheme,
          title: 'Privacidad',
          children: [
            SwitchListTile(
              tileColor: colorScheme.surfaceContainerLowest,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.md),
                side: BorderSide(
                  color: colorScheme.surface,
                  width: 1,
                ),
              ),
              title: const AppText(
                'Compartir datos médicos',
                style: AppTextStyle.bodyMedium,
                fontWeight: AppFontWeight.semiBold,
              ),
              subtitle: const AppText(
                'Permite a los fisioterapeutas ver tu información médica',
                style: AppTextStyle.bodySmall,
                fontWeight: AppFontWeight.regular,
              ),
              value: true,
              onChanged: (value) {
                // TODO: Implement privacy settings
              },
            ),
          ],
        ),
        _buildSettingsSection(
          colorScheme: colorScheme,
          title: 'Preferencias',
          children: [
            ListTile(
              tileColor: colorScheme.surfaceContainerLowest,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.md),
                side: BorderSide(
                  color: colorScheme.surface,
                  width: 1,
                ),
              ),
              leading: const Icon(Icons.language),
              title: const AppText(
                'Idioma',
                style: AppTextStyle.bodyMedium,
                fontWeight: AppFontWeight.semiBold,
              ),
              subtitle: const AppText(
                'Español',
                style: AppTextStyle.bodySmall,
                fontWeight: AppFontWeight.regular,
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                // TODO: Implement language selection
              },
            ),
            ListTile(
              tileColor: colorScheme.surfaceContainerLowest,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.md),
                side: BorderSide(
                  color: colorScheme.surface,
                  width: 1,
                ),
              ),
              leading: const Icon(Icons.dark_mode),
              title: const AppText(
                'Tema',
                style: AppTextStyle.bodyMedium,
                fontWeight: AppFontWeight.semiBold,
              ),
              subtitle: const AppText(
                'Sistema',
                style: AppTextStyle.bodySmall,
                fontWeight: AppFontWeight.regular,
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                // TODO: Implement theme selection
              },
            ),
          ],
        ),
        _buildSettingsSection(
          colorScheme: colorScheme,
          title: 'Seguridad',
          children: [
            ListTile(
              tileColor: colorScheme.surfaceContainerLowest,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.md),
                side: BorderSide(
                  color: colorScheme.surface,
                  width: 1,
                ),
              ),
              leading: const Icon(Icons.lock_outline),
              title: const AppText(
                'Cambiar contraseña',
                style: AppTextStyle.bodyMedium,
                fontWeight: AppFontWeight.semiBold,
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                // TODO: Implement password change
              },
            ),
            ListTile(
              tileColor: colorScheme.surfaceContainerLowest,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.md),
                side: BorderSide(
                  color: colorScheme.surface,
                  width: 1,
                ),
              ),
              leading: const Icon(Icons.credit_card),
              title: const AppText(
                'Gestionar métodos de pago',
                style: AppTextStyle.bodyMedium,
                fontWeight: AppFontWeight.semiBold,
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                // TODO: Navigate to payment methods screen
              },
            ),
            ListTile(
              tileColor: colorScheme.surfaceContainerLowest,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.md),
                side: BorderSide(
                  color: colorScheme.surface,
                  width: 1,
                ),
              ),
              leading:
                  Icon(Icons.delete_outline_rounded, color: colorScheme.error),
              title: AppText(
                'Eliminar cuenta',
                style: AppTextStyle.bodyMedium,
                fontWeight: AppFontWeight.semiBold,
                color: colorScheme.error,
              ),
              trailing: Icon(Icons.chevron_right, color: colorScheme.error),
              onTap: () {
                // TODO: Navigate to payment methods screen
              },
            ),
          ],
        ),
        Center(
          child: AppButton(
            onPressed: _logout,
            label: 'Cerrar sesión',
            variant: AppButtonVariant.secondary,
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
      ],
    );
  }

  Widget _buildSettingsSection({
    required ColorScheme colorScheme,
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          title,
          style: AppTextStyle.titleMedium,
          fontWeight: AppFontWeight.semiBold,
        ),
        const SizedBox(height: AppSpacing.md),
        ...children,
        const SizedBox(height: AppSpacing.xl),
      ],
    );
  }

  void _logout() {
    // TODO: Implement logout logic
  }
}
