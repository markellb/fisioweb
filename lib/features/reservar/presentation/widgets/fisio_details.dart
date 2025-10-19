import 'package:fisioapp/core/design_system/widgets/basics/app_button.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_chip.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_icon.dart';
import 'package:fisioapp/core/supabase/models/review_model.dart';
import 'package:fisioapp/core/supabase/models/specialty_model.dart';
import 'package:fisioapp/core/supabase/models/therapist_model.dart';
import 'package:fisioapp/core/supabase/models/therapist_specialty_model.dart';
import 'package:fisioapp/core/supabase/providers/review_provider.dart';
import 'package:fisioapp/core/supabase/providers/specialty_provider.dart';
import 'package:fisioapp/core/supabase/providers/therapist_provider.dart';
import 'package:fisioapp/core/supabase/providers/therapist_specialty_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/design_system/spacing/app_spacing.dart';
import '../../../../core/design_system/typography/app_typography.dart';
import '../../../../core/design_system/widgets/basics/app_avatar.dart';
import '../../../../core/design_system/widgets/basics/app_card.dart';
import '../../../../core/design_system/widgets/basics/app_text.dart';
import '../../../../core/design_system/widgets/basics/app_divider.dart';

class FisioDetails extends ConsumerStatefulWidget {
  final TherapistModel fisio;

  const FisioDetails({
    super.key,
    required this.fisio,
  });

  @override
  ConsumerState<FisioDetails> createState() => _FisioDetailsState();
}

class _FisioDetailsState extends ConsumerState<FisioDetails> {
  int reviewsNumberShown = 0;
  bool reviewsExpanded = false;

  @override
  Widget build(BuildContext context) {
    // Debug: Imprimir el ID del terapeuta
    //print("🔍 Debug - Therapist ID: ${widget.fisio.id}");

    // Usar .watch para asegurar que los datos estén cargados
    List<TherapistSpecialtyModel> therapistSpecialties = ref
        .read(therapistSpecialtyNotifierProvider.notifier)
        .getTherapistSpecialtiesByTherapistId(widget.fisio.id);
    List<SpecialtyModel> specialties = ref
        .read(specialtyNotifierProvider.notifier)
        .getSpecialtiesByIds(
            therapistSpecialties.map((ts) => ts.specialtyId).toList());
    List<ReviewModel> reviews = ref
        .read(reviewNotifierProvider.notifier)
        .getReviewsByTherapist(widget.fisio.id);

    if (!reviewsExpanded) {
      if (reviewsNumberShown < 3) {
        reviewsNumberShown = reviews.length;
      } else {
        reviewsNumberShown = 3;
      }
    }

    // Debug: Verificar si los providers están cargando datos
    //print(
    //    "🔍 Debug - Total therapist specialties in provider: ${therapistSpecialties.length}");
    //print("🔍 Debug - Total specialties in provider: ${specialties.length}");

    // Debug: Imprimir todas las especialidades disponibles
    //print("🔍 Debug - All specialties count: ${specialties.length}");
    //for (var s in specialties) {
    //  print("🔍 Debug - Available specialty: ${s.name} (${s.id})");
    //}

    //print("✅ Encontradas las especialidades: ${specialties.length}");
    //for (var specialty in specialties) {
    //  print("🏥 EntryPoint - specialty: ${specialty.name}");
    //}

    return _buildContent(context, specialties, therapistSpecialties, reviews);
  }

