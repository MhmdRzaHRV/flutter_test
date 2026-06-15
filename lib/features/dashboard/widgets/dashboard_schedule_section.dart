import 'package:flutter/material.dart';
import 'package:flutter_exam/core/theme/app_colors.dart';

class DashboardScheduleSection extends StatelessWidget {
  final Widget child;
  final Widget switcher;

  const DashboardScheduleSection({
    super.key,
    required this.child,
    required this.switcher,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),

      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),

            decoration: const BoxDecoration(
              color: AppColors.primary,

              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(28),
                topRight: Radius.circular(28),
              ),
            ),

            child: switcher,
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: child,
          ),
        ],
      ),
    );
  }
}