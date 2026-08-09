import 'package:flutter/material.dart';
import '../../../../core/config/theme/app_dimensions.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/custom_gradient_button.dart';

class CustomAddToCartBar extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onAddToCart;

  const CustomAddToCartBar({
    super.key,
    required this.isLoading,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        AppDimensions.spaceL,
        AppDimensions.spaceM,
        AppDimensions.spaceL,
        AppDimensions.spaceM,
      ),
      decoration: const BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 12, offset: Offset(0, -4)),
        ],
      ),
      child: SafeArea(
        top: false,
        child: CustomGradientButton(
          label: 'إضافة إلى السلة',
          isLoading: isLoading,
          onPressed: onAddToCart,
        ),
      ),
    );
  }
}