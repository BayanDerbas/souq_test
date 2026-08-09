import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../../../core/config/theme/app_dimensions.dart';
import '../../../../core/constants/app_colors.dart';

class CustomProductInfoHeader extends StatelessWidget {
  final String category;
  final String name;
  final double rating;
  final int ratingCount;

  const CustomProductInfoHeader({
    super.key,
    required this.category,
    required this.name,
    required this.rating,
    required this.ratingCount,
  });

  @override
  Widget build(BuildContext context) {
    final titleFontSize = AppDimensions.titleFontSize(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          category,
          style: const TextStyle(
            color: AppColors.primaryPurple,
            fontWeight: FontWeight.w600,
            fontSize: AppDimensions.fontM,
          ),
        ),
        const Gap(AppDimensions.spaceXS),
        Text(
          name,
          style: TextStyle(
            fontSize: titleFontSize,
            fontWeight: FontWeight.bold,
            color: AppColors.textDark,
          ),
        ),
        const Gap(AppDimensions.spaceS),
        Row(
          children: [
            ...List.generate(5, (index) {
              final filled = index < rating.round();
              return Icon(
                filled ? Icons.star_rounded : Icons.star_border_rounded,
                color: Colors.amber,
                size: AppDimensions.iconSizeS,
              );
            }),
            const Gap(AppDimensions.spaceXS),
            Text(
              '$rating',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: AppDimensions.fontS,
                color: AppColors.textDark,
              ),
            ),
            const Gap(AppDimensions.spaceXS),
            Text(
              '($ratingCount تقييم)',
              style: const TextStyle(
                color: AppColors.textMuted,
                fontSize: AppDimensions.fontS,
              ),
            ),
          ],
        ),
      ],
    );
  }
}