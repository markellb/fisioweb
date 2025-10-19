import 'package:fisioapp/core/design_system/typography/app_typography.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_text.dart';
import 'package:fisioapp/core/supabase/models/patient_model.dart';
import 'package:fisioapp/features/auth/presentation/screens/auth_screen.dart';
import 'package:fisioapp/features/dashboard/screens/dashboard_screen.dart';
import 'package:fisioapp/features/mis_citas/presentation/screens/appointments_screen.dart';
import 'package:fisioapp/features/perfil/presentation/screens/add_credit_card_screen.dart';
import 'package:fisioapp/features/perfil/presentation/screens/profile_screen.dart';
import 'package:fisioapp/features/perfil/presentation/screens/seleccionar_metodo_pago.dart';
import 'package:fisioapp/features/reservar/presentation/screens/booking_screen.dart';
import 'package:flutter/material.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_icon_button.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fisioapp/features/wger/presentation/screens/exercises_screen.dart';
import 'package:fisioapp/features/wger/presentation/screens/workouts_screen.dart';
import 'package:fisioapp/core/supabase/providers/patient_provider.dart';

// Get a reference your Supabase client
final supabaseInstance = Supabase.instance.client;

class EntryPointScreen extends ConsumerStatefulWidget {
  EntryPointScreen({super.key, required this.activeScreen});

  int activeScreen;
  @override
  ConsumerState<EntryPointScreen> createState() => _EntryPointScreenState();
}

class _EntryPointScreenState extends ConsumerState<EntryPointScreen>
    with SingleTickerProviderStateMixin {
  late Widget _mainContent;

  @override
  void initState() {
    super.initState();
    widget.activeScreen = 0;
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    List<PatientModel> patients = ref.watch(patientNotifierProvider);
    print("🏥 EntryPoint - patients count: ${patients.length}");
    
    if (patients.isNotEmpty) {
      print("🏥 EntryPoint - First patient: ${patients.first.name} (${patients.first.email})");
    } else {
      print("🏥 EntryPoint - No patients found");
    }

    if (widget.activeScreen == 0) {
      _mainContent = DashboardScreen();
    }
    else if (widget.activeScreen == 1) {
      _mainContent = AppointmentsScreen();
    } else if (widget.activeScreen == 2) {
      _mainContent = const WorkoutsScreen();
    } else if (widget.activeScreen == 3) {
      _mainContent = const ExercisesScreen();
    } else if (widget.activeScreen == 4) {
      _mainContent = ProfileScreen();
    }

    return Container(
      color: colorScheme.surface,
      child: SafeArea(
        child: Scaffold(
          resizeToAvoidBottomInset: false,
          extendBody: true,
          backgroundColor: colorScheme.surface,
          body: _mainContent,
          appBar: AppBar(
            title: AppText('PhysioApp', style: AppTextStyle.titleLarge),
            centerTitle: true,
            backgroundColor: colorScheme.surface,
            elevation: 0,
          ),
          drawer: Drawer(
            backgroundColor: colorScheme.surface,

            child: ListView(
              padding: EdgeInsets.all(16),
              children: [
                DrawerHeader(
                  child: AppText('PhysioApp', style: AppTextStyle.titleLarge),
                ),
                ListTile(
                  title: AppText('Dashboard', style: AppTextStyle.bodyMedium),
                  onTap: () {
                    setState(() {
                      widget.activeScreen = 0;
                    });
                  },
                ),
                ListTile(
                  title: AppText('Gestionar citas', style: AppTextStyle.bodyMedium),
                  onTap: () {
                    setState(() {
                      widget.activeScreen = 1;  
                    });
                  },
                ),
                ListTile(
                  title: AppText('Gestionar pacientes', style: AppTextStyle.bodyMedium),
                  onTap: () {
                    setState(() {
                      widget.activeScreen = 2;
                    });
                  },
                ),
                ListTile( 
                  title: AppText('Gestionar fisioterapeutas', style: AppTextStyle.bodyMedium),
                  onTap: () {
                    setState(() {
                      widget.activeScreen = 3;
                    });
                  },  
                ),
                ListTile(
                  title: AppText('Gestionar perfil', style: AppTextStyle.bodyMedium),
                  onTap: () {
                    setState(() {
                      widget.activeScreen = 4;  
                    });
                  },
                ),
                ListTile(
                  title: AppText('Cerrar sesión', style: AppTextStyle.bodyMedium),
                  onTap: () { 
                    setState(() {
                      widget.activeScreen = 0;
                    });
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


