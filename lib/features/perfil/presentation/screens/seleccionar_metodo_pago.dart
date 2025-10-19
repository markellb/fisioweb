import 'package:fisioapp/core/design_system/spacing/app_spacing.dart';
import 'package:fisioapp/core/design_system/typography/app_typography.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_button.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_divider.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_list.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_radio.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_text.dart';
import 'package:fisioapp/features/perfil/presentation/widgets/credit_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fisioapp/data/providers/payment_methods_provider.dart';
import 'package:fisioapp/models/payment_method_data.dart';
import 'package:fisioapp/core/design_system/widgets/basics/app_card.dart';

void main() => runApp(const SeleccionarMetodoPagoScreen());

class SeleccionarMetodoPagoScreen extends ConsumerStatefulWidget {
  const SeleccionarMetodoPagoScreen({super.key});

  @override
  ConsumerState<SeleccionarMetodoPagoScreen> createState() =>
      SeleccionarMetodoPagoScreenState();
}

class SeleccionarMetodoPagoScreenState
    extends ConsumerState<SeleccionarMetodoPagoScreen> {
  bool isLightTheme = false;
  String cardNumber = '';
  String expiryDate = '';
  String cardHolderName = '';
  String cvvCode = '';
  bool isCvvFocused = false;
  bool useBackgroundImage = true;
  bool useFloatingAnimation = true;
  DigitalPaymentType? selectedPaymentType;
  int? selectedCardIndex;
  final PageController _pageController = PageController(viewportFraction: 0.9);
  int _currentPage = 0;
  final OutlineInputBorder border = OutlineInputBorder(
    borderSide: BorderSide(
      color: Colors.grey.withOpacity(0.7),
      width: 2.0,
    ),
  );
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPaymentTypeChanged(DigitalPaymentType? value) {
    setState(() {
      selectedPaymentType = value;
      selectedCardIndex = null;
    });
  }

  void _onCardSelected(int index) {
    setState(() {
      selectedCardIndex = index;
      selectedPaymentType = DigitalPaymentType.card;
    });
  }

  Widget _buildSavedCard(PaymentMethodData paymentMethod, int index) {
    final colorScheme = Theme.of(context).colorScheme;

    return AppCard(
      //margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      isClickable: true,
      backgroundColor: colorScheme.surface,
      variant: AppCardVariant.filled,
      borderColor: colorScheme.surface,
      shadowColor: colorScheme.surface,
      borderRadius: 0,
      onTap: () => _onCardSelected(index),
      child: CreditCardDisplay(
        isSelected: selectedPaymentType == DigitalPaymentType.card &&
            selectedCardIndex == index,
        onSelect: () => _onCardSelected(index),
        cardNumber: paymentMethod.last4 ?? '',
        cardHolderName: paymentMethod.titular ?? '',
        expiryDate: paymentMethod.expiryDate ?? '',
        brandAssetPath: paymentMethod.brand == 'visa'
            ? 'assets/visa.png'
            : 'assets/mastercard.png',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final savedCards = ref.watch(paymentMethodsProvider);
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Builder(
        builder: (BuildContext context) {
          return Container(
            color: colorScheme.surface,
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  const SizedBox(height: AppSpacing.xxl),
                  AppText('Elige tu método de pago',
                      style: AppTextStyle.titleLarge,
                      fontWeight: AppFontWeight.bold),
                  const SizedBox(height: AppSpacing.lg),
                  if (savedCards.isNotEmpty) ...[
                    SizedBox(
                      height: 220,
                      child: PageView.builder(
                        controller: _pageController,
                        onPageChanged: (int page) {
                          setState(() {
                            _currentPage = page;
                          });
                        },
                        itemCount: savedCards.length,
                        itemBuilder: (context, index) {
                          return _buildSavedCard(savedCards[index], index);
                        },
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        savedCards.length,
                        (index) => Container(
                          width: 8,
                          height: 8,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _currentPage == index
                                ? colorScheme.primary
                                : colorScheme.onSurface.withOpacity(0.3),
                          ),
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.lg),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: AppDivider(
                          color: colorScheme.onSurface.withOpacity(0.3),
                          size: AppDividerSize.thin,
                          variant: AppDividerVariant.solid,
                          endIndent: AppSpacing.dividerIndent,
                          indent: AppSpacing.dividerIndent,
                        ),
                      ),
                      AppText(
                        'o',
                        style: AppTextStyle.bodyMedium,
                        color: colorScheme.onSurface.withOpacity(0.3),
                        fontWeight: AppFontWeight.thin,
                      ),
                      Expanded(
                        child: AppDivider(
                          color: colorScheme.onSurface.withOpacity(0.3),
                          size: AppDividerSize.thin,
                          variant: AppDividerVariant.solid,
                          endIndent: AppSpacing.dividerIndent,
                          indent: AppSpacing.dividerIndent,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Expanded(
                    child: Column(
                      spacing: AppSpacing.md,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 0, horizontal: AppSpacing.lg),
                          child: AppCard(
                            padding: const EdgeInsets.symmetric(
                                vertical: AppSpacing.xs,
                                horizontal: AppSpacing.md),
                            variant: AppCardVariant.elevated,
                            backgroundColor: colorScheme.surfaceContainerLowest,
                            isClickable: true,
                            onTap: () => _onPaymentTypeChanged(
                                DigitalPaymentType.paypal),
                            child: Row(
                              children: [
                                AppRadio<DigitalPaymentType>(
                                  value: DigitalPaymentType.paypal,
                                  groupValue: selectedPaymentType,
                                  onChanged: _onPaymentTypeChanged,
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                AppText(
                                  'PayPal',
                                  style: AppTextStyle.bodyMedium,
                                  color: colorScheme.onSurface,
                                  fontWeight: AppFontWeight.thin,
                                ),
                                const Spacer(),
                                Image.asset(
                                  'assets/paypal.png',
                                  width: 72,
                                  height: 36,
                                  fit: BoxFit.contain,
                                  alignment: Alignment.centerRight,
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 0, horizontal: AppSpacing.lg),
                          child: AppCard(
                            padding: const EdgeInsets.symmetric(
                                vertical: AppSpacing.xs,
                                horizontal: AppSpacing.md),
                            variant: AppCardVariant.elevated,
                            backgroundColor: colorScheme.surfaceContainerLowest,
                            isClickable: true,
                            onTap: () => _onPaymentTypeChanged(
                                DigitalPaymentType.googlePay),
                            child: Row(
                              children: [
                                AppRadio<DigitalPaymentType>(
                                  value: DigitalPaymentType.googlePay,
                                  groupValue: selectedPaymentType,
                                  onChanged: _onPaymentTypeChanged,
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                AppText(
                                  'Google Pay',
                                  style: AppTextStyle.bodyMedium,
                                  color: colorScheme.onSurface,
                                  fontWeight: AppFontWeight.thin,
                                ),
                                const Spacer(),
                                Image.asset(
                                  'assets/google_pay.png',
                                  width: 50,
                                  height: 36,
                                  fit: BoxFit.contain,
                                  alignment: Alignment.centerRight,
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 0, horizontal: AppSpacing.lg),
                          child: AppCard(
                            padding: const EdgeInsets.symmetric(
                                vertical: AppSpacing.xs,
                                horizontal: AppSpacing.md),
                            variant: AppCardVariant.elevated,
                            backgroundColor: colorScheme.surfaceContainerLowest,
                            isClickable: true,
                            onTap: () => _onPaymentTypeChanged(
                                DigitalPaymentType.applePay),
                            child: Row(
                              children: [
                                AppRadio<DigitalPaymentType>(
                                  value: DigitalPaymentType.applePay,
                                  groupValue: selectedPaymentType,
                                  onChanged: _onPaymentTypeChanged,
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                AppText(
                                  'Apple Pay',
                                  style: AppTextStyle.bodyMedium,
                                  color: colorScheme.onSurface,
                                  fontWeight: AppFontWeight.thin,
                                ),
                                const Spacer(),
                                Image.asset(
                                  'assets/apple_pay.png',
                                  width: 72,
                                  height: 36,
                                  fit: BoxFit.contain,
                                  alignment: Alignment.centerRight,
                                ),
                              ],
                            ),
                          ),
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
    );
  }

  void _onValidate() {
    if (formKey.currentState?.validate() ?? false) {
      print('valid!');
    } else {
      print('invalid!');
    }
  }

  void onCreditCardModelChange(CreditCardModel creditCardModel) {
    setState(() {
      cardNumber = creditCardModel.cardNumber;
      expiryDate = creditCardModel.expiryDate;
      cardHolderName = creditCardModel.cardHolderName;
      cvvCode = creditCardModel.cvvCode;
      isCvvFocused = creditCardModel.isCvvFocused;
    });
  }
}

enum DigitalPaymentType {
  card,
  paypal,
  googlePay,
  applePay,
}
