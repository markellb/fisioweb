import 'package:fisioapp/core/design_system/widgets/basics/app_button.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_icon.dart';
import 'package:fisioapp/core/dialog_selection_page/widgets/multi_page_selector_screen.dart';
import 'package:fisioapp/core/supabase/models/therapist_model.dart';
import 'package:fisioapp/data/providers/appointments_provider.dart';
import 'package:fisioapp/data/startup_data.dart';
import 'package:fisioapp/features/reservar/presentation/widgets/cuestionario_reserva.dart';
import 'package:fisioapp/models/appointment.dart';
import 'package:fisioapp/models/question_page.dart';
import 'package:fisioapp/models/question_option.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../../../models/therapist.dart';
import '../../../../core/design_system/spacing/app_spacing.dart';
import '../../../../core/design_system/typography/app_typography.dart';
import '../../../../core/design_system/widgets/basics/app_avatar.dart';
import '../../../../core/design_system/widgets/basics/app_card.dart';
import '../../../../core/design_system/widgets/basics/app_chip.dart';
import '../../../../core/design_system/widgets/basics/app_text.dart';
import '../../../../core/design_system/widgets/basics/app_divider.dart';
import 'date_time_selector.dart';

class FisioReservar extends ConsumerStatefulWidget {
  final TherapistModel fisio;

  const FisioReservar({
    super.key,
    required this.fisio,
  });

  @override
  ConsumerState<FisioReservar> createState() => _FisioReservarState();
}

