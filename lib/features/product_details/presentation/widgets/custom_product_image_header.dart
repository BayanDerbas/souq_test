import 'package:flutter/material.dart';
import '../../../../core/config/theme/app_dimensions.dart';
import '../../../../core/constants/app_colors.dart';

class CustomProductImageHeader extends StatelessWidget {
  final String imageUrl;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  final VoidCallback onBackTap;

  const CustomProductImageHeader({
    super.key,
    required this.imageUrl,
    required this.isFavorite,
    required this.onFavoriteTap,
    required this.onBackTap,
  });

  @override
  Widget build(BuildContext context) {
    final imageHeight = AppDimensions.adaptive<double>(
      context,
      mobile: 300,
      tablet: 380,
      desktop: 420,
    );

    final topSafeArea = MediaQuery.paddingOf(context).top;

    return SizedBox(
      height: imageHeight + topSafeArea,
      width: double.infinity,
      child: Stack(
        children: [
          Positioned(
            top: topSafeArea,
            left: 0,
            right: 0,
            height: imageHeight,
            child: Image.network(
              imageUrl,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => Container(
                color: AppColors.lightGrey,
                child: const Icon(Icons.image_not_supported_outlined,
                    color: AppColors.grey, size: 48),
              ),
            ),
          ),
          Positioned(
            top: topSafeArea + AppDimensions.spaceS,
            right: AppDimensions.spaceL,
            child: _CircleIconButton(
              icon: Icons.chevron_right_rounded,
              iconColor: AppColors.textDark,
              onTap: onBackTap,
            ),
          ),
        ],
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  const _CircleIconButton({
    required this.icon,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      shape: const CircleBorder(),
      elevation: 3,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: AppDimensions.iconSizeXXL + 10,
          height: AppDimensions.iconSizeXXL + 10,
          child: Icon(icon, color: iconColor, size: AppDimensions.iconSizeXL),
        ),
      ),
    );
  }
}