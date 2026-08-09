class AppRoutes {
  static const splash = '/splash';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String profile = '/profile';
  static const String home = '/home';
  static const String productDetails = '/product-details/:id';
  static String productDetailsPath(int id) => '/product-details/$id';
  static const String cart = '/cart';
}
