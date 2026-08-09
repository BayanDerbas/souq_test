import 'package:flutter/material.dart';
import '../../../../../core/config/theme/app_dimensions.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/widgets/custom_loading.dart';

class CustomLogoutButton extends StatelessWidget {
  final VoidCallback onTap;
  final bool isLoading;

  const CustomLogoutButton({
    super.key,
    required this.onTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isLoading ? null : onTap,
      borderRadius: BorderRadius.circular(AppDimensions.radiusM),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          vertical: AppDimensions.spaceM,
        ),
        decoration: BoxDecoration(
          color: AppColors.error.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        ),
        alignment: Alignment.center,
        child: isLoading
            ? CustomLoading()
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Text(
                    'تسجيل الخروج',
                    style: TextStyle(
                      color: AppColors.error,
                      fontSize: AppDimensions.fontM,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(width: 8),
                  Icon(Icons.logout_rounded, color: AppColors.error, size: 18),
                ],
              ),
      ),
    );
  }
}