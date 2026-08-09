import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../../../core/config/theme/app_dimensions.dart';
import '../../../../core/constants/app_colors.dart';

class CustomProductDescription extends StatelessWidget {
  final String description;

  const CustomProductDescription({
    super.key,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppDimensions.spaceL),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          const Text(
            'وصف المنتج',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: AppDimensions.fontL,
              color: AppColors.textDark,
            ),
          ),
          const Gap(AppDimensions.spaceS),
          Text(
            description,
            style: const TextStyle(
              color: AppColors.textMuted,
              fontSize: AppDimensions.fontM,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}