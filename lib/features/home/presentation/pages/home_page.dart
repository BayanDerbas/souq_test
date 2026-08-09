import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/config/theme/app_dimensions.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/di/injections.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/utils/helper/categories_helper.dart';
import '../../../../core/widgets/custom_loading.dart';
import '../../../../core/widgets/custom_refresh_indicator.dart';
import '../../../cart/domain/usecases/add_to_cart/add_to_cart_usecase.dart';
import '../../domain/usecases/get_cateogries_usecase.dart';
import '../../domain/usecases/get_product_usecase.dart';
import '../cubits/home/home_cubit.dart';
import '../widgets/custom_category_chip.dart';
import '../widgets/custom_home_app_bar.dart';
import '../widgets/custom_product_card.dart';
import '../widgets/custom_search_bar.dart';

class _AnimatedProductCard extends StatefulWidget {
  final int index;
  final Widget child;

  const _AnimatedProductCard({required this.index, required this.child});

  @override
  State<_AnimatedProductCard> createState() => _AnimatedProductCardState();
}

class _AnimatedProductCardState extends State<_AnimatedProductCard> {
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    final delay = Duration(milliseconds: 45 * (widget.index % 10));
    Future.delayed(delay, () {
      if (mounted) setState(() => _visible = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: _visible ? 1 : 0,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOut,
      child: AnimatedSlide(
        offset: _visible ? Offset.zero : const Offset(0, 0.08),
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit(
        getIt<GetProductsUseCase>(),
        getIt<GetCategoriesUseCase>(),
        getIt<AddToCartUseCase>(),
      )..loadHomeData(),
      child: Builder(
        builder: (context) {
          final cubit = context.read<HomeCubit>();

          return BlocListener<HomeCubit, HomeState>(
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
              backgroundColor: const Color(0xFFF3F0FA),
              body: BlocBuilder<HomeCubit, HomeState>(
                builder: (context, state) {
                  if (state.status == HomeStatus.loading ||
                      state.status == HomeStatus.initial) {
                    return const Center(child: CustomLoading());
                  }
                  if (state.status == HomeStatus.failure) {
                    return CustomRefreshIndicator(
                      onRefresh: cubit.loadHomeData,
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          return ListView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            children: [
                              SizedBox(
                                height: constraints.maxHeight,
                                child: Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(24),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(
                                          Icons.error_outline_rounded,
                                          color: AppColors.error,
                                          size: 40,
                                        ),
                                        const Gap(12),
                                        Text(
                                          state.errorMessage ??
                                              'حدث خطأ أثناء تحميل البيانات',
                                          textDirection: TextDirection.rtl,
                                          textAlign: TextAlign.center,
                                          style: Theme.of(
                                            context,
                                          ).textTheme.bodyMedium,
                                        ),
                                        const Gap(16),
                                        ElevatedButton(
                                          onPressed: cubit.loadHomeData,
                                          child: const Text('إعادة المحاولة'),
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

                  return SafeArea(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final crossAxisCount =
                            AppDimensions.productCardGridCount(context);
                        final horizontalPadding =
                            AppDimensions.horizontalPadding(context);

                        return CustomRefreshIndicator(
                          onRefresh: cubit.loadHomeData,
                          child: CustomScrollView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            slivers: [
                              SliverToBoxAdapter(
                                child: Container(
                                  padding: EdgeInsets.fromLTRB(
                                    horizontalPadding,
                                    16,
                                    horizontalPadding,
                                    28,
                                  ),
                                  decoration: const BoxDecoration(
                                    gradient: AppColors.backgroundGradient,
                                    borderRadius: BorderRadius.only(
                                      bottomLeft: Radius.circular(24),
                                      bottomRight: Radius.circular(24),
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      CustomHomeAppBar(
                                        greeting: 'مرحباً بك',
                                        onCartTap: () =>
                                            context.push(AppRoutes.cart),
                                        onProfileTap: () =>
                                            context.push(AppRoutes.profile),
                                      ),
                                      const Gap(20),
                                      CustomSearchBar(
                                        onChanged: cubit.searchChanged,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SliverToBoxAdapter(
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 16,
                                    horizontal: horizontalPadding,
                                  ),
                                  child: SizedBox(
                                    height: 40,
                                    child: ListView.separated(
                                      scrollDirection: Axis.horizontal,
                                      reverse: true,
                                      itemCount: state.categories.length,
                                      separatorBuilder: (_, __) =>
                                          const Gap(10),
                                      itemBuilder: (context, index) {
                                        final categoryId =
                                            state.categories[index];
                                        return CustomCategoryChip(
                                          label: categoryLabel(categoryId),
                                          icon: categoryIcon(categoryId),
                                          isSelected:
                                              state.selectedCategoryId ==
                                              categoryId,
                                          onTap: () =>
                                              cubit.selectCategory(categoryId),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              ),
                              SliverPadding(
                                padding: EdgeInsets.fromLTRB(
                                  horizontalPadding,
                                  12,
                                  horizontalPadding,
                                  24,
                                ),
                                sliver: SliverGrid(
                                  gridDelegate:
                                      SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: crossAxisCount,
                                        mainAxisSpacing: 16,
                                        crossAxisSpacing: 16,
                                        childAspectRatio: 0.68,
                                      ),
                                  delegate: SliverChildBuilderDelegate((
                                    context,
                                    index,
                                  ) {
                                    final product =
                                        state.filteredProducts[index];
                                    return _AnimatedProductCard(
                                      index: index,
                                      child: CustomProductCard(
                                        name: product.name,
                                        price: product.price,
                                        imageUrl: product.imageUrl,
                                        rating: product.rating,
                                        onTap: () => context.push(
                                          AppRoutes.productDetailsPath(
                                            product.id!,
                                          ),
                                        ),
                                        onAddToCart: () =>
                                            cubit.addToCart(product),
                                      ),
                                    );
                                  }, childCount: state.filteredProducts.length),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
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
