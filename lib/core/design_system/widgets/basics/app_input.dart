import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../spacing/app_spacing.dart';
import '../../typography/app_typography.dart';

/// Input variants that define the visual style of the input field
enum AppInputVariant {
  /// Outlined input with a border around the field
  outlined,
  /// Filled input with a background color
  filled,
  /// Underlined input with a bottom border only
  underlined,
}

/// Input types that define the keyboard type and validation behavior
enum AppInputType {
  /// Standard text input
  text,
  /// Password input with obscured text
  password,
  /// Email input with email keyboard and validation
  email,
  /// Number input with numeric keyboard
  number,
  /// Phone input with phone keyboard
  phone,
  /// Multiline text input
  multiline,
}

/// A customizable input widget that supports multiple variants, types, and states.
/// 
/// This widget provides a consistent input field design across the application with
/// support for different visual styles, input types, and validation states.
class AppInput extends StatelessWidget {
  /// Optional label text displayed above the input field
  final String? label;
  
  /// Optional hint text displayed inside the input field when empty
  final String? hint;
  
  /// Optional error message displayed below the input field
  final String? error;
  
  /// Controller for the input field
  final TextEditingController? controller;
  
  /// Callback function when the input value changes
  final ValueChanged<String>? onChanged;
  
  /// Callback function when the input field is tapped
  final VoidCallback? onTap;
  
  /// Whether the input field is enabled
  final bool isEnabled;
  
  /// Whether the input field is read-only
  final bool isReadOnly;
  
  /// Whether the input field is required
  final bool isRequired;
  
  /// The visual style variant of the input field
  final AppInputVariant variant;
  
  /// The type of input field
  final AppInputType type;
  
  /// Maximum number of lines for multiline input
  final int? maxLines;
  
  /// Minimum number of lines for multiline input
  final int? minLines;
  
  /// Maximum length of the input text
  final int? maxLength;
  
  /// List of input formatters to apply to the input
  final List<TextInputFormatter>? inputFormatters;
  
  /// Optional widget displayed before the input text
  final Widget? prefixIcon;
  
  /// Optional widget displayed after the input text
  final Widget? suffixIcon;
  
  /// The action button on the keyboard
  final TextInputAction? textInputAction;
  
  /// Focus node for controlling the input focus
  final FocusNode? focusNode;
  
  /// Text capitalization behavior
  final TextCapitalization textCapitalization;
  
  /// Whether the input field should automatically focus
  final bool autofocus;
  
  /// Function to validate the input value
  final String? Function(String?)? validator;

  /// Text style for the label text
  final AppTextStyle? labelStyle;

  /// Font weight for the label text
  final AppFontWeight? labelWeight;

  /// Text style for the hint text
  final AppTextStyle? hintStyle;

  /// Font weight for the hint text
  final AppFontWeight? hintWeight;

  /// Text style for the error text
  final AppTextStyle? errorStyle;

  /// Font weight for the error text
  final AppFontWeight? errorWeight;

  /// Text style for the input text
  final AppTextStyle? inputStyle;

  /// Font weight for the input text
  final AppFontWeight? inputWeight;

  /// Text style for the required indicator (*)
  final AppTextStyle? requiredStyle;

  /// Font weight for the required indicator (*)
  final AppFontWeight? requiredWeight;

  /// Border radius for the input field
  final double? borderRadius;

  /// Border width for the input field
  final double? borderWidth;

  /// Border color for the input field when enabled
  final Color? borderColor;

  /// Border color for the input field when focused
  final Color? focusedBorderColor;

  /// Border color for the input field when disabled
  final Color? disabledBorderColor;

  /// Border color for the input field when in error state
  final Color? errorBorderColor;

  /// Background color for the input field
  final Color? backgroundColor;

  /// Background color for the input field when disabled
  final Color? disabledBackgroundColor;

  /// Color for the input text
  final Color? textColor;

  /// Color for the hint text
  final Color? hintColor;

  /// Color for the label text
  final Color? labelColor;

  /// Color for the error text
  final Color? errorColor;

  /// Color for the required indicator (*)
  final Color? requiredColor;

