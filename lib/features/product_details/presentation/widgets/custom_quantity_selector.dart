import 'package:flutter/material.dart';
import '../../../../../../core/config/theme/app_dimensions.dart';
import '../../../../../../core/constants/app_colors.dart';

class CustomQuantitySelector extends StatelessWidget {
  final int quantity;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;

  const CustomQuantitySelector({
    super.key,
    required this.quantity,
    required this.onIncrease,
    required this.onDecrease,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.inputBorder, width: 1.4),
            borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _StepButton(
                icon: Icons.remove_rounded,
                onTap: quantity > 1 ? onDecrease : null,
              ),
              SizedBox(
                width: 36,
                child: Text(
                  '$quantity',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: AppDimensions.fontL,
                    color: AppColors.textDark,
                  ),
                ),
              ),
              _StepButton(icon: Icons.add_rounded, onTap: onIncrease),
            ],
          ),
        ),
        const Spacer(),
        const Text(
          ': الكمية',
          style: TextStyle(
            fontSize: AppDimensions.fontL,
            color: AppColors.textDark,
          ),
        ),
      ],
    );
  }
}

class _StepButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;

  const _StepButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppDimensions.radiusM),
      child: SizedBox(
        width: 36,
        height: 36,
        child: Icon(
          icon,
          color: enabled ? AppColors.primaryPurple : AppColors.grey,
          size: AppDimensions.iconSizeS,
        ),
      ),
    );
  }
}