import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../../core/assets/assets.gen.dart';
import '../../../../../core/constants/app_colors.dart';

class CustomBrandHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final double iconBoxSize;

  const CustomBrandHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.iconBoxSize = 90,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: iconBoxSize,
          height: iconBoxSize,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: AppColors.lightPurple.withValues(alpha: 0.4),
            ),
          ),
          // alignment: Alignment.center,
          child: Assets.appIcon.image(
            // width: iconBoxSize * 0.65,
            // height: iconBoxSize * 0.65,
            // fit: BoxFit.contain,
          ),
        ),

        const Gap(16),

        Text(
          title,
          style: const TextStyle(
            color: AppColors.white,
            fontSize: 34,
            fontWeight: FontWeight.bold,
          ),
        ),

        const Gap(6),

        Text(
          subtitle,
          style: TextStyle(
            color: AppColors.white.withValues(alpha: 0.85),
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}