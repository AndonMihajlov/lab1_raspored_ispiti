import 'package:flutter/material.dart';

import '../models/exam.dart';
import '../utils/formatters.dart';

class DetailData extends StatelessWidget {
  final Exam exam;
  final bool isPast;

  const DetailData({super.key, required this.exam, required this.isPast});

  @override
  Widget build(BuildContext context) {
    final MaterialColor accent = isPast ? Colors.grey : Colors.indigo;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Информации',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _infoRow(Icons.school, 'Предмет', exam.subject, accent),
          _infoRow(Icons.calendar_today, 'Датум',
              formatDate(exam.dateTime), accent),
          _infoRow(Icons.today, 'Ден', weekdayName(exam.dateTime), accent),
          _infoRow(Icons.access_time, 'Време',
              formatTime(exam.dateTime), accent),
          _infoRow(Icons.info_outline, 'Статус',
              isPast ? 'Поминат' : 'Претстои', accent),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.meeting_room, color: accent.shade600),
              const SizedBox(width: 10),
              Text(
                'Простории (${exam.rooms.length})',
                style: const TextStyle(color: Colors.grey, fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: exam.rooms
                .map(
                  (room) => Chip(
                    avatar: Icon(Icons.room, size: 18, color: accent.shade700),
                    label: Text(room),
                    backgroundColor: accent.shade50,
                    side: BorderSide(color: accent.shade200),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(
      IconData icon, String label, String value, MaterialColor accent) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: accent.shade600),
          const SizedBox(width: 10),
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 16)),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
