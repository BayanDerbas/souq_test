import 'package:flutter/material.dart';
import '../../../../core/config/theme/app_dimensions.dart';
import '../../../../core/constants/app_colors.dart';

class CustomPriceRow extends StatelessWidget {
  final double price;

  const CustomPriceRow({super.key, required this.price});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          '${price} \$',
          style: TextStyle(
            fontSize: AppDimensions.adaptive<double>(
              context,
              mobile: 24,
              tablet: 28,
              desktop: 30,
            ),
            fontWeight: FontWeight.bold,
            color: AppColors.primaryPurple,
          ),
        ),
      ],
    );
  }
}