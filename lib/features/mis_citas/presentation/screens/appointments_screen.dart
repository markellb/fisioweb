import 'package:fisioapp/core/design_system/spacing/app_spacing.dart';
import 'package:fisioapp/core/design_system/typography/app_typography.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_avatar.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_button.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_card.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_chip.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_divider.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_icon.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_text.dart';
import 'package:fisioapp/core/supabase/models/appointment_model.dart';
import 'package:fisioapp/core/supabase/models/patient_model.dart';
import 'package:fisioapp/core/supabase/models/therapist_model.dart';
import 'package:fisioapp/core/supabase/providers/appointment_provider.dart';
import 'package:fisioapp/core/supabase/providers/patient_provider.dart';
import 'package:fisioapp/core/supabase/providers/therapist_provider.dart';
import 'package:fisioapp/data/providers/appointments_provider.dart';
import 'package:fisioapp/data/startup_data.dart';
import 'package:fisioapp/models/appointment.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AppointmentsScreen extends ConsumerStatefulWidget {
  const AppointmentsScreen({super.key});

  @override
  ConsumerState<AppointmentsScreen> createState() => _AppointmentsScreenState();
}

class _AppointmentsScreenState extends ConsumerState<AppointmentsScreen> {
  bool showUpcoming = true;

  List<Appointment> get filteredAppointments {
    List<Appointment> appointments = ref.watch(appointmentsProvider);
    //print('appointments length: ${appointments.length}');
    appointments = appointments.where((a) => a.pacient.id == myID).toList();
    //print('appointments length: ${appointments.length}');
    final now = DateTime.now();
    return appointments.where((a) {
      return showUpcoming ? a.dateTime.isAfter(now) : a.dateTime.isBefore(now);
    }).toList();
  }

  Color _statusColor(AppointmentStatus status) {
    switch (status) {
      case AppointmentStatus.confirmada:
        return Colors.green;
      case AppointmentStatus.pendiente:
        return Colors.orange;
      case AppointmentStatus.cancelada:
        return Colors.red;
      case AppointmentStatus.libre:
        return Colors.blue;
      case AppointmentStatus.realizada:
        return Colors.grey;
    }
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} ${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final now = DateTime.now();

    PatientModel patient = ref.watch(patientNotifierProvider).first;
    String myID = patient.id;
    print('myID: $myID, ${patient.name}, ${patient.lastName}');

    List<AppointmentModel> appointments = ref
        .read(appointmentNotifierProvider.notifier)
        .getAppointmentsByPacient(myID);

    print('appointments length: ${appointments.length}');

    appointments = appointments.where((a) {
      return showUpcoming ? a.dateTime.isAfter(now) : a.dateTime.isBefore(now);
    }).toList();

    print('appointments length: ${appointments.length}');

    return Scaffold(
      appBar: AppBar(
        title: const AppText(
          'Mis Citas',
          style: AppTextStyle.titleLarge,
          fontWeight: AppFontWeight.bold,
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppChip(
                  label: 'Próximas',
                  backgroundColor: colorScheme.primary,
                  isSelected: showUpcoming,
                  isEnabled: true,
                  onSelected: (_) => setState(() => showUpcoming = true),
                  isFullyRounded: true,
                ),
                const SizedBox(width: AppSpacing.md),
                AppChip(
                  label: 'Pasadas',
                  isSelected: !showUpcoming,
                  onSelected: (_) => setState(() => showUpcoming = false),
                  isFullyRounded: true,
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: appointments.length,
              itemBuilder: (context, index) {
                final appt = appointments[index];

                TherapistModel? therapist = ref.read(therapistNotifierProvider.notifier).getTherapistById(appt.therapistId);

                
                return AppCard(
                  variant: AppCardVariant.elevated,
                  borderWidth: 0,
                  borderColor: colorScheme.surfaceContainerLowest,
                  shadowColor: Colors.grey.withOpacity(
                    0.2,
                  ), // Custom shadow color
                  shadowBlurRadius: 5, // More blurry shadow
                  shadowOffset: const Offset(
                    0,
                    4,
                  ), // Shadow offset down by 4 pixels
                  elevation: 2.0, // More intense shadow
                  backgroundColor: colorScheme.surfaceContainerLowest,
                  borderRadius: 10,
                  margin: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      spacing: AppSpacing.lg,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            AppAvatar(
                            size: AppAvatarSize.md,
                            imageUrl: ref.read(therapistNotifierProvider.notifier).getProfileImageUrl(therapist!),
                            //assetImage: therapist.profileImage,
                          ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppText(
                                    '${therapist!.name} ${therapist.lastName}',
                                    style: AppTextStyle.bodyMedium,
                                    fontWeight: AppFontWeight.semiBold,
                                  ),
                                  AppText(
                                    appt.specialty,
                                    style: AppTextStyle.bodyMedium,
                                    fontWeight: AppFontWeight.extraLight,
                                  ),
                                  //const SizedBox(height: AppSpacing.xs),
                                ],
                              ),
                            ),
                            AppChip(
                              backgroundColor: _statusColor(
                                AppointmentStatus.values.byName(appt.status),
                              ).withOpacity(0.1),
                              isFullyRounded: true,
                              showBorder: false,
                              child: AppText(
                                appt.status,
                                style: AppTextStyle.bodyMedium,
                                fontWeight: AppFontWeight.bold,
                                color: _statusColor(AppointmentStatus.values.byName(appt.status)),
                              ),
                            ),
                          ],
                        ),
                        AppDivider(),
                        Column(
                          spacing: AppSpacing.xs,
                          children: [
                            Row(
                              children: [
                                AppIcon(
                                  icon: Icons.calendar_today,
                                  size: AppIconSize.sm,
                                  color: colorScheme.primary,
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                AppText(
                                  _formatDateTime(appt.dateTime),
                                  style: AppTextStyle.bodyMedium,
                                  fontWeight: AppFontWeight.bold,
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                AppIcon(
                                  icon: Icons.location_on_outlined,
                                  size: AppIconSize.sm,
                                  color: colorScheme.primary,
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                AppText(
                                  therapist.address!,
                                  style: AppTextStyle.bodyMedium,
                                  fontWeight: AppFontWeight.extraLight,
                                ),
                              ],
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: AppSpacing.md,
                          children: [
                            AppButton(
                              label: 'Reprogramar',
                              variant: AppButtonVariant.primary,
                              backgroundColor: colorScheme.primary.withOpacity(
                                0.3,
                              ),
                              foregroundColor: colorScheme.onPrimary,
                              size: AppButtonSize.md,
                              onPressed: () {},
                            ),
                            AppButton(
                              label: 'Cancelar',
                              variant: AppButtonVariant.error,
                              backgroundColor: colorScheme.error.withOpacity(
                                0.3,
                              ),
                              foregroundColor: colorScheme.onError,
                              size: AppButtonSize.md,
                              onPressed: () {},
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
