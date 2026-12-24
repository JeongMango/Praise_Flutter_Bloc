const _weekdays = ['월', '화', '수', '목', '금', '토', '일'];

// 예) 12.14 (월)
String formatDateLabel(DateTime date) {
  final month = date.month.toString().padLeft(2, '0');
  final day = date.day.toString().padLeft(2, '0');
  return '$month.$day (${_weekdays[date.weekday - 1]})';
}
