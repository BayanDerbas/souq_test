import 'package:flutter/material.dart';
import '../../../../core/config/theme/app_dimensions.dart';
import '../../../../core/constants/app_colors.dart';

class CustomOrderSummaryHeader extends StatelessWidget {
  final double totalPrice;
  final String date;
  final int itemCount;

  const CustomOrderSummaryHeader({
    super.key,
    required this.totalPrice,
    required this.date,
    required this.itemCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spaceL),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('الإجمالي',
                  style: TextStyle(
                      color: AppColors.textMuted, fontSize: AppDimensions.fontS)),
              const SizedBox(height: 4),
              Text(
                '${totalPrice.toStringAsFixed(0)} ر.س',
                style: const TextStyle(
                  color: AppColors.primaryPurple,
                  fontWeight: FontWeight.bold,
                  fontSize: AppDimensions.fontL,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text('today',
                  style: TextStyle(
                      color: AppColors.textMuted, fontSize: AppDimensions.fontXS)),
              const SizedBox(height: 4),
              Text(
                '$date - $itemCount منتج',
                style: const TextStyle(
                  color: AppColors.textDark,
                  fontWeight: FontWeight.w600,
                  fontSize: AppDimensions.fontS,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}