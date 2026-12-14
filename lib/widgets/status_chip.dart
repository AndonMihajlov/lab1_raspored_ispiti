import 'package:flutter/material.dart';

class StatusChip extends StatelessWidget {
  final bool isPast;

  const StatusChip({super.key, required this.isPast});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isPast ? Colors.grey.shade500 : Colors.green.shade600,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        isPast ? 'Поминат' : 'Претстои',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
