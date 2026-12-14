class Exam {
  final String subject;
  final DateTime dateTime;
  final List<String> rooms;

  Exam({
    required this.subject,
    required this.dateTime,
    required this.rooms,
  });

  // Испитот е поминат ако неговиот датум и време се пред сегашниот момент.
  bool get isPast => dateTime.isBefore(DateTime.now());
}
