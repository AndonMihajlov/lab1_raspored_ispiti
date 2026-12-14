import 'package:flutter/material.dart';

import '../utils/formatters.dart';

class CountdownBox extends StatelessWidget {
  final DateTime examDate;
  final DateTime now;

  const CountdownBox({super.key, required this.examDate, required this.now});

  @override
  Widget build(BuildContext context) {
    final Duration difference = examDate.difference(now);
    final bool isPast = difference.isNegative;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isPast ? Colors.grey.shade500 : Colors.orange.shade600,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: (isPast ? Colors.grey : Colors.orange)
                .withValues(alpha: 0.3),
            blurRadius: 12,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(
            isPast ? Icons.history : Icons.hourglass_bottom,
            color: Colors.white,
            size: 36,
          ),
          const SizedBox(height: 8),
          Text(
            isPast ? 'Испитот се одржа пред' : 'Преостанува до испитот',
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
          const SizedBox(height: 6),
          Text(
            formatDaysHours(difference),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
