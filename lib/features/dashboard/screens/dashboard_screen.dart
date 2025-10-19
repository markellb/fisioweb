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
import 'package:syncfusion_flutter_calendar/calendar.dart' as sf;

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  late sf.CalendarController _calendarController;

  @override
  void initState() {
    super.initState();
    _calendarController = sf.CalendarController();
  }

  @override
  void dispose() {
    _calendarController.dispose();
    super.dispose();
  }

  sf.CalendarDataSource _getCalendarDataSource() {
    final List<sf.Appointment> appointments = <sf.Appointment>[];
    final DateTime today = DateTime.now();
    final DateTime startTime =
        DateTime(today.year, today.month, today.day, 9, 0, 0);
    final DateTime endTime = startTime.add(const Duration(hours: 1));

    // Añadir algunas citas de ejemplo
    appointments.add(sf.Appointment(
      startTime: startTime,
      endTime: endTime,
      subject: 'Cita con Juan Pérez',
      color: Colors.blue,
    ));

    appointments.add(sf.Appointment(
      startTime: startTime.add(const Duration(days: 1, hours: 2)),
      endTime: startTime.add(const Duration(days: 1, hours: 3)),
      subject: 'Cita con María García',
      color: Colors.green,
    ));

    appointments.add(sf.Appointment(
      startTime: startTime.add(const Duration(days: 2, hours: 1)),
      endTime: startTime.add(const Duration(days: 2, hours: 2)),
      subject: 'Cita con Carlos López',
      color: Colors.orange,
    ));

    return _AppointmentDataSource(appointments);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppText('Dashboard',
                  style: AppTextStyle.titleLarge,
                  fontWeight: AppFontWeight.bold),
              const SizedBox(height: AppSpacing.lg),

              // Tarjetas de estadísticas
              Row(
                children: [
                  Expanded(
                    child: AppCard(
                      backgroundColor: colorScheme.surfaceContainerLowest,
                      borderRadius: AppSpacing.borderRadiusMd,
                      padding: const EdgeInsets.all(AppSpacing.md),
                      borderColor: colorScheme.outlineVariant,
                      child: Column(
                        children: [
                          AppText('4',
                              style: AppTextStyle.titleMedium,
                              color: colorScheme.primary,
                              fontWeight: AppFontWeight.bold),
                          const SizedBox(height: AppSpacing.xs),
                          AppText('Citas hoy',
                              style: AppTextStyle.bodyLarge,
                              fontWeight: AppFontWeight.bold,
                              textAlign: TextAlign.center),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: AppCard(
                      backgroundColor: colorScheme.surfaceContainerLowest,
                      borderRadius: AppSpacing.borderRadiusMd,
                      padding: const EdgeInsets.all(AppSpacing.md),
                      borderColor: colorScheme.outlineVariant,
                      child: Column(
                        children: [
                          AppText('20',
                              style: AppTextStyle.titleMedium,
                              color: colorScheme.primary,
                              fontWeight: AppFontWeight.bold),
                          const SizedBox(height: AppSpacing.xs),
                          AppText('Citas esta semana',
                              style: AppTextStyle.bodyLarge,
                              fontWeight: AppFontWeight.bold,
                              textAlign: TextAlign.center),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: AppCard(
                      backgroundColor: colorScheme.surfaceContainerLowest,
                      borderRadius: AppSpacing.borderRadiusMd,
                      padding: const EdgeInsets.all(AppSpacing.md),
                      borderColor: colorScheme.outlineVariant,
                      child: Column(
                        children: [
                          AppText('560 €',
                              style: AppTextStyle.titleMedium,
                              color: colorScheme.primary,
                              fontWeight: AppFontWeight.bold),
                          const SizedBox(height: AppSpacing.xs),
                          AppText('Ingresados este mes',
                              style: AppTextStyle.bodyLarge,
                              fontWeight: AppFontWeight.bold,
                              textAlign: TextAlign.center),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: AppCard(
                      backgroundColor: colorScheme.surfaceContainerLowest,
                      borderRadius: AppSpacing.borderRadiusMd,
                      padding: const EdgeInsets.all(AppSpacing.md),
                      borderColor: colorScheme.outlineVariant,
                      child: Column(
                        children: [
                          AppText('1560 €',
                              style: AppTextStyle.titleMedium,
                              color: colorScheme.primary,
                              fontWeight: AppFontWeight.bold),
                          const SizedBox(height: AppSpacing.xs),
                          AppText('Pendientes',
                              style: AppTextStyle.bodyLarge,
                              fontWeight: AppFontWeight.bold,
                              textAlign: TextAlign.center),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),

              // Tabla de citas de hoy
              AppCard(
                backgroundColor: colorScheme.surfaceContainerLowest,
                borderRadius: AppSpacing.borderRadiusMd,
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AppText('Citas de hoy',
                          style: AppTextStyle.titleMedium,
                          fontWeight: AppFontWeight.bold),
                      const SizedBox(height: AppSpacing.md),
                                             SizedBox(
                         height: 300, // Altura fija para la tabla
                         child: SingleChildScrollView(
                           scrollDirection: Axis.horizontal,
                           child: DataTable(
                            border: TableBorder.all(
                                color: colorScheme.outlineVariant),
                            headingRowColor:
                                MaterialStateProperty.all(colorScheme.primary),
                            columns: [
                              DataColumn(
                                  label: AppText('Hora',
                                      style: AppTextStyle.bodyMedium,
                                      color: colorScheme.onPrimary)),
                              DataColumn(
                                  label: AppText('Profesional',
                                      style: AppTextStyle.bodyMedium,
                                      color: colorScheme.onPrimary)),
                              DataColumn(
                                  label: AppText('Sala',
                                      style: AppTextStyle.bodyMedium,
                                      color: colorScheme.onPrimary)),
                              DataColumn(
                                  label: AppText('Paciente',
                                      style: AppTextStyle.bodyMedium,
                                      color: colorScheme.onPrimary)),
                              DataColumn(
                                  label: AppText('Tratamiento',
                                      style: AppTextStyle.bodyMedium,
                                      color: colorScheme.onPrimary)),
                            ],
                            rows: [
                              DataRow(
                                  color: MaterialStateProperty.all(
                                      colorScheme.surfaceContainerLowest),
                                  cells: [
                                    DataCell(AppText('10:00',
                                        style: AppTextStyle.bodySmall)),
                                    DataCell(AppText('Juan Perez',
                                        style: AppTextStyle.bodySmall)),
                                    DataCell(AppText('Sala 1',
                                        style: AppTextStyle.bodySmall)),
                                    DataCell(AppText('Paciente 1',
                                        style: AppTextStyle.bodySmall)),
                                    DataCell(AppText('Tratamiento 1',
                                        style: AppTextStyle.bodySmall)),
                                  ]),
                              DataRow(
                                  color: MaterialStateProperty.all(
                                      colorScheme.surfaceContainerLow),
                                  cells: [
                                    DataCell(AppText('11:30',
                                        style: AppTextStyle.bodySmall)),
                                    DataCell(AppText('María García',
                                        style: AppTextStyle.bodySmall)),
                                    DataCell(AppText('Sala 2',
                                        style: AppTextStyle.bodySmall)),
                                    DataCell(AppText('Paciente 2',
                                        style: AppTextStyle.bodySmall)),
                                    DataCell(AppText('Tratamiento 2',
                                        style: AppTextStyle.bodySmall)),
                                  ]),
                              DataRow(
                                  color: MaterialStateProperty.all(
                                      colorScheme.surfaceContainerLowest),
                                  cells: [
                                    DataCell(AppText('14:00',
                                        style: AppTextStyle.bodySmall)),
                                    DataCell(AppText('Carlos López',
                                        style: AppTextStyle.bodySmall)),
                                    DataCell(AppText('Sala 1',
                                        style: AppTextStyle.bodySmall)),
                                    DataCell(AppText('Paciente 3',
                                        style: AppTextStyle.bodySmall)),
                                    DataCell(AppText('Tratamiento 3',
                                        style: AppTextStyle.bodySmall)),
                                  ]),
                              DataRow(
                                  color: MaterialStateProperty.all(
                                      colorScheme.surfaceContainerLow),
                                  cells: [
                                    DataCell(AppText('16:30',
                                        style: AppTextStyle.bodySmall)),
                                    DataCell(AppText('Ana Martínez',
                                        style: AppTextStyle.bodySmall)),
                                    DataCell(AppText('Sala 3',
                                        style: AppTextStyle.bodySmall)),
                                    DataCell(AppText('Paciente 4',
                                        style: AppTextStyle.bodySmall)),
                                    DataCell(AppText('Tratamiento 4',
                                        style: AppTextStyle.bodySmall)),
                                                                     ]),
                             ],
                           ),
                         ),
                       ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),

              // Calendario semanal
              AppCard(
                backgroundColor: colorScheme.surfaceContainerLowest,
                borderRadius: AppSpacing.borderRadiusMd,
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AppText('Vista semanal',
                          style: AppTextStyle.titleMedium,
                          fontWeight: AppFontWeight.bold),
                      const SizedBox(height: AppSpacing.md),
                      SizedBox(
                        height: 500, // Altura fija para el calendario
                        child: sf.SfCalendar(
                          controller: _calendarController,
                          view: sf.CalendarView.week,
                          dataSource: _getCalendarDataSource(),
                          firstDayOfWeek: 1,
                          cellBorderColor: colorScheme.outlineVariant,
                          todayHighlightColor: colorScheme.primary,
                          todayTextStyle: TextStyle(
                            color: colorScheme.onPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                          showWeekNumber: true,
                          allowDragAndDrop: false,
                          allowViewNavigation: false,
                          allowAppointmentResize: false,
                          timeSlotViewSettings: sf.TimeSlotViewSettings(
                            timeIntervalHeight: 60,
                            timeFormat: 'HH:mm',
                            dayFormat: 'EEE',
                            timeInterval: Duration(minutes: 30),
                            startHour: 8,
                            endHour: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xl), // Espacio final
            ],
          ),
        ),
      ),
    );
  }
}

class _AppointmentDataSource extends sf.CalendarDataSource {
  _AppointmentDataSource(List<sf.Appointment> source) {
    appointments = source;
  }
}
