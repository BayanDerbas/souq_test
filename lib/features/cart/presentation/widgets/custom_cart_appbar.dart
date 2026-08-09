import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/config/theme/app_dimensions.dart';
import '../../../../core/constants/app_colors.dart';

class CustomCartAppBar extends StatelessWidget {
  final String title;

  const CustomCartAppBar({super.key, this.title = 'سلة التسوق'});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20.0),
      child: Row(
        children: [
          InkWell(
            onTap: () => context.pop(),
            borderRadius: BorderRadius.circular(AppDimensions.radiusS),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.white.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(AppDimensions.radiusS),
              ),
              child: const Icon(Icons.chevron_left_rounded,
                  color: AppColors.white, size: 30),
            ),
          ),
          const Spacer(),
          Text(
            title,
            style: TextStyle(
              color: AppColors.white,
              fontSize: AppDimensions.titleFontSize(context),
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}