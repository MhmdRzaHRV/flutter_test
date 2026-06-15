import 'package:flutter/material.dart';
import 'package:flutter_exam/features/assistant/widgets/assistant_quick_action.dart';
import '../widgets/assistant_input_bar.dart';
import '../widgets/assistant_orb.dart';
import 'task_title_page.dart';

class AssistantWelcomePage extends StatelessWidget {
  const AssistantWelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xffF5F7FF),
              Color(0xffECEEFF),
            ],
          ),
        ),

        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.close),
                  ),
                ),

                const Spacer(),

                const AssistantOrb(size: 130),

                const SizedBox(height: 24),

                const Text(
                  'سلام محمد 👋',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'چطور میتونم کمکت کنم؟',
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 40),

                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(.8),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    children: [
                      AssistantQuickAction(
                        icon: Icons.add_task_rounded,
                        color: const Color(0xff6C63FF),
                        title: 'ساخت تسک جدید',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const TaskTitlePage(),
                            ),
                          );
                        },
                      ),

                      Container(
                        width: 1,
                        height: 60,
                        color: Colors.grey.shade200,
                      ),

                      AssistantQuickAction(
                        icon: Icons.bar_chart_rounded,
                        color: Colors.orange,
                        title: 'ایجاد گزارش جدید',
                        onTap: () {},
                      ),

                      Container(
                        width: 1,
                        height: 60,
                        color: Colors.grey.shade200,
                      ),

                      AssistantQuickAction(
                        icon: Icons.lightbulb_outline,
                        color: Colors.amber,
                        title: 'گزارشات موجود',
                        onTap: () {},
                      ),
                    ],
                  ),
                ),

                const Spacer(),

                const AssistantInputBar(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}