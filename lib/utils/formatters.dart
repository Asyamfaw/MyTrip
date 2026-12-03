/// Formatting helpers for Indonesian currency and dates.
String formatRupiah(int amount) {
  final str = amount.abs().toString();
  final buffer = StringBuffer();
  for (var i = 0; i < str.length; i++) {
    final reverseIndex = str.length - i;
    buffer.write(str[i]);
    if (reverseIndex > 1 && reverseIndex % 3 == 1) {
      buffer.write('.');
    }
  }
  return amount < 0 ? '-Rp $buffer' : 'Rp $buffer';
}

const List<String> _shortMonthsId = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'Mei',
  'Jun',
  'Jul',
  'Agu',
  'Sep',
  'Okt',
  'Nov',
  'Des',
];

String formatShortDate(DateTime date) {
  final monthName = _shortMonthsId[date.month - 1];
  return '${date.day} $monthName ${date.year}';
}
