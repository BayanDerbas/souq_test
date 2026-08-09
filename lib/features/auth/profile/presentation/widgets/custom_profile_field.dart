import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../../../../core/config/theme/app_dimensions.dart';
import '../../../../../core/constants/app_colors.dart';

class CustomProfileField extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final bool obscureText;

  const CustomProfileField({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    final displayValue = obscureText ? '•' * 8 : value;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textMuted,
            fontSize: AppDimensions.fontS,
            fontWeight: FontWeight.w600,
          ),
        ),
        const Gap(AppDimensions.spaceS),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.spaceM,
            vertical: AppDimensions.spaceM,
          ),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(AppDimensions.radiusM),
            border: Border.all(color: AppColors.lightGrey),
          ),
          child: Row(
            children: [
              Icon(icon, color: AppColors.primaryPurple, size: 20),
              const Gap(AppDimensions.spaceS),
              Expanded(
                child: Text(
                  displayValue,
                  textAlign: TextAlign.right,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.textDark,
                    fontSize: AppDimensions.fontM,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}