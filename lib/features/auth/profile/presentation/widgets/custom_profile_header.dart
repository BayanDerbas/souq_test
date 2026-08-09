import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../../../../core/config/theme/app_dimensions.dart';
import '../../../../../core/constants/app_colors.dart';

class CustomProfileHeader extends StatelessWidget {
  final String name;
  final String email;
  final String? memberSince;

  const CustomProfileHeader({
    super.key,
    required this.name,
    required this.email,
    this.memberSince,
  });

  @override
  Widget build(BuildContext context) {
    final avatarSize = AppDimensions.profileAvatarSize(context);
    final initial = name.trim().isNotEmpty ? name.trim()[0] : '؟';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Row(
          textDirection: TextDirection.rtl,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: avatarSize,
              height: avatarSize,
              decoration: BoxDecoration(
                color: AppColors.white.withValues(alpha: 0.9),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                initial,
                style: const TextStyle(
                  color: AppColors.primaryPurple,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const Gap(AppDimensions.spaceM),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    name,
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: AppDimensions.fontXL,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const Gap(4),
                  Text(
                    email,
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      color: AppColors.white.withValues(alpha: 0.85),
                      fontSize: AppDimensions.fontM,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        if (memberSince != null) ...[
          const Gap(AppDimensions.spaceL),
          Text(
            memberSince!,
            style: TextStyle(
              color: AppColors.white.withValues(alpha: 0.7),
              fontSize: AppDimensions.fontS,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ],
    );
  }
}
