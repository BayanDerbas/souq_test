import 'package:flutter/material.dart';
import '../../../../core/config/theme/app_dimensions.dart';
import '../../../../core/constants/app_colors.dart';

class CustomSaveCartButton extends StatelessWidget {
  final VoidCallback onTap;

  const CustomSaveCartButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final iconSize = AppDimensions.adaptive<double>(
      context,
      mobile: 14,
      tablet: 16,
      desktop: 18,
    );
    final fontSize = AppDimensions.adaptive<double>(
      context,
      mobile: AppDimensions.fontS,
      tablet: AppDimensions.fontM,
      desktop: AppDimensions.fontM,
    );

    return Padding(
      padding: const EdgeInsets.only(top: AppDimensions.spaceM),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.adaptive<double>(
              context,
              mobile: AppDimensions.spaceM,
              tablet: AppDimensions.spaceL,
            ),
            vertical: AppDimensions.spaceXS + 2,
          ),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(AppDimensions.radiusL),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: iconSize + 8,
                height: iconSize + 8,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.deepPurple,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.bookmark_rounded,
                  color: AppColors.white,
                  size: iconSize,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'حفظ السلة',
                style: TextStyle(
                  color: AppColors.deepPurple,
                  fontWeight: FontWeight.w700,
                  fontSize: fontSize,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}