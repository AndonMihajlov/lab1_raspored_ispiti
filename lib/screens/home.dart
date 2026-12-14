import 'package:flutter/material.dart';

import '../data/exam_data.dart';
import '../models/exam.dart';
import '../widgets/exam_count_badge.dart';
import '../widgets/exam_list.dart';

class MyHomePage extends StatelessWidget {
  final String title;

  const MyHomePage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    // Копија од листата, подредена хронолошки по датум и време.
    final List<Exam> sortedExams = [...exams]
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        title: Text(title, style: const TextStyle(fontSize: 19)),
      ),
      body: ExamList(exams: sortedExams),
      bottomNavigationBar: ExamCountBadge(count: sortedExams.length),
    );
  }
}
