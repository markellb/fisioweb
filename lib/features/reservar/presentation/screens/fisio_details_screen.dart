
import 'package:fisioapp/core/supabase/models/therapist_model.dart';
import 'package:fisioapp/features/reservar/presentation/widgets/fisio_details.dart';
import 'package:fisioapp/features/reservar/presentation/widgets/fisio_reservar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/design_system/typography/app_typography.dart';
import '../../../../core/design_system/widgets/basics/app_text.dart';

class FisioDetailsScreen extends ConsumerStatefulWidget {
  final TherapistModel fisio;

  const FisioDetailsScreen({
    super.key,
    required this.fisio,
  });

  @override
  ConsumerState<FisioDetailsScreen> createState() => _FisioDetailsScreenState();
}

class _FisioDetailsScreenState extends ConsumerState<FisioDetailsScreen> {
  DateTime? selectedDate;
  String? selectedTime;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: colorScheme.surface,
        appBar: AppBar(
          backgroundColor: colorScheme.surface,
          elevation: 0,
          title: const AppText(
            'Encuentra un hueco',
            style: AppTextStyle.titleLarge,
            fontWeight: AppFontWeight.bold,
          ),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.info_outline_rounded), text: 'Información'),
              Tab(icon: Icon(Icons.edit_calendar_rounded), text: 'Reservar cita'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            FisioDetails(fisio: widget.fisio),
            FisioReservar(fisio: widget.fisio),
          ],
        ),
      ),
    );
  }
}
