import 'package:flutter/material.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/config/theme/app_dimensions.dart';

class CustomAuthTabSwitcher extends StatelessWidget {
  final String firstLabel;
  final String secondLabel;
  final bool isFirstSelected;
  final ValueChanged<bool> onChanged;

  const CustomAuthTabSwitcher({
    super.key,
    required this.firstLabel,
    required this.secondLabel,
    required this.isFirstSelected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final radius = AppDimensions.adaptive<double>(
      context,
      mobile: 26,
      tablet: 30,
      desktop: 32,
    );
    final verticalPadding = AppDimensions.adaptive<double>(
      context,
      mobile: AppDimensions.spaceM,
      tablet: AppDimensions.spaceL,
    );
    final fontSize = AppDimensions.adaptive<double>(
      context,
      mobile: AppDimensions.fontSM,
      tablet: AppDimensions.fontM,
      desktop: AppDimensions.fontL,
    );

    return Container(
      padding: const EdgeInsets.all(AppDimensions.spaceXS),
      decoration: BoxDecoration(
        color: AppColors.lightPurple.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(radius + 4),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final tabWidth = (constraints.maxWidth - AppDimensions.spaceS) / 2;

          return Stack(
            children: [
              AnimatedPositioned(
                duration: const Duration(milliseconds: 280),
                curve: Curves.easeOutCubic,
                left: isFirstSelected ? tabWidth : 0,
                top: 0,
                bottom: 0,
                width: tabWidth,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: AppColors.buttonGradient,
                    borderRadius: BorderRadius.circular(radius),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryPurple.withValues(alpha: 0.35),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: _TabItem(
                      label: secondLabel,
                      isSelected: !isFirstSelected,
                      verticalPadding: verticalPadding,
                      fontSize: fontSize,
                      onTap: () => onChanged(false),
                    ),
                  ),
                  Expanded(
                    child: _TabItem(
                      label: firstLabel,
                      isSelected: isFirstSelected,
                      verticalPadding: verticalPadding,
                      fontSize: fontSize,
                      onTap: () => onChanged(true),
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  final String label;
  final bool isSelected;
  final double verticalPadding;
  final double fontSize;
  final VoidCallback onTap;

  const _TabItem({
    required this.label,
    required this.isSelected,
    required this.verticalPadding,
    required this.fontSize,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: verticalPadding),
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOut,
              style:
                  (Theme.of(context).textTheme.bodyMedium ?? const TextStyle())
                      .copyWith(
                        color: isSelected
                            ? AppColors.white
                            : AppColors.textMuted,
                        fontWeight: FontWeight.bold,
                        fontSize: isSelected ? fontSize + 0.5 : fontSize,
                      ),
              child: Text(label, maxLines: 1),
            ),
          ),
        ),
      ),
    );
  }
}
