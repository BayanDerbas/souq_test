import 'package:elkood_store/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class CustomLoading extends StatelessWidget {
  final Color? color;

  const CustomLoading({super.key, this.color});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(
        color: color ?? AppColors.primaryPurple,
      ),
    );
  }
}