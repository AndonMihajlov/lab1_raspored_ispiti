String _twoDigits(int n) => n.toString().padLeft(2, '0');

// 07.01.2027
String formatDate(DateTime d) =>
    '${_twoDigits(d.day)}.${_twoDigits(d.month)}.${d.year}';

// 09:00
String formatTime(DateTime d) => '${_twoDigits(d.hour)}:${_twoDigits(d.minute)}';

const List<String> _weekdays = [
  'понеделник',
  'вторник',
  'среда',
  'четврток',
  'петок',
  'сабота',
  'недела',
];

// DateTime.weekday е 1 за понеделник ... 7 за недела.
String weekdayName(DateTime d) => _weekdays[d.weekday - 1];

// Разликата во формат "X дена, Y часа".
String formatDaysHours(Duration difference) {
  final diff = difference.abs();
  final days = diff.inDays;
  final hours = diff.inHours % 24;
  return '$days дена, $hours часа';
}
