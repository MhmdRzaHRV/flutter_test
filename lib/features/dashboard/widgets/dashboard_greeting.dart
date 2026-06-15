import 'package:flutter/material.dart';

class DashboardGreeting extends StatelessWidget {
  const DashboardGreeting({super.key});

  @override
  Widget build(BuildContext context) {
    final hour = DateTime.now().hour;

    String greeting;

    if (hour < 12) {
      greeting = 'صبح بخیر';
    } else if (hour < 15) {
      greeting = 'ظهر بخیر';
    } else if (hour < 19) {
      greeting = 'عصر بخیر';
    } else {
      greeting = 'شب بخیر';
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            
          
        const CircleAvatar(
          radius: 26,
          child: Icon(Icons.person),
        ),

        const SizedBox(width: 12),

        Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Text(
              '$greeting محمد',
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              'طراح محصول',
            ),
          ],
        ),
        ],
        ),
        Row(
          children: [
            FloatingActionButton.small(
            heroTag: 'search',
            elevation: 2,
            onPressed: () {},
            child: const Icon(Icons.search),
          ),
                  const SizedBox(width: 6),
            FloatingActionButton.small(
            heroTag: 'notification',
            elevation: 2,
            onPressed: () {},
            child: const Icon(Icons.notifications_none),
          ),
          ],
        )
        

      ],
    );
  }
}