import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../../../core/config/theme/app_dimensions.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/helper/date_helper.dart';
import '../../domain/entities/cart_item_entity.dart';

class CustomSavedCartCard extends StatelessWidget {
  final String? ownerLabel;
  final String? date;
  final double totalPrice;
  final List<CartItemEntity> items;

  const CustomSavedCartCard({
    super.key,
    this.ownerLabel,
    this.date,
    required this.totalPrice,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppDimensions.spaceL),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text(
                      'الإجمالي',
                      style: TextStyle(
                        color: AppColors.textMuted,
                        fontSize: AppDimensions.fontS,
                      ),
                    ),
                    const Gap(4),
                    Text(
                      '${totalPrice} \$',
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
                    Text(
                      ownerLabel ?? 'اليوم',
                      style: const TextStyle(
                        color: AppColors.textMuted,
                        fontSize: AppDimensions.fontS,
                      ),
                    ),
                    const Gap(4),
                    Text(
                      arabicCartDateLabel(date, items.length),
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
          ),
          const Divider(height: 1, color: AppColors.lightGrey),
          ...items.map((item) => _SavedCartItemRow(item: item)),
          const Gap(AppDimensions.spaceS),
        ],
      ),
    );
  }
}

class _SavedCartItemRow extends StatelessWidget {
  final CartItemEntity item;

  const _SavedCartItemRow({required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.spaceL,
        vertical: AppDimensions.spaceS,
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppDimensions.radiusS),
            child: Image.network(
              item.imageUrl,
              width: 48,
              height: 48,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => Container(
                width: 48,
                height: 48,
                color: AppColors.lightGrey,
                child: const Icon(
                  Icons.image_not_supported_outlined,
                  color: AppColors.grey,
                  size: 18,
                ),
              ),
            ),
          ),
          const Gap(AppDimensions.spaceM),
          Expanded(
            child: Text(
              item.name,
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
                '${item.price} \$',
                style: const TextStyle(
                  color: AppColors.primaryPurple,
                  fontWeight: FontWeight.bold,
                  fontSize: AppDimensions.fontS,
                ),
              ),
              const Gap(2),
              Text(
                'الكمية: ${item.quantity}',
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