  Widget _buildContent(
      BuildContext context,
      List<SpecialtyModel> specialties,
      List<TherapistSpecialtyModel> therapistSpecialties,
      List<ReviewModel> reviews) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: AppSpacing.pagePadding,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      AppAvatar(
                        imageUrl: ref
                            .read(therapistNotifierProvider.notifier)
                            .getProfileImageUrl(widget.fisio),
                        //assetImage: widget.fisio.profileImage,
                        size: AppAvatarSize.xxl,
                        variant: AppAvatarVariant.rounded,
                      ),
                      const SizedBox(width: AppSpacing.lg),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: AppSpacing.xs,
                          children: [
                            AppText(
                              '${widget.fisio.name} ${widget.fisio.lastName}',
                              style: AppTextStyle.titleMedium,
                              fontWeight: AppFontWeight.bold,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            AppText(
                              widget.fisio.studies,
                              style: AppTextStyle.bodyMedium,
                              fontWeight: AppFontWeight.bold,
                              color: colorScheme.primary.withOpacity(0.6),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Row(
                              children: [
                                AppIcon(
                                  icon: Icons.location_on,
                                  color: colorScheme.onSurfaceVariant
                                      .withOpacity(0.4),
                                  size: AppIconSize.sm,
                                ),
                                SizedBox(width: AppSpacing.xs),
                                Expanded(
                                  child: AppText(
                                    '${widget.fisio.address}, ${widget.fisio.city}',
                                    style: AppTextStyle.bodyMedium,
                                    color:
                                        colorScheme.onSurface.withOpacity(0.6),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                const AppIcon(
                                  icon: Icons.star,
                                  color: Colors.amber,
                                  size: AppIconSize.sm,
                                ),
                                const SizedBox(width: AppSpacing.xs),
                                AppText(
                                  //widget.fisio.rating.toString(),
                                  _calculateAverageRating(reviews)
                                      .toStringAsFixed(1),
                                  style: AppTextStyle.bodyMedium,
                                  fontWeight: AppFontWeight.semiBold,
                                ),
                                const SizedBox(width: AppSpacing.xs),
                                AppText(
                                  //'(${widget.fisio.reviews.length} reseñas)',
                                  '(${reviews.length} reseñas)',
                                  style: AppTextStyle.bodyMedium,
                                  color: colorScheme.onSurface.withOpacity(0.6),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.sm,
                      AppSpacing.lg, AppSpacing.sm),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    spacing: AppSpacing.sm,
                    children: [
                      Expanded(
                        child: AppCard(
                          padding: AppSpacing.cardPadding,
                          backgroundColor: colorScheme.surfaceContainerLowest,
                          isClickable: true,
                          onTap: () {},
                          child: Column(
                            children: [
                              AppIcon(
                                icon: Icons.phone_outlined,
                                color: colorScheme.primary,
                                size: AppIconSize.md,
                              ),
                              AppText(
                                'Llamar',
                                style: AppTextStyle.bodyMedium,
                                color: colorScheme.onSurface.withOpacity(0.6),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: AppCard(
                          padding: AppSpacing.cardPadding,
                          backgroundColor: colorScheme.surfaceContainerLowest,
                          isClickable: true,
                          onTap: () {},
                          child: Column(
                            children: [
                              AppIcon(
                                icon: Icons.message_outlined,
                                color: colorScheme.primary,
                                size: AppIconSize.md,
                              ),
                              AppText(
                                'Enviar mensaje',
                                style: AppTextStyle.bodyMedium,
                                color: colorScheme.onSurface.withOpacity(0.6),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.sm,
                      AppSpacing.lg, AppSpacing.lg),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    spacing: AppSpacing.sm,
                    children: [
                      Expanded(
                        child: AppCard(
                          padding: AppSpacing.cardPadding,
                          backgroundColor: colorScheme.surfaceContainerLowest,
                          isClickable: true,
                          onTap: () {},
                          child: Column(
                            children: [
                              AppIcon(
                                icon: Icons.pageview_outlined,
                                color: colorScheme.primary,
                                size: AppIconSize.md,
                              ),
                              AppText(
                                'Visitar web',
                                style: AppTextStyle.bodyMedium,
                                color: colorScheme.onSurface.withOpacity(0.6),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: AppCard(
                          padding: AppSpacing.cardPadding,
                          backgroundColor: colorScheme.surfaceContainerLowest,
                          isClickable: true,
                          onTap: () {},
                          child: Column(
                            children: [
                              AppIcon(
                                icon: Icons.map_outlined,
                                color: colorScheme.primary,
                                size: AppIconSize.md,
                              ),
                              AppText(
                                'Localizar',
                                style: AppTextStyle.bodyMedium,
                                color: colorScheme.onSurface.withOpacity(0.6),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: AppSpacing.pagePadding,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        'Sobre mí',
                        style: AppTextStyle.titleMedium,
                        fontWeight: AppFontWeight.semiBold,
                      ),
                      SizedBox(height: AppSpacing.sm),
                      AppText(
                        widget.fisio.about ?? '',
                        style: AppTextStyle.bodyMedium,
                        color: colorScheme.onSurface.withOpacity(0.6),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: AppSpacing.pagePadding,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        'Especialidades',
                        style: AppTextStyle.titleMedium,
                        fontWeight: AppFontWeight.semiBold,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      ...specialties.map((specialty) {
                        final therapistSpecialty =
                            therapistSpecialties.firstWhere(
                          (ts) => ts.specialtyId == specialty.id,
                        );

                        return Padding(
                          padding: EdgeInsets.fromLTRB(0, 0, 0, AppSpacing.xs),
                          child: Row(
                            children: [
                              Expanded(
                                child: AppText(
                                  specialty.name,
                                  style: AppTextStyle.bodyMedium,
                                  color: colorScheme.onSurface.withOpacity(0.6),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              AppText(
                                '${therapistSpecialty.pricePerSession} €/sesión',
                                style: AppTextStyle.bodyMedium,
                                color: colorScheme.onSurface.withOpacity(0.6),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                      //const SizedBox(height: AppSpacing.xl),
                      //Center(
                      //  child: AppButton(
                      //    label: 'Reservar cita',
                      //    onPressed: () {},
                      //    variant: AppButtonVariant.primary,
                      //    size: AppButtonSize.lg,
                      //  ),
                      //),
                    ],
                  ),
                ),
                // Sección de Reseñas
                if (reviews.isNotEmpty) ...[
                  Padding(
                    padding: AppSpacing.pagePadding,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            AppText(
                              'Reseñas',
                              style: AppTextStyle.titleMedium,
                              fontWeight: AppFontWeight.semiBold,
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            AppText(
                              '(${reviews.length})',
                              style: AppTextStyle.bodyMedium,
                              color: colorScheme.onSurface.withOpacity(0.6),
                            ),
                            const Spacer(),
                            Row(
                              children: [
                                const AppIcon(
                                  icon: Icons.star,
                                  color: Colors.amber,
                                  size: AppIconSize.sm,
                                ),
                                const SizedBox(width: AppSpacing.xs),
                                AppText(
                                  _calculateAverageRating(reviews)
                                      .toStringAsFixed(1),
                                  style: AppTextStyle.bodyMedium,
                                  fontWeight: AppFontWeight.semiBold,
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.md),
                        ...reviews
                            .take(reviewsNumberShown)
                            .map((review) =>
                                _buildReviewCard(review, colorScheme))
                            .toList(),
                        if (reviews.length > 3) ...[
                          const SizedBox(height: AppSpacing.sm),
                          Center(
                            child: AppButton(
                              label: reviewsExpanded
                                  ? 'Ver menos reseñas'
                                  : 'Ver más reseñas (${reviewsNumberShown + 5 > reviews.length ? reviews.length : reviewsNumberShown + 5} de ${reviews.length})',
                              onPressed: () {
                                setState(() {
                                  reviewsExpanded = !reviewsExpanded;
                                  if (reviewsExpanded) {
                                    if (reviewsNumberShown + 5 >
                                        reviews.length) {
                                      reviewsNumberShown = reviews.length;
                                    } else {
                                      reviewsNumberShown =
                                          reviewsNumberShown + 5;
                                    }
                                  } else {
                                    reviewsNumberShown = 3;
                                    reviewsExpanded = false;
                                  }
                                });
                              },
                              variant: AppButtonVariant.secondary,
                              size: AppButtonSize.sm,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  /// Calcula el rating promedio de las reseñas
  double _calculateAverageRating(List<ReviewModel> reviews) {
    if (reviews.isEmpty) return 0.0;
    final totalRating = reviews.fold(0, (sum, review) => sum + review.rating);
    return totalRating / reviews.length;
  }

  /// Construye una tarjeta de reseña
  Widget _buildReviewCard(ReviewModel review, ColorScheme colorScheme) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.sm),
      child: AppCard(
        padding: AppSpacing.cardPadding,
        backgroundColor: colorScheme.surfaceContainerLowest,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // Avatar del paciente (placeholder)
                CircleAvatar(
                  radius: 16,
                  backgroundColor: colorScheme.primary.withOpacity(0.1),
                  child: AppText(
                    'P',
                    style: AppTextStyle.bodySmall,
                    color: colorScheme.primary,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        'Paciente',
                        style: AppTextStyle.bodyMedium,
                        fontWeight: AppFontWeight.semiBold,
                      ),
                      AppText(
                        _formatDate(review.createdAt),
                        style: AppTextStyle.bodySmall,
                        color: colorScheme.onSurface.withOpacity(0.6),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: List.generate(5, (index) {
                    return Icon(
                      index < review.rating ? Icons.star : Icons.star_border,
                      color: Colors.amber,
                      size: 16,
                    );
                  }),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            AppText(
              review.content,
              style: AppTextStyle.bodyMedium,
              color: colorScheme.onSurface.withOpacity(0.8),
            ),
          ],
        ),
      ),
    );
  }

  /// Formatea la fecha de la reseña
  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return 'Hoy';
    } else if (difference.inDays == 1) {
      return 'Ayer';
    } else if (difference.inDays < 7) {
      return 'Hace ${difference.inDays} días';
    } else if (difference.inDays < 30) {
      final weeks = (difference.inDays / 7).floor();
      return 'Hace $weeks ${weeks == 1 ? 'semana' : 'semanas'}';
    } else {
      final months = (difference.inDays / 30).floor();
      return 'Hace $months ${months == 1 ? 'mes' : 'meses'}';
    }
  }
}
