import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/category_model.dart';
import '../../../data/models/product_model.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeState.initial());

  Future<void> loadHomeData() async {
    emit(state.copyWith(status: HomeStatus.loading));
    try {
      await Future.delayed(const Duration(milliseconds: 400));

      const categories = [
        CategoryModel(id: 'all', name: 'الكل', icon: Icons.apps_rounded),
        CategoryModel(id: 'electronics', name: 'إلكترونيات', icon: Icons.devices_other_rounded),
        CategoryModel(id: 'fashion', name: 'أزياء', icon: Icons.checkroom_rounded),
        CategoryModel(id: 'home', name: 'المنزل', icon: Icons.chair_alt_rounded),
        CategoryModel(id: 'beauty', name: 'جمال', icon: Icons.spa_rounded),
      ];

      const products = [
        ProductModel(id: 'p1', name: 'سماعات لاسلكية', price: 149.0, imageUrl: '', rating: 4.5),
        ProductModel(id: 'p2', name: 'ساعة ذكية', price: 399.0, imageUrl: '', rating: 4.2),
        ProductModel(id: 'p3', name: 'حقيبة ظهر', price: 89.0, imageUrl: '', rating: 4.7),
        ProductModel(id: 'p4', name: 'كاميرا رقمية', price: 899.0, imageUrl: '', rating: 4.0),
        ProductModel(id: 'p5', name: 'عطر فاخر', price: 129.0, imageUrl: '', rating: 4.8),
        ProductModel(id: 'p6', name: 'كرسي مكتب', price: 349.0, imageUrl: '', rating: 4.3),
      ];

      emit(state.copyWith(
        status: HomeStatus.loaded,
        categories: categories,
        products: products,
      ));
    } catch (e) {
      emit(state.copyWith(status: HomeStatus.failure));
    }
  }

  void selectCategory(String categoryId) {
    emit(state.copyWith(selectedCategoryId: categoryId));
  }

  void searchChanged(String query) {
    emit(state.copyWith(searchQuery: query));
  }

  void addToCart(ProductModel product) {
    emit(state.copyWith(cartCount: state.cartCount + 1));
  }
}
