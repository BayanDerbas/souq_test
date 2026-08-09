import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../../../core/config/theme/app_dimensions.dart';
import '../../../../core/constants/app_colors.dart';

enum CartTab { saved, current }

class CustomCartTabSwitcher extends StatelessWidget {
  final CartTab selectedTab;
  final int savedCount;
  final int currentCount;
  final ValueChanged<CartTab> onChanged;

  const CustomCartTabSwitcher({
    super.key,
    required this.selectedTab,
    required this.savedCount,
    required this.currentCount,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spaceXS),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
      ),
      child: Row(
        children: [
          Expanded(
            child: _TabButton(
              label: 'المحفوظة',
              icon: Icons.bookmark_border_rounded,
              count: savedCount,
              badgeColor: Colors.orangeAccent,
              isSelected: selectedTab == CartTab.saved,
              onTap: () => onChanged(CartTab.saved),
            ),
          ),
          const Gap(AppDimensions.spaceXS),
          Expanded(
            child: _TabButton(
              label: 'السلة الحالية',
              icon: Icons.shopping_bag_outlined,
              count: currentCount,
              badgeColor: Colors.redAccent,
              isSelected: selectedTab == CartTab.current,
              onTap: () => onChanged(CartTab.current),
            ),
          ),
        ],
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final int count;
  final Color badgeColor;
  final bool isSelected;
  final VoidCallback onTap;

  const _TabButton({
    required this.label,
    required this.icon,
    required this.count,
    required this.badgeColor,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final fg = isSelected ? AppColors.primaryPurple : AppColors.white;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppDimensions.radiusM),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: AppDimensions.spaceS),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if(count > 0) 
            _CountBadge(count: count, color: badgeColor),
            const Gap(AppDimensions.spaceXS),
            Icon(icon, color: fg, size: AppDimensions.cartTabIconSize(context)),
            const Gap(AppDimensions.spaceXS),
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: fg,
                  fontSize: AppDimensions.fontM,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CountBadge extends StatelessWidget {
  final int count;
  final Color color;

  const _CountBadge({required this.count, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
      child: Text(
        '$count',
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: AppColors.white,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}