  /// Creates a new [AppInput] widget
  const AppInput({
    super.key,
    this.label,
    this.hint,
    this.error,
    this.controller,
    this.onChanged,
    this.onTap,
    this.isEnabled = true,
    this.isReadOnly = false,
    this.isRequired = false,
    this.variant = AppInputVariant.outlined,
    this.type = AppInputType.text,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.inputFormatters,
    this.prefixIcon,
    this.suffixIcon,
    this.textInputAction,
    this.focusNode,
    this.textCapitalization = TextCapitalization.none,
    this.autofocus = false,
    this.validator,
    this.labelStyle,
    this.labelWeight,
    this.hintStyle,
    this.hintWeight,
    this.errorStyle,
    this.errorWeight,
    this.inputStyle,
    this.inputWeight,
    this.requiredStyle,
    this.requiredWeight,
    this.borderRadius,
    this.borderWidth,
    this.borderColor,
    this.focusedBorderColor,
    this.disabledBorderColor,
    this.errorBorderColor,
    this.backgroundColor,
    this.disabledBackgroundColor,
    this.textColor,
    this.hintColor,
    this.labelColor,
    this.errorColor,
    this.requiredColor,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final inputDecoration = _getInputDecoration(context);
    final keyboardType = _getKeyboardType();
    final obscureText = type == AppInputType.password;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Row(
            children: [
              Text(
                label!,
                style: _getTextStyle(
                  context,
                  labelStyle ?? AppTextStyle.bodyMedium,
                  labelWeight,
                  labelColor ?? colorScheme.onSurface,
                ),
              ),
              if (isRequired) ...[
                const SizedBox(width: AppSpacing.xs),
                Text(
                  '*',
                  style: _getTextStyle(
                    context,
                    requiredStyle ?? AppTextStyle.bodyMedium,
                    requiredWeight,
                    requiredColor ?? colorScheme.error,
                  ),
                ),
              ],
            ],
          ),
          SizedBox(height: AppSpacing.sm),
        ],
        TextFormField(
          controller: controller,
          onChanged: onChanged,
          onTap: onTap,
          enabled: isEnabled,
          readOnly: isReadOnly,
          maxLines: maxLines,
          minLines: minLines,
          maxLength: maxLength,
          inputFormatters: inputFormatters,
          keyboardType: keyboardType,
          obscureText: obscureText,
          textInputAction: textInputAction,
          focusNode: focusNode,
          textCapitalization: textCapitalization,
          autofocus: autofocus,
          validator: validator,
          decoration: inputDecoration,
          style: _getTextStyle(
            context,
            inputStyle ?? AppTextStyle.bodyLarge,
            inputWeight,
            textColor ?? colorScheme.onSurface,
          ),
        ),
        if (error != null) ...[
          SizedBox(height: AppSpacing.xs),
          Text(
            error!,
            style: _getTextStyle(
              context,
              errorStyle ?? AppTextStyle.bodySmall,
              errorWeight,
              errorColor ?? colorScheme.error,
            ),
          ),
        ],
      ],
    );
  }

  /// Returns the input decoration based on the current variant and state
  InputDecoration _getInputDecoration(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final baseDecoration = InputDecoration(
      hintText: hint,
      hintStyle: _getTextStyle(
        context,
        hintStyle ?? AppTextStyle.bodyLarge,
        hintWeight,
        hintColor ?? colorScheme.onSurfaceVariant,
      ),
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      contentPadding: AppSpacing.inputPadding,
      border: _getBorder(context),
      enabledBorder: _getBorder(context),
      focusedBorder: _getBorder(context, isFocused: true),
      errorBorder: _getBorder(context, isError: true),
      focusedErrorBorder: _getBorder(context, isFocused: true, isError: true),
      filled: variant == AppInputVariant.filled,
      fillColor: _getBackgroundColor(context),
    );

    return baseDecoration;
  }

  /// Returns the appropriate border based on the current variant and state
  InputBorder _getBorder(
    BuildContext context, {
    bool isFocused = false,
    bool isError = false,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final color = _getBorderColor(context, isFocused: isFocused, isError: isError);
    final width = borderWidth ?? 1.0;
    final radius = borderRadius ?? AppSpacing.borderRadiusMd;

    return switch (variant) {
      AppInputVariant.outlined => OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: BorderSide(color: color, width: width),
        ),
      AppInputVariant.filled => OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: BorderSide(color: color, width: width),
        ),
      AppInputVariant.underlined => UnderlineInputBorder(
          borderSide: BorderSide(color: color, width: width),
        ),
    };
  }

  /// Returns the appropriate border color based on the current state
  Color _getBorderColor(
    BuildContext context, {
    bool isFocused = false,
    bool isError = false,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    if (!isEnabled) {
      return disabledBorderColor ?? colorScheme.outline.withOpacity(0.38);
    }

    if (isError) {
      return errorBorderColor ?? colorScheme.error;
    }

    if (isFocused) {
      return focusedBorderColor ?? colorScheme.primary;
    }

    return borderColor ?? colorScheme.outline;
  }

  /// Returns the appropriate background color based on the current state
  Color? _getBackgroundColor(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    if (!isEnabled) {
      return disabledBackgroundColor ?? colorScheme.surfaceVariant.withOpacity(0.38);
    }

    if (variant == AppInputVariant.filled) {
      return backgroundColor ?? colorScheme.surface;
    }

    return null;
  }

  /// Returns the appropriate keyboard type based on the input type
  TextInputType _getKeyboardType() {
    return switch (type) {
      AppInputType.text => TextInputType.text,
      AppInputType.password => TextInputType.visiblePassword,
      AppInputType.email => TextInputType.emailAddress,
      AppInputType.number => TextInputType.number,
      AppInputType.phone => TextInputType.phone,
      AppInputType.multiline => TextInputType.multiline,
    };
  }

  /// Returns a TextStyle with the given style, weight, and color
  TextStyle _getTextStyle(
    BuildContext context,
    AppTextStyle style,
    AppFontWeight? weight,
    Color color,
  ) {
    final baseStyle = AppTypography.getTextStyle(style);
    return baseStyle.copyWith(
      color: color,
      fontWeight: weight != null ? AppTypography.getFontWeight(weight) : baseStyle.fontWeight,
    );
  }
} 