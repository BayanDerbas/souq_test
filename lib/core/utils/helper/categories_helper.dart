import 'package:flutter/material.dart';

const String kAllCategoryId = 'all';

String categoryLabel(String categoryId) {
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
      return categoryId.isEmpty
          ? categoryId
          : categoryId[0].toUpperCase() + categoryId.substring(1);
  }
}

IconData categoryIcon(String categoryId) {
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