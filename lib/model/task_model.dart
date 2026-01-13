import 'package:flutter/material.dart';

class TaskModel {
  TaskModel({
    this.primaryTaskID,
    this.primaryTaskNumber,
    this.primaryTask,
    this.subTasks,
    this.company,
    this.user,
  });

  TaskModel.fromJson(dynamic json) {
    primaryTaskID = json['primaryTaskID'];
    primaryTaskNumber = json['primaryTaskNumber'];
    primaryTask = json['primaryTask'];
    if (json['subTasks'] != null) {
      subTasks = [];
      json['subTasks'].forEach((v) {
        subTasks.add(SubTasks.fromJson(v));
      });
    }
    company = json['company'];
    user = json['user'];
  }
  int primaryTaskID;
  String primaryTaskNumber;
  String primaryTask;
  bool is_expanded = false;
  List<SubTasks> subTasks;
  String company;
  String user;
  TaskModel copyWith({
    int primaryTaskID,
    String primaryTaskNumber,
    String primaryTask,
    List<SubTasks> subTasks,
    String company,
    String user,
  }) =>
      TaskModel(
        primaryTaskID: primaryTaskID ?? this.primaryTaskID,
        primaryTaskNumber: primaryTaskNumber ?? this.primaryTaskNumber,
        primaryTask: primaryTask ?? this.primaryTask,
        subTasks: subTasks ?? this.subTasks,
        company: company ?? this.company,
        user: user ?? this.user,
      );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['primaryTaskID'] = primaryTaskID;
    map['primaryTaskNumber'] = primaryTaskNumber;
    map['primaryTask'] = primaryTask;
    if (subTasks != null) {
      map['subTasks'] = subTasks.map((v) => v.toJson()).toList();
    }
    map['company'] = company;
    map['user'] = user;
    return map;
  }
}

class SubTasks {
  SubTasks({
    this.subTaskID,
    this.subTaskNumber,
    this.subTask,
    this.optionType,
    this.options,
    this.response,
  });

  SubTasks.fromJson(dynamic json) {
    subTaskID = json['subTaskID'];
    subTaskNumber = json['subTaskNumber'];
    subTask = json['subTask'];
    optionType = json['optionType'];
    if (json['options'] != null) {
      options = [];
      json['options'].forEach((v) {
        options.add(Options.fromJson(v));
      });
    }
    response = json['response'];
    if (response != null) {
      if (optionType == 0) {
        checked_value = response == "0" ? false : true;
      } else if (optionType == 1) {
        input_field_controller.text = response;
      } else {
        dropdown_value = response;
      }
    }
  }
  int subTaskID;
  String subTaskNumber;
  String subTask;
  int optionType;
  List<Options> options;
  String response;
  bool checked_value = false;
  TextEditingController input_field_controller = TextEditingController();
  String dropdown_value = "Select";
  SubTasks copyWith({
    int subTaskID,
    String subTaskNumber,
    String subTask,
    int optionType,
    List<Options> options,
    String response,
  }) =>
      SubTasks(
        subTaskID: subTaskID ?? this.subTaskID,
        subTaskNumber: subTaskNumber ?? this.subTaskNumber,
        subTask: subTask ?? this.subTask,
        optionType: optionType ?? this.optionType,
        options: options ?? this.options,
        response: response ?? this.response,
      );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['subTaskID'] = subTaskID;
    map['subTaskNumber'] = subTaskNumber;
    map['subTask'] = subTask;
    map['optionType'] = optionType;
    if (options != null) {
      map['options'] = options.map((v) => v.toJson()).toList();
    }
    map['response'] = response;
    return map;
  }
}

class Options {
  Options({
    this.id,
    this.name,
  });

  Options.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
  }
  int id;
  String name;
  Options copyWith({
    int id,
    String name,
  }) =>
      Options(
        id: id ?? this.id,
        name: name ?? this.name,
      );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    return map;
  }
}
