import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../../../core/design_system/spacing/app_spacing.dart';
import '../../../../core/design_system/typography/app_typography.dart';
import '../../../../core/design_system/widgets/basics/app_text.dart';
import 'package:go_router/go_router.dart';
import '../../../../models/appointment.dart';

class DateTimeSelector extends StatefulWidget {
  final Function(DateTime date, String time) onDateTimeSelected;
  final List<Appointment> therapistAppointments;
  final DateTime? initialDate;
  final String? initialTime;

  const DateTimeSelector({
    super.key,
    required this.onDateTimeSelected,
    required this.therapistAppointments,
    this.initialDate,
    this.initialTime,
  });

  @override
  State<DateTimeSelector> createState() => _DateTimeSelectorState();
}

class _DateTimeSelectorState extends State<DateTimeSelector> {
  DateTime? selectedDate;
  String? selectedTime;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  void initState() {
    super.initState();
    selectedDate = widget.initialDate;
    selectedTime = widget.initialTime;
    _selectedDay = widget.initialDate;
    _focusedDay = widget.initialDate ?? DateTime.now();
  }

  List<DateTime> generateDates() {
    final dates = <DateTime>[];
    final today = DateTime.now();

    // Get unique dates from appointments
    final uniqueDates = widget.therapistAppointments
        .map((appointment) => DateTime(
            appointment.dateTime.year,
            appointment.dateTime.month,
            appointment.dateTime.day))
        .toSet()
        .toList();

    // Sort dates
    uniqueDates.sort((a, b) => a.compareTo(b));

    // Filter dates that are in the future and have at least one free time slot
    dates.addAll(uniqueDates.where((date) {
      if (date.isBefore(today)) return false;
      
      // Check if there's at least one free time slot for this date
      final hasFreeSlot = widget.therapistAppointments.any((appointment) =>
          appointment.dateTime.year == date.year &&
          appointment.dateTime.month == date.month &&
          appointment.dateTime.day == date.day &&
          appointment.status == AppointmentStatus.libre);
      
      return hasFreeSlot;
    }));

    return dates;
  }

  List<Map<String, dynamic>> getAvailableTimesForDate(DateTime date) {
    return widget.therapistAppointments
        .where((appointment) =>
            appointment.dateTime.year == date.year &&
            appointment.dateTime.month == date.month &&
            appointment.dateTime.day == date.day)
        .map((appointment) => {
              'time': '${appointment.dateTime.hour.toString().padLeft(2, '0')}:${appointment.dateTime.minute.toString().padLeft(2, '0')}',
              'status': appointment.status,
              'dateTime': appointment.dateTime,
            })
        .toList();
  }

  Color getTimeSlotColor(AppointmentStatus status, bool isSelected, ColorScheme colorScheme) {
    if (isSelected) return colorScheme.primary;
    
    switch (status) {
      case AppointmentStatus.libre:
        return colorScheme.surface;
      case AppointmentStatus.confirmada:
        return colorScheme.surface;
      case AppointmentStatus.pendiente:
        return colorScheme.surface;
      case AppointmentStatus.cancelada:
        return colorScheme.surface;
      case AppointmentStatus.realizada:
        return colorScheme.surface;
    }
  }

  Color getTimeSlotTextColor(AppointmentStatus status, bool isSelected, ColorScheme colorScheme) {
    if (isSelected) return colorScheme.onPrimary;
    
    switch (status) {
      case AppointmentStatus.libre:
        return colorScheme.onSurface;
      case AppointmentStatus.confirmada:
        return colorScheme.error;
      case AppointmentStatus.pendiente:
        return colorScheme.error;
      case AppointmentStatus.cancelada:
        return colorScheme.error;
      case AppointmentStatus.realizada:
        return colorScheme.error;
    }
  }

