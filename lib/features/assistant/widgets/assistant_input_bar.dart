import 'package:flutter/material.dart';
import 'package:flutter_exam/core/theme/app_colors.dart';

class AssistantInputBar extends StatelessWidget {
  const AssistantInputBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.mic_none),
            color: AppColors.primary,
            hoverColor: AppColors.primary,
          ),
          Expanded(
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'شروع کن، من آماده ام...',
                border: InputBorder.none,
              ),
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.send),
            color: AppColors.primary,
            hoverColor: AppColors.primary,
          ),
        ],
      ),
    );
  }
}