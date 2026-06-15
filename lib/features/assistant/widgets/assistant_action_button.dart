import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class AssistantActionButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const AssistantActionButton({
    super.key,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        child: Text(title),
      ),
    );
  }
}