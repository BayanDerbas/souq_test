import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/config/theme/app_dimensions.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/di/injections.dart';
import '../../../../core/widgets/custom_loading.dart';
import '../../../../core/widgets/custom_refresh_indicator.dart';
import '../cubits/cart_cubit.dart';
import '../widgets/custom_cart_item_tile.dart';
import '../widgets/custom_cart_summary_bar.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<CartCubit>()..loadCart(),
      child: Builder(
        builder: (context) {
          final cubit = context.read<CartCubit>();

          return Scaffold(
            backgroundColor: AppColors.white,
            appBar: AppBar(
              title: const Text('سلة المشتريات'),
              leading: IconButton(
                icon: const Icon(Icons.chevron_right_rounded),
                onPressed: () => context.pop(),
              ),
            ),
            body: BlocBuilder<CartCubit, CartState>(
              builder: (context, state) {
                if (state.status == CartStatus.loading ||
                    state.status == CartStatus.initial) {
                  return const Center(child: CustomLoading());
                }

                final horizontalPadding =
                    AppDimensions.horizontalPadding(context);
                final maxWidth = AppDimensions.maxContentWidth(context);

                if (state.items.isEmpty) {
                  return CustomRefreshIndicator(
                    onRefresh: cubit.loadCart,
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return ListView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          children: [
                            SizedBox(
                              height: constraints.maxHeight,
                              child: Center(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.shopping_cart_outlined,
                                      color: AppColors.textMuted,
                                      size: 56,
                                    ),
                                    const Gap(AppDimensions.spaceM),
                                    Text(
                                      state.errorMessage ??
                                          'السلة فارغة حالياً',
                                      style: const TextStyle(
                                          color: AppColors.textMuted),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  );
                }

                return Column(
                  children: [
                    Expanded(
                      child: CustomRefreshIndicator(
                        onRefresh: cubit.loadCart,
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final contentWidth = maxWidth == double.infinity
                                ? constraints.maxWidth
                                : maxWidth
                                    .clamp(0, constraints.maxWidth)
                                    .toDouble();

                            return Center(
                              child: SizedBox(
                                width: contentWidth,
                                child: ListView.separated(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: horizontalPadding,
                                    vertical: AppDimensions.spaceL,
                                  ),
                                  physics:
                                      const AlwaysScrollableScrollPhysics(),
                                  itemCount: state.items.length,
                                  separatorBuilder: (_, __) =>
                                      const Gap(AppDimensions.spaceM),
                                  itemBuilder: (context, index) {
                                    final item = state.items[index];
                                    return CustomCartItemTile(
                                      name: item.name,
                                      imageUrl: item.imageUrl,
                                      price: item.price,
                                      quantity: item.quantity,
                                      onRemove: () =>
                                          cubit.removeItem(item.productId),
                                    );
                                  },
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    CustomCartSummaryBar(totalPrice: state.totalPrice),
                  ],
                );
              },
            ),
          );
        },
      ),
    );
  }
}