import 'package:fisioapp/core/design_system/spacing/app_spacing.dart';
import 'package:fisioapp/core/design_system/typography/app_typography.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_text.dart';
import 'package:flutter/material.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_radio.dart';

class CreditCardDisplay extends StatelessWidget {
  final bool isSelected;
  final VoidCallback onSelect;
  final String cardNumber;
  final String cardHolderName;
  final String expiryDate;
  final String brandAssetPath;

  const CreditCardDisplay({
    Key? key,
    required this.isSelected,
    required this.onSelect,
    required this.cardNumber,
    required this.cardHolderName,
    required this.expiryDate,
    required this.brandAssetPath,
  }) : super(key: key);

  String getMaskedCardNumber(String number) {
    if (number.length < 4) return number;
    return '•••• ${number.substring(number.length - 4)}';
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: LinearGradient(
              //begin: Alignment.topLeft,
              //end: Alignment.bottomRight,
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
              colors: [
                colorScheme.tertiary,
                colorScheme.secondary,
                colorScheme.primary,
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xs),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Visa logo top right
                Row(
                  children: [
                    const Spacer(),
                    Image.asset(
                      alignment: Alignment.topRight,
                      brandAssetPath,
                      width: 96,
                      height: 48,
                      fit: BoxFit.contain,
                    ),
                  ],
                ),
                // Card number
                Row(
                  children: [
                    AppText(
                      getMaskedCardNumber(cardNumber),
                      style: AppTextStyle.headlineSmall,
                      color: colorScheme.onPrimaryContainer,
                      fontWeight: AppFontWeight.bold,
                    ),
                  ],
                ),
                // Cardholder name
                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          'TITULAR',
                          style: AppTextStyle.labelSmall,
                          color: colorScheme.onPrimary.withOpacity(0.6),
                          fontWeight: AppFontWeight.extraLight,
                        ),
                        AppText(
                          cardHolderName.toUpperCase(),
                          style: AppTextStyle.bodyLarge,
                          color: colorScheme.onPrimary,
                          fontWeight: AppFontWeight.regular,
                        ),
                      ],
                    ),
                    const Spacer(),
                    // Expiry date
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        AppText(
                          'EXPIRA',
                          style: AppTextStyle.labelSmall,
                          color: colorScheme.onPrimary.withOpacity(0.6),
                          fontWeight: AppFontWeight.extraLight,
                        ),
                        AppText(
                          expiryDate,
                          style: AppTextStyle.bodyLarge,
                          color: colorScheme.onPrimary,
                          fontWeight: AppFontWeight.regular,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        Positioned(
          top: AppSpacing.sm,
          left: AppSpacing.sm,
          child: AppRadio<bool>(
            value: true,
            groupValue: isSelected,
            onChanged: (_) => onSelect(),
            size: AppRadioSize.md,
            variant: AppRadioVariant.surface,
          ),
        ),
      ],
    );
  }
}
