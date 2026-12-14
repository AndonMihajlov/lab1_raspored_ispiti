import 'package:flutter/material.dart';

import '../models/exam.dart';
import '../utils/formatters.dart';
import 'status_chip.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;

  const ExamCard({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final bool isPast = exam.isPast;
    // Сиво за поминати испити, индиго за идни.
    final MaterialColor accent = isPast ? Colors.grey : Colors.indigo;

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/details', arguments: exam);
      },
      child: Card(
        color: isPast ? Colors.grey.shade200 : Colors.indigo.shade50,
        elevation: isPast ? 0 : 3,
        margin: const EdgeInsets.symmetric(vertical: 6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: accent.shade200),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.school, color: accent.shade700),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      exam.subject,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: accent.shade900,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  StatusChip(isPast: isPast),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _iconText(Icons.calendar_today, formatDate(exam.dateTime),
                      accent),
                  const SizedBox(width: 20),
                  _iconText(Icons.access_time, formatTime(exam.dateTime),
                      accent),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.meeting_room, size: 18, color: accent.shade600),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      exam.rooms.join(', '),
                      style: TextStyle(fontSize: 15, color: accent.shade800),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _iconText(IconData icon, String text, MaterialColor accent) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: accent.shade600),
        const SizedBox(width: 6),
        Text(text, style: TextStyle(fontSize: 15, color: accent.shade800)),
      ],
    );
  }
}
