import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class CustomRefreshIndicator extends StatelessWidget {
  final Future<void> Function() onRefresh;
  final Widget child;
  final double? displacement;

  const CustomRefreshIndicator({
    super.key,
    required this.onRefresh,
    required this.child,
    this.displacement,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      color: AppColors.primaryPurple,
      backgroundColor: AppColors.white,
      strokeWidth: 2.5,
      displacement: displacement ?? 50,
      child: child,
    );
  }
}