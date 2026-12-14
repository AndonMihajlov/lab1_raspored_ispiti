import '../models/exam.dart';

// Статички (hardcoded) податоци. Намерно не се подредени:
// подредувањето по датум се прави на почетниот екран.
final List<Exam> exams = [
  Exam(
    subject: 'Мобилни информациски системи',
    dateTime: DateTime(2027, 1, 18, 9, 0),
    rooms: ['Лаб 138', 'Лаб 200аб'],
  ),
  Exam(
    subject: 'Веб програмирање',
    dateTime: DateTime(2027, 1, 13, 12, 30),
    rooms: ['Лаб 215', 'Лаб 117'],
  ),
  Exam(
    subject: 'Бази на податоци',
    dateTime: DateTime(2026, 11, 20, 10, 0),
    rooms: ['Амфитеатар 1'],
  ),
  Exam(
    subject: 'Оперативни системи',
    dateTime: DateTime(2027, 1, 22, 14, 0),
    rooms: ['Лаб 2', 'Лаб 3'],
  ),
  Exam(
    subject: 'Компјутерски мрежи',
    dateTime: DateTime(2026, 12, 4, 8, 30),
    rooms: ['Барака 3.1', 'Барака 3.2'],
  ),
  Exam(
    subject: 'Софтверско инженерство',
    dateTime: DateTime(2027, 1, 27, 10, 0),
    rooms: ['Амфитеатар 2'],
  ),
  Exam(
    subject: 'Алгоритми и податочни структури',
    dateTime: DateTime(2027, 1, 9, 9, 0),
    rooms: ['Лаб 138', 'Лаб 215', 'Лаб 117'],
  ),
  Exam(
    subject: 'Вештачка интелигенција',
    dateTime: DateTime(2027, 2, 2, 11, 0),
    rooms: ['Лаб 200в'],
  ),
  Exam(
    subject: 'Дизајн на интеракција човек-компјутер',
    dateTime: DateTime(2026, 12, 10, 13, 0),
    rooms: ['Лаб 12'],
  ),
  Exam(
    subject: 'Електронска и мобилна трговија',
    dateTime: DateTime(2027, 1, 30, 15, 30),
    rooms: ['Барака 2.2'],
  ),
  Exam(
    subject: 'Објектно ориентирано програмирање',
    dateTime: DateTime(2027, 2, 5, 8, 0),
    rooms: ['Лаб 2', 'Лаб 12', 'Лаб 13'],
  ),
  Exam(
    subject: 'Дискретна математика',
    dateTime: DateTime(2027, 1, 15, 10, 30),
    rooms: ['Амфитеатар 1', 'Амфитеатар 2'],
  ),
];
