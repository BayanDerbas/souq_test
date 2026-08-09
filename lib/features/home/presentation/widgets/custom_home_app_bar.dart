import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../../../core/constants/app_colors.dart';

class CustomHomeAppBar extends StatelessWidget {
  final String greeting;
  final String title;
  final VoidCallback onCartTap;
  final VoidCallback onProfileTap;

  const CustomHomeAppBar({
    super.key,
    required this.greeting,
    this.title = 'اكتشف المنتجات',
    required this.onCartTap,
    required this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Row(
          children: [
            _AppBarIconButton(
              icon: Icons.shopping_cart_rounded,
              onTap: onCartTap,
            ),
            const Gap(10),
            _AppBarIconButton(
              icon: Icons.person_rounded,
              onTap: onProfileTap,
            ),
          ],
        ),
        const Spacer(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              greeting,
              style: TextStyle(
                color: AppColors.white.withValues(alpha: 0.85),
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
            const Gap(4),
            Text(
              title,
              style: const TextStyle(
                color: AppColors.white,
                fontSize: 22,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _AppBarIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _AppBarIconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          color: AppColors.white.withValues(alpha: 0.18),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(icon, color: AppColors.white, size: 24),
      ),
    );
  }
}