import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../../../features/auth/auth/data/login/models/login_local_session_model.dart';
import '../../../features/auth/auth/data/signup/models/user_profile_local_model.dart';
import '../../../features/cart/data/models/cart_item_local_model.dart';
import '../../../features/cart/data/models/saved_cart_local_model.dart';

class SharedPref {
  SharedPref._();

  static const String _cartKeyPrefix = 'cart_items';
  static const String _userProfileKey = 'user_profile';
  static const String _loginSessionKey = 'login_session';
  static const String _savedCartsKeyPrefix = 'saved_carts';

  static Future<List<SavedCartLocalModel>> getSavedCarts() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(await _savedCartsStorageKey());
    if (raw == null || raw.isEmpty) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => SavedCartLocalModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  static Future<void> _saveSavedCarts(List<SavedCartLocalModel> carts) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(carts.map((e) => e.toJson()).toList());
    await prefs.setString(await _savedCartsStorageKey(), encoded);
  }

  static Future<List<CartItemLocalModel>> getCartItems() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(await _cartStorageKey());
    if (raw == null || raw.isEmpty) return [];

    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => CartItemLocalModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  static Future<void> _saveCartItems(List<CartItemLocalModel> items) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(items.map((e) => e.toJson()).toList());
    await prefs.setString(await _cartStorageKey(), encoded);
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
    await prefs.remove(await _cartStorageKey());
  }

  static Future<int> getCartCount() async {
    final items = await getCartItems();
    return items.fold<int>(0, (sum, e) => sum + (e.quantity ?? 0));
  }

  static Future<void> moveCartToSaved() async {
    final current = await getCartItems();
    if (current.isEmpty) return;

    final saved = await getSavedCarts();
    saved.insert(
      0,
      SavedCartLocalModel(
        id: const Uuid().v4(),
        date: DateTime.now().toIso8601String(),
        items: current,
      ),
    );

    await _saveSavedCarts(saved);
    await clearCart();
  }

  static Future<void> setCartItems(List<CartItemLocalModel> items) async {
    await _saveCartItems(items);
  }

  // ── User profile (saved on signup only) ─────────────────────────────────
  static Future<void> saveUserProfile(UserProfileLocalModel profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userProfileKey, jsonEncode(profile.toJson()));
  }

  static Future<UserProfileLocalModel?> getUserProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_userProfileKey);
    if (raw == null || raw.isEmpty) return null;
    return UserProfileLocalModel.fromJson(
      jsonDecode(raw) as Map<String, dynamic>,
    );
  }

  static Future<void> clearUserProfile() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userProfileKey);
  }

  // ── Login session (saved on every successful login) ─────────────────────
  static Future<void> saveLoginSession(LoginSessionLocalModel session) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_loginSessionKey, jsonEncode(session.toJson()));
  }

  static Future<LoginSessionLocalModel?> getLoginSession() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_loginSessionKey);
    if (raw == null || raw.isEmpty) return null;
    return LoginSessionLocalModel.fromJson(
      jsonDecode(raw) as Map<String, dynamic>,
    );
  }

  static Future<void> clearLoginSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_loginSessionKey);
  }

  static Future<String> _cartStorageKey() async {
    final identity = await _currentUserIdentity();
    return '${_cartKeyPrefix}_$identity';
  }

  static Future<String> _savedCartsStorageKey() async {
    final identity = await _currentUserIdentity();
    return '${_savedCartsKeyPrefix}_$identity';
  }

  static Future<String> _currentUserIdentity() async {
    final session = await getLoginSession();
    if (session == null) return 'guest';

    if (session.isLocalAccount) {
      final profile = await getUserProfile();
      final profileId = profile?.id.trim();
      if (profileId != null && profileId.isNotEmpty) {
        return _sanitizeKey(profileId);
      }
    }

    final username = session.username.trim();
    if (username.isNotEmpty) {
      return _sanitizeKey(username);
    }

    return 'guest';
  }

  static String _sanitizeKey(String value) {
    return value.replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '_');
  }
}
