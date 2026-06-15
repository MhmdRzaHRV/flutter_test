import 'package:flutter/material.dart';
import '../models/task_model.dart';

class DashboardProvider extends ChangeNotifier {
  final List<TaskModel> _tasks = [
    TaskModel(
      title: 'طراحی صفحه داشبورد',
      project: 'پروژه طراحی وب',
      assignee: 'علی',
    ),
    TaskModel(
      title: 'پیاده سازی API',
      project: 'پروژه بانکداری',
      assignee: 'سارا',
    ),
  ];

  List<TaskModel> get tasks => _tasks;

  void addTask(TaskModel task) {
    _tasks.add(task);
    notifyListeners();
  }
}