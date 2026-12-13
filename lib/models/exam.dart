class Exam {
  final String subjectName;
  final DateTime dateTime;
  final List<String> rooms;

  const Exam({
    required this.subjectName,
    required this.dateTime,
    required this.rooms,
  });

  /// Дали испитот е веќе поминат во однос на моменталното време.
  bool get isPast => dateTime.isBefore(DateTime.now());

  /// Преостанато време до испитот (негативно ако е поминат).
  Duration get timeRemaining => dateTime.difference(DateTime.now());
}
