import 'package:flutter/material.dart';

import 'status_chip.dart';

class DetailHeader extends StatelessWidget {
  final String subject;
  final bool isPast;

  const DetailHeader({super.key, required this.subject, required this.isPast});

  @override
  Widget build(BuildContext context) {
    final MaterialColor accent = isPast ? Colors.grey : Colors.indigo;

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: accent.withValues(alpha: 0.25),
                blurRadius: 20,
                spreadRadius: 4,
              ),
            ],
          ),
          child: Icon(Icons.school, size: 56, color: accent.shade700),
        ),
        const SizedBox(height: 16),
        Text(
          subject,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: accent.shade900,
          ),
        ),
        const SizedBox(height: 10),
        StatusChip(isPast: isPast),
      ],
    );
  }
}
