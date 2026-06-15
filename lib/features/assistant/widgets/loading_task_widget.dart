import 'package:flutter/material.dart';
import '../../assistant/widgets/assistant_orb.dart';

class LoadingTaskWidget extends StatelessWidget {
  const LoadingTaskWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const AssistantOrb(
          size: 120,
        ),

        const SizedBox(height: 32),

        const Text(
          'آماده سازی جهت شروع...',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),

        const SizedBox(height: 28),

        const SizedBox(
          width: 36,
          height: 36,
          child: CircularProgressIndicator(
            strokeWidth: 3,
          ),
        ),

        const SizedBox(height: 32),

        OutlinedButton.icon(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.pause),
          label: const Text('توقف'),
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 12,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
      ],
    );
  }
}