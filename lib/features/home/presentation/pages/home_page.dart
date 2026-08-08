import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import '../../../../core/constants/app_colors.dart';
import '../cubits/home/home_cubit.dart';
import '../widgets/custom_category_chip.dart';
import '../widgets/custom_home_app_bar.dart';
import '../widgets/custom_product_card.dart';
import '../widgets/custom_search_bar.dart';
import '../widgets/custom_section_title.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit()..loadHomeData(),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HomeCubit>();

    return Scaffold(
      backgroundColor: const Color(0xFFF3F0FA),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state.status == HomeStatus.loading || state.status == HomeStatus.initial) {
            return const Center(child: CircularProgressIndicator(color: AppColors.primaryPurple));
          }

          return SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                // Adaptive: 2 columns on phones, more columns on wider
                // screens (tablet/web/desktop), with responsive gaps.
                final crossAxisCount = constraints.maxWidth >= 1000
                    ? 5
                    : constraints.maxWidth >= 700
                        ? 4
                        : 2;
                final horizontalPadding = constraints.maxWidth > 900 ? 40.0 : 20.0;

                return CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Container(
                        padding: EdgeInsets.fromLTRB(horizontalPadding, 16, horizontalPadding, 28),
                        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
                        child: Column(
                          children: [
                            CustomHomeAppBar(
                              greeting: 'أهلاً بك 👋',
                              userName: 'زائر',
                              cartCount: state.cartCount,
                              onCartTap: () {},
                            ),
                            const Gap(20),
                            CustomSearchBar(onChanged: cubit.searchChanged),
                          ],
                        ),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 16, horizontal: horizontalPadding),
                        child: SizedBox(
                          height: 40,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            reverse: true,
                            itemCount: state.categories.length,
                            separatorBuilder: (_, __) => const Gap(10),
                            itemBuilder: (context, index) {
                              final category = state.categories[index];
                              return CustomCategoryChip(
                                label: category.name,
                                icon: category.icon,
                                isSelected: state.selectedCategoryId == category.id,
                                onTap: () => cubit.selectCategory(category.id),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                      sliver: SliverToBoxAdapter(
                        child: CustomSectionTitle(title: 'الأكثر مبيعاً'),
                      ),
                    ),
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(horizontalPadding, 12, horizontalPadding, 24),
                      sliver: SliverGrid(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16,
                          childAspectRatio: 0.68,
                        ),
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            final product = state.filteredProducts[index];
                            return CustomProductCard(
                              name: product.name,
                              price: product.price,
                              imageUrl: product.imageUrl,
                              rating: product.rating,
                              onTap: () {},
                              onAddToCart: () => cubit.addToCart(product),
                            );
                          },
                          childCount: state.filteredProducts.length,
                        ),
                      ),
                    ),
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
