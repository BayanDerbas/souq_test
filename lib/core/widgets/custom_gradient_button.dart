// core/widgets/custom_gradient_button.dart
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../config/theme/app_dimensions.dart';

class CustomGradientButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final double? height;

  const CustomGradientButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.height, 
  });

  @override
  Widget build(BuildContext context) {
    final resolvedHeight = height ??
        AppDimensions.adaptive<double>(
          context,
          mobile: AppDimensions.buttonHeight,
          tablet: AppDimensions.buttonHeight + 6,
          desktop: AppDimensions.buttonHeight + 10,
        );
    final radius = AppDimensions.radiusM;
    final fontSize = AppDimensions.adaptive<double>(
      context,
      mobile: AppDimensions.fontL,
      tablet: AppDimensions.fontXL,
    );

    return SizedBox(
      width: double.infinity,
      height: resolvedHeight,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: AppColors.buttonGradient,
          borderRadius: BorderRadius.circular(radius),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryPurple.withValues(alpha: 0.4),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(radius),
            onTap: isLoading ? null : onPressed,
            child: Center(
              child: isLoading
                  ? SizedBox(
                      width: fontSize + 6,
                      height: fontSize + 6,
                      child: const CircularProgressIndicator(
                        strokeWidth: 2.5,
                        valueColor: AlwaysStoppedAnimation(AppColors.white),
                      ),
                    )
                  : Text(
                      label,
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: fontSize,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}