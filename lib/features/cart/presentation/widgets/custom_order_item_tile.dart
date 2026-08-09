import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../../../core/config/theme/app_dimensions.dart';
import '../../../../core/constants/app_colors.dart';

class CustomOrderItemTile extends StatelessWidget {
  final String name;
  final String imageUrl;
  final double price;
  final int quantity;

  const CustomOrderItemTile({
    super.key,
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.quantity,
  });

  @override
  Widget build(BuildContext context) {
    final imageSize = AppDimensions.cartItemImageSize(context) * 0.75;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.spaceM,
        vertical: AppDimensions.spaceS,
      ),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.lightGrey)),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppDimensions.radiusS),
            child: Image.network(
              imageUrl,
              width: imageSize,
              height: imageSize,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => Container(
                width: imageSize,
                height: imageSize,
                color: AppColors.lightGrey,
                child: const Icon(Icons.image_not_supported_outlined,
                    color: AppColors.grey, size: 18),
              ),
            ),
          ),
          const Gap(AppDimensions.spaceM),
          Expanded(
            child: Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: AppDimensions.fontM,
                color: AppColors.textDark,
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${price.toStringAsFixed(0)} ر.س',
                style: const TextStyle(
                  color: AppColors.primaryPurple,
                  fontWeight: FontWeight.bold,
                  fontSize: AppDimensions.fontS,
                ),
              ),
              const Gap(2),
              Text(
                'الكمية: $quantity',
                style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: AppDimensions.fontXS,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}