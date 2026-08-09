import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import '../../../../core/config/theme/app_dimensions.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/di/injections.dart';
import '../../../../core/widgets/custom_loading.dart';
import '../../../../core/widgets/custom_refresh_indicator.dart';
import '../cubits/cart_cubit.dart';
import '../widgets/custom_cart_appbar.dart';
import '../widgets/custom_cart_item_tile.dart';
import '../widgets/custom_cart_summary_bar.dart';
import '../widgets/custom_cart_tab_switcher.dart';
import '../widgets/custom_save_cart_button.dart';
import '../widgets/custom_saved_cart_card.dart';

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
            backgroundColor: const Color(0xFFF3F0FA),
            body: BlocBuilder<CartCubit, CartState>(
              builder: (context, state) {
                if (state.status == CartStatus.loading ||
                    state.status == CartStatus.initial) {
                  return const Center(child: CustomLoading());
                }

                final horizontalPadding =
                    AppDimensions.horizontalPadding(context);
                final isCurrentTab = state.selectedTab == CartTab.current;

                return CustomRefreshIndicator(
                  onRefresh: cubit.loadCart,
                  child: CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      SliverToBoxAdapter(
                        child: Container(
                          padding: EdgeInsets.fromLTRB(
                            horizontalPadding,
                            16,
                            horizontalPadding,
                            24,
                          ),
                          decoration: const BoxDecoration(
                            gradient: AppColors.backgroundGradient,
                          ),
                          child: Column(
                            children: [
                              const CustomCartAppBar(),
                              const Gap(AppDimensions.spaceL),
                              CustomCartTabSwitcher(
                                selectedTab: state.selectedTab,
                                savedCount: state.savedGroups.length,
                                currentCount: state.items.length,
                                onChanged: cubit.switchTab,
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (isCurrentTab && state.items.isNotEmpty)
                        SliverToBoxAdapter(
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: horizontalPadding,
                              ),
                              child: CustomSaveCartButton(
                                onTap: cubit.moveCurrentCartToSaved,
                              ),
                            ),
                          ),
                        ),
                      if (isCurrentTab)
                        if (state.items.isEmpty)
                          SliverFillRemaining(
                            hasScrollBody: false,
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.all(
                                    AppDimensions.spaceXL),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.shopping_cart_outlined,
                                        color: AppColors.textMuted, size: 56),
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
                          )
                        else
                          SliverPadding(
                            padding: EdgeInsets.symmetric(
                              horizontal: horizontalPadding,
                              vertical: AppDimensions.spaceL,
                            ),
                            sliver: SliverList.separated(
                              itemCount: state.items.length,
                              separatorBuilder: (_, __) =>
                                  const Gap(AppDimensions.spaceM),
                              itemBuilder: (context, index) {
                                final item = state.items[index];
                                return CustomCartItemTile(
                                  name: item.name,
                                  category: "منتج",
                                  imageUrl: item.imageUrl,
                                  price: item.price,
                                  quantity: item.quantity,
                                  onRemove: () =>
                                      cubit.removeItem(item.productId),
                                  onIncrement: () =>
                                      cubit.incrementQuantity(item.productId),
                                  onDecrement: () =>
                                      cubit.decrementQuantity(item.productId),
                                );
                              },
                            ),
                          )
                      else if (state.savedGroups.isEmpty)
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: Center(
                            child: Padding(
                              padding:
                                  const EdgeInsets.all(AppDimensions.spaceXL),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.bookmark_border_rounded,
                                      color: AppColors.textMuted, size: 56),
                                  const Gap(AppDimensions.spaceM),
                                  Text(
                                    state.errorMessage ??
                                        'لا توجد عناصر محفوظة',
                                    style: const TextStyle(
                                        color: AppColors.textMuted),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )
                      else
                        SliverPadding(
                          padding: EdgeInsets.symmetric(
                            horizontal: horizontalPadding,
                            vertical: AppDimensions.spaceL,
                          ),
                          sliver: SliverList.separated(
                            itemCount: state.savedGroups.length,
                            separatorBuilder: (_, __) =>
                                const Gap(AppDimensions.spaceM),
                            itemBuilder: (context, index) {
                              final group = state.savedGroups[index];
                              return CustomSavedCartCard(
                                ownerLabel: group.ownerLabel,
                                date: group.date,
                                totalPrice: group.totalPrice,
                                items: group.items,
                              );
                            },
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
            bottomNavigationBar: BlocBuilder<CartCubit, CartState>(
              builder: (context, state) {
                if (state.selectedTab != CartTab.current ||
                    state.items.isEmpty) {
                  return const SizedBox.shrink();
                }
                return CustomCartSummaryBar(totalPrice: state.totalPrice);
              },
            ),
          );
        },
      ),
    );
  }
}