import 'dart:async';

import 'package:flutter/material.dart';

import '../models/exam.dart';
import '../widgets/countdown_box.dart';
import '../widgets/detail_data.dart';
import '../widgets/detail_header.dart';

class DetailsPage extends StatefulWidget {
  const DetailsPage({super.key});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  DateTime _now = DateTime.now();
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Преостанатото време се освежува секоја минута.
    _timer = Timer.periodic(const Duration(minutes: 1), (_) {
      setState(() {
        _now = DateTime.now();
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final exam = ModalRoute.of(context)!.settings.arguments as Exam;
    final bool isPast = exam.dateTime.isBefore(_now);

    return Scaffold(
      backgroundColor: isPast ? Colors.grey.shade100 : Colors.indigo.shade50,
      appBar: AppBar(
        title: const Text('Детали за испит'),
        backgroundColor: isPast ? Colors.grey.shade600 : Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            DetailHeader(subject: exam.subject, isPast: isPast),
            const SizedBox(height: 24),
            CountdownBox(examDate: exam.dateTime, now: _now),
            const SizedBox(height: 24),
            DetailData(exam: exam, isPast: isPast),
          ],
        ),
      ),
    );
  }
}