  bool isTimeSlotSelectable(AppointmentStatus status) {
    return status == AppointmentStatus.libre;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final dates = generateDates();

    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.lg, vertical: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        spacing: AppSpacing.lg,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                'Elige una fecha',
                style: AppTextStyle.titleMedium,
                fontWeight: AppFontWeight.semiBold,
              ),
              SizedBox(height: AppSpacing.lg),
              Container(
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius: BorderRadius.circular(AppSpacing.borderRadiusMd),
                  boxShadow: AppSpacing.shadowSm,
                ),
                child: TableCalendar(
                  firstDay: DateTime.now(),
                  lastDay: DateTime.now().add(const Duration(days: 45)),
                  focusedDay: _focusedDay,
                  selectedDayPredicate: (day) {
                    return isSameDay(_selectedDay, day);
                  },
                  calendarFormat: CalendarFormat.month,
                  startingDayOfWeek: StartingDayOfWeek.monday,
                  calendarStyle: CalendarStyle(
                    selectedDecoration: BoxDecoration(
                      color: colorScheme.primary,
                      shape: BoxShape.circle,
                    ),
                    todayDecoration: BoxDecoration(
                      color: colorScheme.primary.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    outsideDaysVisible: false,
                    disabledTextStyle: TextStyle(
                      color: colorScheme.error.withOpacity(0.5),
                    ),
                    weekendTextStyle: TextStyle(
                      color: colorScheme.error.withOpacity(0.5),
                    ),
                  ),
                  headerStyle: HeaderStyle(
                    formatButtonVisible: false,
                    titleCentered: true,
                    titleTextStyle: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(
                              color: colorScheme.onSurface,
                              fontWeight: FontWeight.w600,
                            ) ??
                        const TextStyle(),
                  ),
                  enabledDayPredicate: (day) {
                    return dates.any((date) =>
                        date.year == day.year &&
                        date.month == day.month &&
                        date.day == day.day);
                  },
                  onDaySelected: (selectedDay, focusedDay) {
                    final isAvailable = dates.any((date) =>
                        date.year == selectedDay.year &&
                        date.month == selectedDay.month &&
                        date.day == selectedDay.day);

                    if (isAvailable) {
                      setState(() {
                        _selectedDay = selectedDay;
                        _focusedDay = focusedDay;
                        selectedDate = selectedDay;
                        selectedTime = null;
                      });
                    }
                  },
                  onPageChanged: (focusedDay) {
                    _focusedDay = focusedDay;
                  },
                ),
              ),
            ],
          ),
          AppText(
            'Horas disponibles',
            style: AppTextStyle.titleMedium,
            fontWeight: AppFontWeight.semiBold,
          ),
          if (selectedDate != null)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: getAvailableTimesForDate(selectedDate!).map((timeSlot) {
                    final isSelected = selectedTime == timeSlot['time'];
                    final isSelectable = isTimeSlotSelectable(timeSlot['status']);
                    
                    return InkWell(
                      onTap: isSelectable ? () {
                        setState(() {
                          selectedTime = timeSlot['time'];
                        });
                        if (selectedDate != null && selectedTime != null) {
                          widget.onDateTimeSelected(selectedDate!, selectedTime!);
                        }
                      } : null,
                      borderRadius:
                          BorderRadius.circular(AppSpacing.borderRadiusSm),
                      child: Container(
                        width: (MediaQuery.of(context).size.width -
                                (AppSpacing.lg * 2) -
                                (AppSpacing.sm * 2)) /
                            3,
                        height: 40,
                        decoration: BoxDecoration(
                          color: getTimeSlotColor(
                            timeSlot['status'],
                            isSelected,
                            colorScheme,
                          ),
                          borderRadius:
                              BorderRadius.circular(AppSpacing.borderRadiusSm),
                          boxShadow: AppSpacing.shadowSm,
                        ),
                        child: Center(
                          child: AppText(
                            timeSlot['time'],
                            style: AppTextStyle.bodyMedium,
                            color: getTimeSlotTextColor(
                              timeSlot['status'],
                              isSelected,
                              colorScheme,
                            ),
                            fontWeight: AppFontWeight.medium,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
        ],
      ),
    );
  }
} 