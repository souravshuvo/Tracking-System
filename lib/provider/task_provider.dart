import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:tracking_system/model/task_model.dart';

import '../helper/UserData.dart';
import '../helper/graph.dart';
import '../network/network.dart';

class TaskProvider with ChangeNotifier {
  List<TaskModel> listOfTaskColumns = [];
  List<TaskModel> listOfWeeklyTasks = [];
  List<TaskModel> listOfMonthlyTasks = [];
  GraphData graph = GraphData();

  TaskModel taskModel;
  int statusCode = 0;

  Future<void> getAllTask() async {
    var res = await Network().getData('task_assignment');
    var body = json.decode(res.body);

    if (res.statusCode == 200) {
      statusCode = res.statusCode;
      listOfTaskColumns.clear();
      listOfWeeklyTasks.clear();
      listOfMonthlyTasks.clear();

      // Today Task
      for (var item in body['data']['today_tasks']) {
        listOfTaskColumns.add(TaskModel.fromJson(item));
      }
      // Weekly Task
      for (var item in body['data']['weekly_tasks']) {
        listOfWeeklyTasks.add(TaskModel.fromJson(item));
      }
      // Monthly Task
      for (var item in body['data']['monthly_tasks']) {
        listOfMonthlyTasks.add(TaskModel.fromJson(item));
      }
      generateGraphData(body['data']['SubTaskComplationStates']);
      notifyListeners();
    }
  }

  completeTask(SubTasks subTask, var response) async {
    var data = {
      'task_id': subTask.subTaskID,
      'option_type': subTask.optionType,
      'response': response
    };

    var res = await Network().postData(data, 'task_assignment');

    var body = json.decode(res.body);
    if (res.statusCode == 200) {
      getAllTask();
    }

    //print(body);
    // generateGraphData(var completeStatus);
  }

  generateGraphData(var completeStatus) {
    graph.total = completeStatus['totalSubTasks'].toDouble();
    graph.complete = (completeStatus['totalCompletedSubTasks'].toDouble());
    graph.pending = (graph.total - graph.complete).toDouble();
    notifyListeners();
  }
}
