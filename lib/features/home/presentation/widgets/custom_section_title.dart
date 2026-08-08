import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class CustomSectionTitle extends StatelessWidget {
  final String title;
  final String actionLabel;
  final VoidCallback? onActionTap;

  const CustomSectionTitle({
    super.key,
    required this.title,
    this.actionLabel = 'عرض الكل',
    this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (onActionTap != null)
          GestureDetector(
            onTap: onActionTap,
            child: Text(
              actionLabel,
              style: const TextStyle(color: AppColors.primaryPurple, fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ),
        const Spacer(),
        Text(
          title,
          style: const TextStyle(color: AppColors.textDark, fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
