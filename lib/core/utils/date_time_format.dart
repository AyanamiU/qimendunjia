String formatDateTime(DateTime value) {
  String twoDigits(int number) => number.toString().padLeft(2, '0');

  return '${value.year}年${twoDigits(value.month)}月${twoDigits(value.day)}日 '
      '${twoDigits(value.hour)}:${twoDigits(value.minute)}';
}

DateTime parseDateTimeOrNow(String value) {
  return DateTime.tryParse(value) ?? DateTime.now();
}
