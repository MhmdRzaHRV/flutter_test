import 'package:flutter/material.dart';

class DashboardCalendar extends StatelessWidget {
  const DashboardCalendar({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    final yesterday =
        now.subtract(const Duration(days: 1));

    final tomorrow =
        now.add(const Duration(days: 1));

    final days = [
      yesterday,
      now,
      tomorrow,
    ];

    return Container(
      // padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisAlignment:
            MainAxisAlignment.spaceEvenly,
        children: days.map((day) {
          final isToday =
              day.day == now.day;

          return Container(
            width: 80,
            height: 65,
            decoration: BoxDecoration(
              color: isToday
                  ? const Color(0xff6C63FF)
                  : Colors.grey.shade100,
              borderRadius:
                  BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.center,
              children: [
                Text(
                  '${day.day}',
                  style: TextStyle(
                    color: isToday
                        ? Colors.white
                        : Colors.black,
                    fontWeight:
                        FontWeight.bold,
                    fontSize: 22,
                  ),
                ),
                // const SizedBox(height: 8),
                Text(
                  _weekday(day.weekday),
                  style: TextStyle(
                    color: isToday
                        ? Colors.white
                        : Colors.grey,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  String _weekday(int day) {
    switch (day) {
      case DateTime.saturday:
        return 'شنبه';
      case DateTime.sunday:
        return 'یکشنبه';
      case DateTime.monday:
        return 'دوشنبه';
      case DateTime.tuesday:
        return 'سه‌شنبه';
      case DateTime.wednesday:
        return 'چهارشنبه';
      case DateTime.thursday:
        return 'پنجشنبه';
      default:
        return 'جمعه';
    }
  }
}