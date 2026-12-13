class DateFormatter {
  static const List<String> _weekdays = [
    'Понеделник',
    'Вторник',
    'Среда',
    'Четврток',
    'Петок',
    'Сабота',
    'Недела',
  ];

  static String _twoDigits(int n) => n.toString().padLeft(2, '0');

  static String formatDate(DateTime date) =>
      '${_twoDigits(date.day)}.${_twoDigits(date.month)}.${date.year}';

  static String formatTime(DateTime date) =>
      '${_twoDigits(date.hour)}:${_twoDigits(date.minute)}';

  static String weekday(DateTime date) => _weekdays[date.weekday - 1];

  static String formatRemaining(Duration duration) {
    final days = duration.inDays;
    final hours = duration.inHours % 24;
    return '$days дена, $hours часа';
  }
}