class _FisioReservarState extends ConsumerState<FisioReservar>
    with SingleTickerProviderStateMixin {
  DateTime? selectedDate;
  String? selectedTime;
  int _pageIndex = 0;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  int _questionnairePage = 0;
  final PageController _questionnaireController = PageController();

  final List<QuestionPage> questionPages = mockupQuestionPages;
  
  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _questionnaireController.dispose();
    super.dispose();
  }

  void handleDateTimeSelected(DateTime date, String time) {
    setState(() {
      selectedDate = date;
      selectedTime = time;
    });
  }

  void handleQuestionnairePageChanged(int page) {
    setState(() {
      _questionnairePage = page;
    });
  }

  void handleQuestionnaireOptionSelected(String pageId, dynamic option) {
    setState(() {
      final pageIndex = questionPages.indexWhere((p) => p.id == pageId);
      if (pageIndex != -1) {
        final page = questionPages[pageIndex];
        final optionIndex = page.options.indexWhere((o) => o.label == option);
        if (optionIndex != -1) {
          if (page.allowMultipleSelection) {
            page.options[optionIndex].isSelected = !page.options[optionIndex].isSelected;
          } else {
            // Deseleccionar todas las opciones de la página
            for (var opt in page.options) {
              opt.isSelected = false;
            }
            page.options[optionIndex].isSelected = true;
          }
          // Forzar actualización de la lista
          questionPages[pageIndex] = QuestionPage(
            id: page.id,
            title: page.title,
            description: page.description,
            options: List<QuestionOption>.from(page.options),
            allowMultipleSelection: page.allowMultipleSelection,
            useGridLayout: page.useGridLayout,
            gridCrossAxisCount: page.gridCrossAxisCount,
          );
        }
      }
    });
  }

  Map<String, dynamic> _getQuestionnaireAnswers() {
    Map<String, dynamic> answers = {};
    for (var page in questionPages) {
      if (page.allowMultipleSelection) {
        answers[page.id] = page.options
            .where((opt) => opt.isSelected)
            .map((opt) => opt.label)
            .toList();
      } else {
        final selectedOption = page.options.firstWhere((opt) => opt.isSelected, orElse: () => page.options.first);
        answers[page.id] = selectedOption.label;
      }
    }
    return answers;
  }

  void handleNext() {
    if (_pageIndex == 0) {
      if (_isComplete) {
        setState(() {
          _pageIndex++;
        });
        _animationController.forward(from: 0.0);
      }
    } else if (_pageIndex == 1) {
      if (_questionnairePage < questionPages.length - 1) {
        setState(() {
          _questionnairePage++;
        });
        _questionnaireController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      } else {
        setState(() {
          _pageIndex++;
        });
        _animationController.forward(from: 0.0);
      }
    } else if (_pageIndex == 2) {
      context.push('/booking/symptoms', extra: {
        'doctorId': widget.fisio.id,
        'date': selectedDate!.toIso8601String(),
        'time': selectedTime,
        'questionnaire': _getQuestionnaireAnswers(),
      });
    }
  }

  void handleBack() {
    if (_pageIndex == 0) {
      context.pop();
    } else if (_pageIndex == 1) {
      if (_questionnairePage > 0) {
        setState(() {
          _questionnairePage--;
        });
        _questionnaireController.previousPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      } else {
        setState(() {
          _pageIndex--;
        });
        _animationController.forward(from: 0.0);
      }
    } else if (_pageIndex == 2) {
      setState(() {
        _pageIndex--;
        _questionnairePage = questionPages.length - 1;
      });
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _questionnaireController.jumpToPage(_questionnairePage);
        }
      });
      _animationController.forward(from: 0.0);
    }
  }

  void handleSkipQuestionnaire() {
    setState(() {
      // Deseleccionar todas las opciones
      for (var page in questionPages) {
        for (var option in page.options) {
          option.isSelected = false;
        }
      }
      _pageIndex++;
    });
    _animationController.forward(from: 0.0);
  }

  bool get _isComplete {
    if (_pageIndex == 0) {
      return selectedDate != null && selectedTime != null;
    } else if (_pageIndex == 1) {
      // Verificar que cada página tenga al menos una opción seleccionada
      return questionPages.every((page) => 
        page.options.any((option) => option.isSelected));
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    List<Appointment> appointments = ref.watch(appointmentsProvider);
    appointments =
        appointments.where((a) => a.therapist.id == widget.fisio.id).toList();

    Widget mainContent = SizedBox();
    Widget buttonsContent = SizedBox();

    if (_pageIndex == 0) {
      mainContent = SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: DateTimeSelector(
          onDateTimeSelected: handleDateTimeSelected,
          therapistAppointments: appointments,
          initialDate: selectedDate,
          initialTime: selectedTime,
        ),
      );
    } else if (_pageIndex == 1) {
      mainContent = MultiPageSelector(
        title: 'Evaluación Inicial',
        pages: questionPages,
        currentPage: _questionnairePage,
        onPageChanged: handleQuestionnairePageChanged,
        onOptionSelected: handleQuestionnaireOptionSelected,
        useInternalControls: false,
        pageController: _questionnaireController,
      );
    } else if (_pageIndex == 2) {
      mainContent = Center(
        child: AppText(
          'Selecciona un método de pago',
          style: AppTextStyle.titleMedium,
        ),
      );
    }

    if (_pageIndex == 0) {
      if (_isComplete) {
        buttonsContent = Padding(
          padding: AppSpacing.pagePadding,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: SizedBox(width: AppSpacing.md)),
              SizedBox(width: AppSpacing.md),
              Expanded(
                child: AppButton(
                  onPressed: handleNext,
                  label: 'Siguiente',
                  variant: AppButtonVariant.primary,
                  size: AppButtonSize.lg,
                ),
              ),
            ],
          ),
        );
      }
    } else if (_pageIndex == 1) {
      buttonsContent = Padding(
        padding: AppSpacing.pagePadding,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: AppButton(
                onPressed: handleBack,
                label: 'Atrás',
                variant: AppButtonVariant.secondary,
                size: AppButtonSize.lg,
              ),
            ),
            SizedBox(width: AppSpacing.md),
            Expanded(
              child: AppButton(
                onPressed: handleSkipQuestionnaire,
                label: 'Omitir',
                variant: AppButtonVariant.secondary,
                size: AppButtonSize.lg,
              ),
            ),
            SizedBox(width: AppSpacing.md),
            Expanded(
              child: AppButton(
                onPressed: handleNext,
                label: _questionnairePage < questionPages.length - 1
                    ? 'Siguiente'
                    : 'Finalizar',
                variant: AppButtonVariant.primary,
                size: AppButtonSize.lg,
              ),
            ),
          ],
        ),
      );
    } else if (_pageIndex == 2) {
      buttonsContent = Padding(
        padding: AppSpacing.pagePadding,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: AppButton(
                onPressed: handleBack,
                label: 'Atrás',
                variant: AppButtonVariant.secondary,
                size: AppButtonSize.lg,
              ),
            ),
            SizedBox(width: AppSpacing.md),
            Expanded(
              child: AppButton(
                onPressed: handleNext,
                label: 'Reservar cita',
                variant: AppButtonVariant.primary,
                size: AppButtonSize.lg,
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      spacing: AppSpacing.md,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: mainContent,
          ),
        ),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: buttonsContent,
        ),
      ],
    );
  }
}
