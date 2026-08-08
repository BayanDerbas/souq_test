import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../config/theme/app_dimensions.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final IconData icon;
  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final bool enabled;
  final String? errorText;

  const CustomTextField({
    super.key,
    required this.hintText,
    required this.icon,
    this.onChanged,
    this.controller,
    this.keyboardType = TextInputType.text,
    this.enabled = true,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fontSize = AppDimensions.adaptive<double>(
      context,
      mobile: AppDimensions.fontMS,
      tablet: AppDimensions.fontL,
    );
    final radius = AppDimensions.radiusM;

    return TextField(
      controller: controller,
      onChanged: onChanged,
      keyboardType: keyboardType,
      enabled: enabled,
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
        suffixIcon: Icon(icon, color: AppColors.primaryPurple, size: 20),
        filled: true,
        fillColor: AppColors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide:
              const BorderSide(color: AppColors.inputBorder, width: 1.4),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide:
              const BorderSide(color: AppColors.inputBorder, width: 1.4),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide:
              const BorderSide(color: AppColors.primaryPurple, width: 2),
        ),
      ),
    );
  }
}