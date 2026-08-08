import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../../../../core/constants/app_colors.dart';

class CustomBrandHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final double iconBoxSize;

  const CustomBrandHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.icon = Icons.lock_outline_rounded,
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
            borderRadius: BorderRadius.circular(iconBoxSize * 0.28),
            border: Border.all(color: AppColors.white.withValues(alpha: 0.4)),
          ),
          child: Icon(icon, color: AppColors.white, size: iconBoxSize * 0.45),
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
