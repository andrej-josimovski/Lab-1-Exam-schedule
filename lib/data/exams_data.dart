import '../models/exam.dart';

/// Статички (hardcoded) податоци за испитите.
/// Намерно не се подредени – подредувањето се прави во почетниот екран.
final List<Exam> examsData = [
  Exam(
    subjectName: 'Мобилни информациски системи',
    dateTime: DateTime(2027, 1, 20, 9, 0),
    rooms: ['Лаб 200в', 'Лаб 215'],
  ),
  Exam(
    subjectName: 'Веб програмирање',
    dateTime: DateTime(2027, 1, 15, 12, 30),
    rooms: ['Лаб 138', 'Лаб 2'],
  ),
  Exam(
    subjectName: 'Бази на податоци',
    dateTime: DateTime(2026, 11, 28, 10, 0),
    rooms: ['Амф. Барака'],
  ),
  Exam(
    subjectName: 'Оперативни системи',
    dateTime: DateTime(2027, 1, 24, 8, 0),
    rooms: ['Лаб 117', 'Лаб 3'],
  ),
  Exam(
    subjectName: 'Алгоритми и податочни структури',
    dateTime: DateTime(2026, 12, 5, 14, 0),
    rooms: ['Амф. МФ', 'Лаб 12'],
  ),
  Exam(
    subjectName: 'Компјутерски мрежи',
    dateTime: DateTime(2027, 1, 28, 11, 0),
    rooms: ['Лаб 200аб'],
  ),
  Exam(
    subjectName: 'Вештачка интелигенција',
    dateTime: DateTime(2026, 12, 18, 9, 30),
    rooms: ['Лаб 215', 'Лаб 200в'],
  ),
  Exam(
    subjectName: 'Дискретна математика',
    dateTime: DateTime(2026, 11, 20, 13, 0),
    rooms: ['Амф. Барака', 'Амф. МФ'],
  ),
  Exam(
    subjectName: 'Софтверско инженерство',
    dateTime: DateTime(2027, 2, 2, 10, 0),
    rooms: ['Лаб 138'],
  ),
  Exam(
    subjectName: 'Интернет технологии',
    dateTime: DateTime(2026, 12, 22, 15, 0),
    rooms: ['Лаб 2', 'Лаб 3'],
  ),
  Exam(
    subjectName: 'Објектно ориентирано програмирање',
    dateTime: DateTime(2027, 1, 10, 8, 30),
    rooms: ['Лаб 12', 'Лаб 117'],
  ),
  Exam(
    subjectName: 'Веројатност и статистика',
    dateTime: DateTime(2026, 12, 10, 12, 0),
    rooms: ['Амф. МФ'],
  ),
];
