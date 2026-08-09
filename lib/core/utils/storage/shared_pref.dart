import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../features/cart/data/models/cart_item_local_model.dart';

class SharedPref {
  SharedPref._();

  static const String _cartKey = 'cart_items';

  static Future<List<CartItemLocalModel>> getCartItems() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_cartKey);
    if (raw == null || raw.isEmpty) return [];

    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => CartItemLocalModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  static Future<void> _saveCartItems(List<CartItemLocalModel> items) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(items.map((e) => e.toJson()).toList());
    await prefs.setString(_cartKey, encoded);
  }

  static Future<List<CartItemLocalModel>> addOrIncrementItem(
    CartItemLocalModel item,
  ) async {
    final items = await getCartItems();
    final index = items.indexWhere((e) => e.productId == item.productId);

    if (index != -1) {
      final existing = items[index];
      items[index] = existing.copyWith(
        quantity: (existing.quantity ?? 0) + (item.quantity ?? 1),
      );
    } else {
      items.add(item);
    }

    await _saveCartItems(items);
    return items;
  }

  static Future<List<CartItemLocalModel>> removeItem(int productId) async {
    final items = await getCartItems();
    items.removeWhere((e) => e.productId == productId);
    await _saveCartItems(items);
    return items;
  }

  static Future<void> clearCart() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_cartKey);
  }

  static Future<int> getCartCount() async {
    final items = await getCartItems();
    return items.fold<int>(0, (sum, e) => sum + (e.quantity ?? 0));
  }
}