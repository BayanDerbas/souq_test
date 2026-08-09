import 'package:flutter/material.dart';
import '../../../../core/config/theme/app_dimensions.dart';
import '../../../../core/constants/app_colors.dart';

class CustomCartSummaryBar extends StatelessWidget {
  final double totalPrice;

  const CustomCartSummaryBar({super.key, required this.totalPrice});

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = AppDimensions.horizontalPadding(context);
    final maxWidth = AppDimensions.maxContentWidth(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: AppDimensions.spaceM,
      ),
      decoration: const BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 12,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Center(
          heightFactor: 1, // shrink-wrap height — don't fill the screen
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${totalPrice} \$',
                  style: TextStyle(
                    fontSize: AppDimensions.summaryFontSize(context),
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryPurple,
                  ),
                ),
                Text(
                  'الإجمالي',
                  style: TextStyle(
                    fontSize: AppDimensions.fontL,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textDark,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
