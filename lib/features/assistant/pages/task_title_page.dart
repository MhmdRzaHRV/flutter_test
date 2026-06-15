import 'package:flutter/material.dart';
import 'package:flutter_exam/core/theme/app_colors.dart';
import 'package:flutter_exam/features/assistant/widgets/assistant_input_bar.dart';
import 'package:flutter_exam/features/assistant/widgets/assistant_orb.dart';

import '../widgets/assistant_step_header.dart';
import 'assignee_page.dart';

class TaskTitlePage extends StatefulWidget {
  const TaskTitlePage({super.key});

  @override
  State<TaskTitlePage> createState() => _TaskTitlePageState();
}

class _TaskTitlePageState extends State<TaskTitlePage> {
  final TextEditingController controller =
      TextEditingController();

  bool hasText = false;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),

      body: Padding(
        padding: const EdgeInsets.all(24),

        child: Column(
          children: [
            const AssistantOrb(size: 130),

            const SizedBox(height: 24),

            const AssistantStepHeader(
              title: 'عنوان تسک رو چی بذارم؟',
              subtitle: '',
            ),

            const SizedBox(height: 32),

            SizedBox(
              width: double.infinity,
              height: 54,
              child: TextField(
                controller: controller,
                onChanged: (value) {
                  setState(() {
                    hasText =
                        value.trim().isNotEmpty;
                  });
                },
                decoration: InputDecoration(
                  hintText:
                      'مثل طراحی صفحه لاگین',

                  filled: true,

                  fillColor: hasText
                      ? AppColors.primary
                          .withOpacity(.2)
                      : AppColors.primary
                          .withOpacity(.08),

                  contentPadding:
                      const EdgeInsets.symmetric(
                    horizontal: 16,
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(14),
                    borderSide: BorderSide(
                      color: Colors.grey.shade300,
                    ),
                  ),

                  focusedBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(14),
                    borderSide: const BorderSide(
                      color: AppColors.primary,
                      width: 2,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: hasText
                    ? () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                AssigneePage(
                              taskTitle:
                                  controller.text,
                            ),
                          ),
                        );
                      }
                    : null,
                child: const Text('ادامه'),
              ),
            ),

            const Spacer(),
            const AssistantInputBar(),
          ],
        ),
      ),
    );
  }
}