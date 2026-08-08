import 'package:flutter/material.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/config/theme/app_dimensions.dart';

class CustomPasswordField extends StatelessWidget {
  final String hintText;
  final bool obscureText;
  final ValueChanged<String>? onChanged;
  final VoidCallback onToggleVisibility;
  final TextEditingController? controller;
  final String? errorText;

  const CustomPasswordField({
    super.key,
    required this.hintText,
    required this.obscureText,
    required this.onToggleVisibility,
    this.onChanged,
    this.controller,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    final radius = AppDimensions.radiusM;
    final fontSize = AppDimensions.adaptive<double>(
      context,
      mobile: AppDimensions.fontMS,
      tablet: AppDimensions.fontL,
    );
    final iconSize = AppDimensions.adaptive<double>(
      context,
      mobile: AppDimensions.iconSizeS,
      tablet: AppDimensions.iconSizeM,
    );
    final horizontalPadding = AppDimensions.adaptive<double>(
      context,
      mobile: AppDimensions.spaceL,
      tablet: AppDimensions.spaceXL,
    );
    final verticalPadding = AppDimensions.adaptive<double>(
      context,
      mobile: AppDimensions.spaceM + 4,
      tablet: AppDimensions.spaceL + 2,
    );

    final theme = Theme.of(context);

    return TextField(
      controller: controller,
      onChanged: onChanged,
      obscureText: obscureText,
      textAlign: TextAlign.right,
      textDirection: TextDirection.rtl,
      style: theme.textTheme.bodyLarge!.copyWith(
        color: AppColors.textDark,
        fontSize: fontSize,
      ),
      decoration: InputDecoration(
        hintText: hintText,
        errorText: errorText,
        errorMaxLines: 2,
        hintStyle: theme.inputDecorationTheme.hintStyle?.copyWith(
          color: AppColors.textMuted,
          fontSize: fontSize - 1,
        ),
        suffixIcon: Icon(Icons.lock_outline_rounded,
            color: AppColors.primaryPurple, size: iconSize),
        prefixIcon: IconButton(
          icon: Icon(
            obscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined,
            color: AppColors.textMuted,
            size: iconSize,
          ),
          onPressed: onToggleVisibility,
        ),
        filled: true,
        fillColor: AppColors.white,
        contentPadding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: verticalPadding,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: const BorderSide(color: AppColors.inputBorder, width: 1.4),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: const BorderSide(color: AppColors.inputBorder, width: 1.4),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: const BorderSide(color: AppColors.primaryPurple, width: 2),
        ),
      ),
    );
  }
}