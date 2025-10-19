import 'package:fisioapp/core/design_system/widgets/basics/app_icon_button.dart';
import 'package:fisioapp/core/supabase/models/therapist_model.dart';
import 'package:fisioapp/core/supabase/providers/therapist_provider.dart';
import 'package:fisioapp/data/startup_data.dart';
import 'package:fisioapp/features/reservar/presentation/widgets/filter_dialog.dart';
import 'package:fisioapp/models/therapist.dart';
import 'package:fisioapp/features/reservar/presentation/screens/fisio_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:fisioapp/core/design_system/spacing/app_spacing.dart';
import 'package:fisioapp/core/design_system/typography/app_typography.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_text.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_input.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_card.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_icon.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_chip.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_avatar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BookingScreen extends ConsumerStatefulWidget {
  const BookingScreen({super.key});

  @override
  ConsumerState<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends ConsumerState<BookingScreen> {
  final TextEditingController _searchController = TextEditingController();
  final Set<String> _selectedSpecialties = {};

  List<TherapistModel> get _filteredTherapists {
    var filtered = ref.watch(therapistNotifierProvider);

    // Filtrar por especialidades seleccionadas
    //if (_selectedSpecialties.isNotEmpty) {
    //  filtered = filtered.where((therapist) {
    //    return therapist.specialties.any(
    //      (specialty) => _selectedSpecialties.contains(specialty),
    //    );
    //  }).toList();
    //}

    // Filtrar por texto de búsqueda
    final searchText = _searchController.text.toLowerCase().trim();
    if (searchText.isNotEmpty) {
      filtered = filtered.where((therapist) {
        final nameMatch = therapist.name.toLowerCase().contains(searchText);
        //final specialtyMatch = therapist.specialties.any(
        //  (specialty) => specialty.toLowerCase().contains(searchText),
        //);
        return nameMatch; //|| specialtyMatch;
      }).toList();
    }

    return filtered;
  }

  /*void _applyFilters(Map<String, dynamic> filters) {
    setState(() {
      _currentFilters = filters;
      _filteredTherapists.clear();
      _filteredTherapists.addAll(mockTherapists.where((therapist) {
        // Filtrar por precio
        if (therapist.price < filters['minPrice'] ||
            therapist.price > filters['maxPrice']) {
          return false;
        }

        // Filtrar por ciudad
        if (filters['city'] != null && therapist.city != filters['city']) {
          return false;
        }

        // Filtrar por especialidad
        if (filters['specialty'] != null &&
            !therapist.specialties.contains(filters['specialty'])) {
          return false;
        }

        // Filtrar por puntuación mínima
        if (filters['minRating'] != null &&
            therapist.rating < filters['minRating']) {
          return false;
        }

        return true;
      }));
    });
  }*/

  void _toggleSpecialty(String specialty) {
    setState(() {
      if (_selectedSpecialties.contains(specialty)) {
        _selectedSpecialties.remove(specialty);
      } else {
        _selectedSpecialties.add(specialty);
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {}); // Actualizar la UI cuando cambie el texto de búsqueda
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    List<TherapistModel> therapists = ref.watch(therapistNotifierProvider);

    print("🏥 EntryPoint - therapists count: ${therapists.length}");
    
    if (therapists.isNotEmpty) {
      print("Therapist number: ${therapists.length}");
      print("🏥 EntryPoint - First therapist: ${therapists.first.name} (${therapists.first.email}) ${therapists.first.profileImage}");
    } else {
      print("🏥 EntryPoint - No therapists found");
    }


    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AppText(
                    'Bienvenido',
                    style: AppTextStyle.bodyLarge,
                    color: Colors.grey,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  AppText(
                    'Encuentra tu fisioterapeuta',
                    style: AppTextStyle.titleLarge,
                    fontWeight: AppFontWeight.bold,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              // Search Bar
              Row(
                children: [
                  Expanded(
                    child: AppInput(
                      hint: 'Buscar por especialidad o nombre',
                      inputStyle: AppTextStyle.bodyMedium,
                      inputWeight: AppFontWeight.regular,
                      labelWeight: AppFontWeight.extraBold,
                      labelStyle: AppTextStyle.titleSmall,
                      borderWidth: 1.5,
                      borderRadius: 12.0,
                      borderColor: colorScheme.outlineVariant.withOpacity(0.3),
                      focusedBorderColor: colorScheme.primary,
                      backgroundColor: colorScheme.surfaceContainerLowest,
                      prefixIcon: const AppIcon(
                        icon: Icons.search,
                        size: AppIconSize.sm,
                        color: Colors.grey,
                      ),
                      controller: _searchController,
                      variant: AppInputVariant.filled,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  AppIconButton(
                    icon: Icons.filter_list,
                    variant: AppIconButtonVariant.filled,
                    backgroundColor: colorScheme.secondary,
                    iconColor: colorScheme.onSecondary,
                    size: AppIconButtonSize.md,
                    isEnabled: true,
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => FilterDialog(
                          onApplyFilters: (filters) {},
                        ),
                      );
                    },
                    padding: const EdgeInsets.all(AppSpacing.sm),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),

              // Categories
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppText(
                    'Especialidades populares',
                    style: AppTextStyle.titleMedium,
                    fontWeight: AppFontWeight.semiBold,
                  ),
                  if (_selectedSpecialties.isNotEmpty)
                    TextButton(
                      onPressed: () {
                        setState(() {
                          _selectedSpecialties.clear();
                        });
                      },
                      child: const AppText(
                        'Limpiar filtros',
                        style: AppTextStyle.bodyMedium,
                        color: Colors.blue,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              SizedBox(
                height: 40,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final specialty = categories[index];
                    final isSelected = _selectedSpecialties.contains(specialty);
                    return Padding(
                      padding: const EdgeInsets.only(right: AppSpacing.sm),
                      child: AppChip(
                        label: specialty,
                        variant: AppChipVariant.filled,
                        backgroundColor: isSelected
                            ? colorScheme.primary.withOpacity(0.1)
                            : colorScheme.surfaceContainerLowest,
                        textColor: isSelected
                            ? colorScheme.primary
                            : colorScheme.onSurface,
                        isEnabled: true,
                        isSelected: isSelected,
                        onSelected: (_) => _toggleSpecialty(specialty),
                        isFullyRounded: true,
                        borderWidth: 1,
                        borderColor: isSelected
                            ? colorScheme.primary
                            : colorScheme.outlineVariant.withOpacity(0.3),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.xl),

              // Recommended Therapists
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppText(
                    'Fisioterapeutas recomendados',
                    style: AppTextStyle.titleMedium,
                    fontWeight: AppFontWeight.semiBold,
                  ),
                  AppText(
                    '${_filteredTherapists.length} resultados',
                    style: AppTextStyle.bodyMedium,
                    color: Colors.grey,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _filteredTherapists.length,
                itemBuilder: (context, index) {
                  final therapist = _filteredTherapists[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: AppCard(
                      variant: AppCardVariant.elevated,
                      backgroundColor: Colors.white,
                      borderRadius: AppSpacing.borderRadiusLg,
                      padding: const EdgeInsets.all(AppSpacing.md),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                FisioDetailsScreen(fisio: therapist),
                          ),
                        );
                      },
                      isClickable: true,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppAvatar(
                            size: AppAvatarSize.lg,
                            imageUrl: ref.read(therapistNotifierProvider.notifier).getProfileImageUrl(therapist),
                            //assetImage: therapist.profileImage,
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            flex: 3,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppText(
                                  therapist.name,
                                  style: AppTextStyle.bodyLarge,
                                  fontWeight: AppFontWeight.semiBold,
                                ),
                                const SizedBox(height: AppSpacing.xs),
                                Row(
                                  children: [
                                    AppIcon(
                                      icon: Icons.location_on_outlined,
                                      size: AppIconSize.sm,
                                      color: colorScheme.onSurface,
                                    ),
                                    const SizedBox(width: AppSpacing.xs),
                                    Expanded(
                                      child: AppText(
                                        '${therapist.address}, ${therapist.city}',
                                        style: AppTextStyle.bodyMedium,
                                        fontWeight: AppFontWeight.extraLight,
                                        color: colorScheme.onSurface.withOpacity(0.6),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: AppSpacing.xs),
                                Row(
                                  children: [
                                    AppIcon(
                                      icon: Icons.star,
                                      size: AppIconSize.sm,
                                      color: Colors.amber,
                                    ),
                                    const SizedBox(width: AppSpacing.xs),
                                    AppText(
                                      //'${therapist.rating} (${therapist.reviews.length} reseñas)',
                                      '4.5 (3 reseñas)',
                                      style: AppTextStyle.bodyMedium,
                                      fontWeight: AppFontWeight.extraLight,
                                      color: colorScheme.onSurface.withOpacity(0.6),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: AppSpacing.xs),
                                AppText(
                                  therapist.studies,
                                  style: AppTextStyle.bodyMedium,
                                  fontWeight: AppFontWeight.medium,
                                  color: Colors.blue,
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                const AppText(
                                  'Desde',
                                  style: AppTextStyle.bodySmall,
                                  color: Colors.grey,
                                ),
                                AppText(
                                  //'${therapist.price}€',
                                  '100€',
                                  style: AppTextStyle.titleMedium,
                                  fontWeight: AppFontWeight.bold,
                                  color: Colors.blue,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
