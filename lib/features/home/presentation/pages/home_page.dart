import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import '../../../../core/config/theme/app_dimensions.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/di/injections.dart';
import '../../../../core/widgets/custom_refresh_indicator.dart';
import '../../domain/usecases/get_cateogries_usecase.dart';
import '../../domain/usecases/get_product_usecase.dart';
import '../cubits/home/home_cubit.dart';
import '../widgets/custom_category_chip.dart';
import '../widgets/custom_home_app_bar.dart';
import '../widgets/custom_product_card.dart';
import '../widgets/custom_search_bar.dart';
import '../widgets/custom_section_title.dart';

String _categoryLabel(String categoryId) {
  switch (categoryId) {
    case kAllCategoryId:
      return 'الكل';
    case 'electronics':
      return 'إلكترونيات';
    case 'jewelery':
      return 'مجوهرات';
    case "men's clothing":
      return 'ملابس رجالية';
    case "women's clothing":
      return 'ملابس نسائية';
    default:
      return categoryId[0].toUpperCase() + categoryId.substring(1);
  }
}

IconData _categoryIcon(String categoryId) {
  switch (categoryId) {
    case kAllCategoryId:
      return Icons.apps_rounded;
    case 'electronics':
      return Icons.devices_other_rounded;
    case 'jewelery':
      return Icons.diamond_outlined;
    case "men's clothing":
      return Icons.checkroom_rounded;
    case "women's clothing":
      return Icons.checkroom_rounded;
    default:
      return Icons.category_rounded;
  }
}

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
      )..loadHomeData(),
      child: Builder(
        builder: (context) {
          final cubit = context.read<HomeCubit>();

          return Scaffold(
            backgroundColor: const Color(0xFFF3F0FA),
            body: BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                if (state.status == HomeStatus.loading ||
                    state.status == HomeStatus.initial) {
                  return const Center(
                    child: CircularProgressIndicator(
                        color: AppColors.primaryPurple),
                  );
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
                                      const Icon(Icons.error_outline_rounded,
                                          color: AppColors.error, size: 40),
                                      const Gap(12),
                                      Text(
                                        state.errorMessage ??
                                            'حدث خطأ أثناء تحميل البيانات',
                                        textDirection: TextDirection.rtl,
                                        textAlign: TextAlign.center,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium,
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
                                padding: EdgeInsets.fromLTRB(horizontalPadding,
                                    16, horizontalPadding, 28),
                                decoration: const BoxDecoration(
                                    gradient: AppColors.backgroundGradient),
                                child: Column(
                                  children: [
                                    CustomHomeAppBar(
                                      greeting: 'أهلاً بك 👋',
                                      cartCount: state.cartCount,
                                      onCartTap: () {},
                                    ),
                                    const Gap(20),
                                    CustomSearchBar(
                                        onChanged: cubit.searchChanged),
                                  ],
                                ),
                              ),
                            ),
                            SliverToBoxAdapter(
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: 16,
                                    horizontal: horizontalPadding),
                                child: SizedBox(
                                  height: 40,
                                  child: ListView.separated(
                                    scrollDirection: Axis.horizontal,
                                    reverse: true,
                                    itemCount: state.categories.length,
                                    separatorBuilder: (_, __) => const Gap(10),
                                    itemBuilder: (context, index) {
                                      final categoryId =
                                          state.categories[index];
                                      return CustomCategoryChip(
                                        label: _categoryLabel(categoryId),
                                        icon: _categoryIcon(categoryId),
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
                              padding: EdgeInsets.symmetric(
                                  horizontal: horizontalPadding),
                              sliver: SliverToBoxAdapter(
                                child:
                                    CustomSectionTitle(title: 'الأكثر مبيعاً'),
                              ),
                            ),
                            SliverPadding(
                              padding: EdgeInsets.fromLTRB(horizontalPadding,
                                  12, horizontalPadding, 24),
                              sliver: SliverGrid(
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: crossAxisCount,
                                  mainAxisSpacing: 16,
                                  crossAxisSpacing: 16,
                                  childAspectRatio: 0.68,
                                ),
                                delegate: SliverChildBuilderDelegate(
                                  (context, index) {
                                    final product =
                                        state.filteredProducts[index];
                                    return _AnimatedProductCard(
                                      index: index,
                                      child: CustomProductCard(
                                        name: product.name,
                                        price: product.price,
                                        imageUrl: product.imageUrl,
                                        rating: product.rating,
                                        onTap: () {},
                                        onAddToCart: () =>
                                            cubit.addToCart(product),
                                      ),
                                    );
                                  },
                                  childCount: state.filteredProducts.length,
                                ),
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
          );
        },
      ),
    );
  }
}