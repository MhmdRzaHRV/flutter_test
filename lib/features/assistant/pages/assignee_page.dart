import 'package:flutter/material.dart';
import 'package:flutter_exam/features/assistant/widgets/assistant_input_bar.dart';
import 'package:flutter_exam/features/assistant/widgets/assistant_orb.dart';
import '../widgets/assistant_step_header.dart';
import 'project_selection_page.dart';

class AssigneePage extends StatelessWidget {
  final String taskTitle;

  const AssigneePage({
    super.key,
    required this.taskTitle,
  });

  @override
  Widget build(BuildContext context) {
    final users = [
      {
        'name': 'علی محمدی',
        'icon': Icons.person,
        'color': Color(0xff6C63FF),
      },
      {
        'name': 'سارا کریمی',
        'icon': Icons.person,
        'color': Color(0xffFF8A65),
      },
      {
        'name': 'رضا احمدی',
        'icon': Icons.person,
        'color': Color(0xff26A69A),
      },
    ];

    return Scaffold(
      appBar: AppBar(),

      body: Padding(
        padding: const EdgeInsets.all(24),

        child: Column(
          children: [
            const AssistantOrb(size: 130),
            const SizedBox(height: 15),
            const AssistantStepHeader(
              title: 'تسک برای چه کسی است؟',
              subtitle: '',
            ),

            const SizedBox(height: 20),

            Column(
              children: users.map((user) {
                return Container(
                  margin: const EdgeInsets.only(
                    bottom: 14,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color:
                            Colors.black.withOpacity(.04),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding:
                        const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 3,
                    ),

                    leading: CircleAvatar(
                      backgroundColor:
                          (user['color'] as Color)
                              .withOpacity(.15),
                      child: Icon(
                        user['icon'] as IconData,
                        color: user['color'] as Color,
                      ),
                    ),

                    title: Text(
                      user['name'] as String,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                    ),

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              ProjectSelectionPage(
                            taskTitle: taskTitle,
                            assignee:
                                user['name'] as String,
                          ),
                        ),
                      );
                    },
                  ),
                );
              }).toList(),
            ),
            const Spacer(),
            const AssistantInputBar(),
          ],
        ),
      ),
    );
  }
}