import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class CustomHomeAppBar extends StatelessWidget {
  final String greeting;
  final String userName;
  final int cartCount;
  final VoidCallback onCartTap;

  const CustomHomeAppBar({
    super.key,
    required this.greeting,
    required this.userName,
    required this.cartCount,
    required this.onCartTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            IconButton(
              onPressed: onCartTap,
              icon: const Icon(Icons.shopping_bag_outlined, color: AppColors.white, size: 26),
            ),
            if (cartCount > 0)
              Positioned(
                right: 4,
                top: 4,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.redAccent,
                    shape: BoxShape.circle,
                  ),
                  constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
                  child: Text(
                    '$cartCount',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: AppColors.white, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
          ],
        ),
        const Spacer(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(userName,
                style: const TextStyle(color: AppColors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            Text(greeting,
                style: TextStyle(color: AppColors.white.withValues(alpha: 0.8), fontSize: 12)),
          ],
        ),
      ],
    );
  }
}
