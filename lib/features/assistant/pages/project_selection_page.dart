import 'package:flutter/material.dart';
import 'package:flutter_exam/features/assistant/widgets/assistant_input_bar.dart';
import 'package:flutter_exam/features/assistant/widgets/assistant_orb.dart';
import '../widgets/assistant_step_header.dart';
import 'task_creating_page.dart';

class ProjectSelectionPage extends StatelessWidget {
  final String taskTitle;
  final String assignee;

  const ProjectSelectionPage({
    super.key,
    required this.taskTitle,
    required this.assignee,
  });

  @override
  Widget build(BuildContext context) {
    final projects = [
      {
        'title': 'پروژه طراحی وب',
        'icon': Icons.palette_outlined,
        'color': Color(0xff6C63FF),
      },
      {
        'title': 'پروژه بانکداری',
        'icon': Icons.account_balance_outlined,
        'color': Color(0xff26A69A),
      },
      // {
      //   'title': 'پروژه CRM',
      //   'icon': Icons.people_outline,
      //   'color': Color(0xffFF8A65),
      // },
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
              title: 'متوجه منظورتان نشدم',
              subtitle: 'دوباره بیان کنید یا از لیست زیر انتخاب کنید',
            ),

            const SizedBox(height: 15),

            Column(
              children: projects.map((project) {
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
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 2,
                    ),

                    leading: CircleAvatar(
                      backgroundColor:
                          (project['color'] as Color)
                              .withOpacity(.15),
                      child: Icon(
                        project['icon'] as IconData,
                        color:
                            project['color'] as Color,
                        size: 20,
                      ),
                    ),

                    title: Text(
                      project['title'] as String,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    subtitle: const Text(
                      'انتخاب پروژه',
                      style: TextStyle(fontSize: 12),
                    ),

                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                    ),

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TaskCreatingPage(
                            taskTitle: taskTitle,
                            assignee: assignee,
                            project:
                                project['title']
                                    as String,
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