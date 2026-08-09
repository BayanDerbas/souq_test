String arabicMemberSince(String isoDate) {
  const months = [
    'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
    'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر',
  ];
  final date = DateTime.tryParse(isoDate) ?? DateTime.now();
  return 'عضو منذ ${months[date.month - 1]} ${date.year}';
}

String arabicCartDateLabel(String? isoDate, int itemCount) {
  const months = [
    'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
    'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر',
  ];
  final date = isoDate != null ? DateTime.tryParse(isoDate) : null;
  final label = date == null
      ? '$itemCount منتج'
      : '${date.day} ${months[date.month - 1]} ${date.year} - $itemCount منتج';
  return _toArabicDigits(label);
}

String _toArabicDigits(String input) {
  const western = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
  const arabic = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
  var result = input;
  for (var i = 0; i < western.length; i++) {
    result = result.replaceAll(western[i], arabic[i]);
  }
  return result;
}