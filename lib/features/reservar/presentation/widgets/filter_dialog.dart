import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/design_system/spacing/app_spacing.dart';
import '../../../../core/design_system/typography/app_typography.dart';
import '../../../../core/design_system/widgets/basics/app_button.dart';
import '../../../../core/design_system/widgets/basics/app_text.dart';
import '../../../../core/design_system/widgets/basics/app_chip.dart';
import '../../../../data/startup_data.dart';

class FilterDialog extends ConsumerStatefulWidget {
  final Function(Map<String, dynamic> filters) onApplyFilters;

  const FilterDialog({
    super.key,
    required this.onApplyFilters,
  });

  @override
  ConsumerState<FilterDialog> createState() => _FilterDialogState();
}

class _FilterDialogState extends ConsumerState<FilterDialog> {
  RangeValues _priceRange = const RangeValues(30, 60);
  String? _selectedCity;
  String? _selectedSpecialty;
  double? _selectedRating;
  RangeValues _distanceRange = const RangeValues(0, 3);
  String? _selectedAvailability;

  final List<String> _cities = [
    'Madrid',
    'Barcelona',
    'Valencia',
    'Sevilla',
    'Málaga',
    'Bilbao',
    'Zaragoza',
    'Granada',
    'Alicante',
    'Murcia',
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.borderRadiusLg),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppText(
                    'Filtrar terapeutas',
                    style: AppTextStyle.titleLarge,
                    fontWeight: AppFontWeight.bold,
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              AppText(
                'Precio por sesión',
                style: AppTextStyle.titleMedium,
                fontWeight: AppFontWeight.semiBold,
              ),
              RangeSlider(
                values: _priceRange,
                min: 30,
                max: 60,
                divisions: 30,
                labels: RangeLabels(
                  '${_priceRange.start.round()}€',
                  '${_priceRange.end.round()}€',
                ),
                onChanged: (RangeValues values) {
                  setState(() {
                    _priceRange = values;
                  });
                },
              ),
              const SizedBox(height: AppSpacing.lg),
              AppText(
                'Radio de búsqueda',
                style: AppTextStyle.titleMedium,
                fontWeight: AppFontWeight.semiBold,
              ),
              RangeSlider(
                values: _distanceRange,
                min: 0,
                max: 3,
                divisions: 3,
                labels: RangeLabels(
                  _getDistanceLabel(_distanceRange.start),
                  _getDistanceLabel(_distanceRange.end),
                ),
                onChanged: (RangeValues values) {
                  setState(() {
                    _distanceRange = values;
                  });
                },
              ),
              const SizedBox(height: AppSpacing.lg),
              AppText(
                'Disponibilidad horaria',
                style: AppTextStyle.titleMedium,
                fontWeight: AppFontWeight.semiBold,
              ),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  'Hoy',
                  'Esta semana',
                  'Este mes',
                  'Cualquiera',
                ].map((availability) {
                  final isSelected = _selectedAvailability == availability;
                  return AppChip(
                    label: availability,
                    variant: isSelected
                        ? AppChipVariant.filled
                        : AppChipVariant.outlined,
                    onSelected: (value) {
                      setState(() {
                        _selectedAvailability = isSelected ? null : availability;
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: AppSpacing.lg),
              AppText(
                'Ciudad',
                style: AppTextStyle.titleMedium,
                fontWeight: AppFontWeight.semiBold,
              ),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: _cities.map((city) {
                  final isSelected = _selectedCity == city;
                  return AppChip(
                    label: city,
                    variant: isSelected
                        ? AppChipVariant.filled
                        : AppChipVariant.outlined,
                    onSelected: (value) {
                      setState(() {
                        _selectedCity = isSelected ? null : city;
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: AppSpacing.lg),
              AppText(
                'Especialidad',
                style: AppTextStyle.titleMedium,
                fontWeight: AppFontWeight.semiBold,
              ),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: categories.map((specialty) {
                  final isSelected = _selectedSpecialty == specialty;
                  return AppChip(
                    label: specialty,
                    variant: isSelected
                        ? AppChipVariant.filled
                        : AppChipVariant.outlined,
                    onSelected: (value) {
                      setState(() {
                        _selectedSpecialty = isSelected ? null : specialty;
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: AppSpacing.lg),
              AppText(
                'Puntuación mínima',
                style: AppTextStyle.titleMedium,
                fontWeight: AppFontWeight.semiBold,
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  for (var i = 1; i <= 5; i++)
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            _selectedRating =
                                _selectedRating == i ? null : i.toDouble();
                          });
                        },
                        child: Container(
                          padding:
                              const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                          decoration: BoxDecoration(
                            color: _selectedRating == i
                                ? colorScheme.primary
                                : colorScheme.surface,
                            borderRadius:
                                BorderRadius.circular(AppSpacing.borderRadiusSm),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.star,
                                size: 16,
                                color: _selectedRating == i
                                    ? colorScheme.onPrimary
                                    : Colors.amber,
                              ),
                              const SizedBox(width: AppSpacing.xs),
                              AppText(
                                i.toString(),
                                style: AppTextStyle.bodyMedium,
                                color: _selectedRating == i
                                    ? colorScheme.onPrimary
                                    : colorScheme.onSurface,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              Row(
                children: [
                  Expanded(
                    child: AppButton(
                      onPressed: () {
                        setState(() {
                          _priceRange = const RangeValues(30, 60);
                          _selectedCity = null;
                          _selectedSpecialty = null;
                          _selectedRating = null;
                          _distanceRange = const RangeValues(0, 3);
                          _selectedAvailability = null;
                        });
                      },
                      label: 'Limpiar',
                      variant: AppButtonVariant.secondary,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: AppButton(
                      onPressed: () {
                        widget.onApplyFilters({
                          'minPrice': _priceRange.start,
                          'maxPrice': _priceRange.end,
                          'city': _selectedCity,
                          'specialty': _selectedSpecialty,
                          'minRating': _selectedRating,
                          'distance': _distanceRange,
                          'availability': _selectedAvailability,
                        });
                        Navigator.pop(context);
                      },
                      label: 'Aplicar',
                      variant: AppButtonVariant.primary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getDistanceLabel(double value) {
    switch (value.toInt()) {
      case 0:
        return 'A menos de 1km de tí';
      case 1:
        return 'A menos de 10km de tí';
      case 2:
        return 'A menos de 100km de tí';
      case 3:
        return 'Sin límite de distancia';
      default:
        return '';
    }
  }
}
