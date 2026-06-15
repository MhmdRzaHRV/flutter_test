import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../dashboard/models/task_model.dart';
import '../../dashboard/provider/dashboard_provider.dart';
import '../../dashboard/pages/dashboard_page.dart';
import '../widgets/loading_task_widget.dart';

class TaskCreatingPage extends StatefulWidget {
  final String taskTitle;
  final String assignee;
  final String project;

  const TaskCreatingPage({
    super.key,
    required this.taskTitle,
    required this.assignee,
    required this.project,
  });

  @override
  State<TaskCreatingPage> createState() =>
      _TaskCreatingPageState();
}

class _TaskCreatingPageState
    extends State<TaskCreatingPage> {

  @override
  void initState() {
    super.initState();
    context.read<DashboardProvider>();
    Future.delayed(
      const Duration(seconds: 2),
      () {
        if (!mounted) return;

        context.read<DashboardProvider>().addTask(
          TaskModel(
            title: widget.taskTitle,
            project: widget.project,
            assignee: widget.assignee,
          ),
        );

        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (_) => const DashboardPage(),
          ),
          (route) => false,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: LoadingTaskWidget(),
      ),
    );
  }
}