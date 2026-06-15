import 'package:flutter/material.dart';
import 'package:flutter_exam/core/theme/app_background.dart';
import 'package:flutter_exam/core/theme/app_colors.dart';
import 'package:flutter_exam/features/dashboard/widgets/dashboard_bottom_nav.dart';
import 'package:flutter_exam/features/dashboard/widgets/dashboard_greeting.dart';
import 'package:flutter_exam/features/dashboard/widgets/dashboard_schedule_section.dart';
import 'package:flutter_exam/features/dashboard/widgets/dashboard_segmented_switch.dart';
import 'package:provider/provider.dart';
import '../provider/dashboard_provider.dart';
import '../widgets/calendar_card.dart';
import '../widgets/summary_card.dart';
import '../widgets/task_item.dart';
import '../../assistant/pages/assistant_welcome_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int currentIndex = 0;
  int selectedTab = 0;
  bool todayTasksEnabled = true;
  @override
  Widget build(BuildContext context) {
    final tasks =
      context.watch<DashboardProvider>().tasks;
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          

          const SizedBox(width: 12),

          FloatingActionButton(
            heroTag: 'assistant',
            elevation: 2,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const AssistantWelcomePage(),
                ),
              );
            },
            child: const Icon(
            Icons.smart_toy_outlined,
            ),
          ),
        ],
      ),

      bottomNavigationBar:
        const DashboardBottomNav(
          currentIndex: 0,
      ),

      body: AppBackground(
        child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),

          child: Column(
            children: [
              /// Header
              const DashboardGreeting(),
              const SizedBox(height: 24),

              /// Summary Cards
              Row(
                children: [
                  Expanded(
                    child: SummaryCard(
                      title: 'تسک های من',
                      count: '12',
                      icon: Icons.task_alt,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: SummaryCard(
                      title: 'پروژه های من',
                      count: '6',
                      icon: Icons.folder,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              /// Calendar
              DashboardScheduleSection(
                switcher: DashboardSegmentedSwitch(
                  selectedIndex: selectedTab,
                  onChanged: (value) {
                    setState(() {
                      selectedTab = value;
                    });
                  },
                ),

                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),

                  child: selectedTab == 0
                      ? const DashboardCalendar()
                      : Container(
                          height: 220,
                          alignment: Alignment.center,
                          child: const Text(
                            'تسک‌های زمان‌دار',
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 10),

              /// Task Header
              Row(
                children: [
                  

                  const SizedBox(width: 4),

                  const Text(
                    'تسک های امروز',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Switch.adaptive(
                    value: todayTasksEnabled,
                    activeColor: AppColors.primary,
                    onChanged: (_) {},
                  ),
                  const Spacer(),

                  const Text('مشاهده همه'),
                ],
              ),

              // const SizedBox(height: 16),

              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: tasks.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: 12),
                itemBuilder: (_, index) {
                  final task = tasks[index];

                  return TaskItem(
                    title: task.title,
                    project: task.project,
                  );
                },
              ),
              
              const SizedBox(height: 100),
            ],
            ),
        ),
      ),
      ),
    );
  }
}