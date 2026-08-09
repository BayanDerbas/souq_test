import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/config/theme/app_dimensions.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/di/injections.dart';
import '../../../../core/utils/helper/categories_helper.dart';
import '../../../../core/widgets/custom_loading.dart';
import '../widgets/custom_quantity_selector.dart';
import '../../../../core/widgets/custom_refresh_indicator.dart';
import '../cubits/product_details/product_details_cubit.dart';
import '../widgets/custom_product_image_header.dart';
import '../widgets/custom_product_info_header.dart';
import '../widgets/custom_price_row.dart';
import '../widgets/custom_product_description.dart';
import '../widgets/custom_add_to_cart_bar.dart';

class ProductDetailsPage extends StatelessWidget {
  final int productId;

  const ProductDetailsPage({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ProductDetailsCubit>()..loadProduct(productId),
      child: Builder(
        builder: (context) {
          final cubit = context.read<ProductDetailsCubit>();

          return BlocListener<ProductDetailsCubit, ProductDetailsState>(
            listenWhen: (previous, current) =>
                previous.cartEventId != current.cartEventId ||
                previous.errorMessage != current.errorMessage,
            listener: (context, state) {
              if (state.errorMessage != null &&
                  state.errorMessage!.isNotEmpty) {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: Text(
                        state.errorMessage!,
                        textDirection: TextDirection.rtl,
                      ),
                      backgroundColor: AppColors.error,
                      behavior: SnackBarBehavior.floating,
                      duration: const Duration(seconds: 2),
                    ),
                  );
                return;
              }

              if (state.cartEventId > 0) {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: const Text(
                        'تمت إضافة المنتج إلى السلة بنجاح',
                        textDirection: TextDirection.rtl,
                      ),
                      backgroundColor: AppColors.primaryPurple,
                      behavior: SnackBarBehavior.floating,
                      duration: const Duration(seconds: 2),
                    ),
                  );
              }
            },
            child: Scaffold(
              backgroundColor: AppColors.white,
              body: BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
                builder: (context, state) {
                  if (state.status == ProductDetailsStatus.loading ||
                      state.status == ProductDetailsStatus.initial) {
                    return const Center(child: CustomLoading());
                  }

                  if (state.status == ProductDetailsStatus.failure ||
                      state.product == null) {
                    return CustomRefreshIndicator(
                      onRefresh: () => cubit.loadProduct(productId),
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          return ListView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            children: [
                              SizedBox(
                                height: constraints.maxHeight,
                                child: Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(
                                      AppDimensions.spaceXL,
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(
                                          Icons.error_outline_rounded,
                                          color: AppColors.error,
                                          size: 40,
                                        ),
                                        const Gap(AppDimensions.spaceM),
                                        Text(
                                          state.errorMessage ??
                                              'تعذر تحميل بيانات المنتج',
                                          textAlign: TextAlign.center,
                                        ),
                                        const Gap(AppDimensions.spaceL),
                                        ElevatedButton(
                                          onPressed: () => context.pop(),
                                          child: const Text('رجوع'),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    );
                  }

                  final product = state.product!;
                  final horizontalPadding = AppDimensions.horizontalPadding(
                    context,
                  );
                  final maxWidth = AppDimensions.maxContentWidth(context);

                  return Column(
                    children: [
                      Expanded(
                        child: CustomRefreshIndicator(
                          onRefresh: () => cubit.loadProduct(productId),
                          child: SingleChildScrollView(
                            physics: const AlwaysScrollableScrollPhysics(),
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
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        CustomProductImageHeader(
                                          imageUrl: product.imageUrl,
                                          onBackTap: () => context.pop(),
                                        ),
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: horizontalPadding,
                                            vertical: AppDimensions.spaceL,
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              CustomProductInfoHeader(
                                                category: categoryLabel(
                                                  product.category,
                                                ),
                                                name: product.name,
                                                rating: product.rating,
                                                ratingCount:
                                                    product.ratingCount,
                                              ),
                                              const Gap(AppDimensions.spaceM),
                                              CustomPriceRow(
                                                price: product.price,
                                              ),
                                              const Gap(AppDimensions.spaceXL),
                                              CustomQuantitySelector(
                                                quantity: state.quantity,
                                                onIncrease:
                                                    cubit.increaseQuantity,
                                                onDecrease:
                                                    cubit.decreaseQuantity,
                                              ),
                                              const Gap(AppDimensions.spaceXL),
                                              CustomProductDescription(
                                                description:
                                                    product.description,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                      CustomAddToCartBar(
                        isLoading: state.isAddingToCart,
                        onAddToCart: cubit.addToCart,
                      ),
                    ],
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
