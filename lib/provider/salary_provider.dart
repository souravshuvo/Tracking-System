import 'dart:convert';

import 'package:flutter/material.dart';


import '../model/salary_model.dart';
import '../network/network.dart';

class SalaryProvider with ChangeNotifier {
  List<SalaryModel> listOfSalaryColumns = [];
  SalaryModel salaryModel;
  int statusCode = 0;

  Future<void> getAllSalary() async {
    listOfSalaryColumns.clear();
    var res = await Network().getData('salary');
    var body = json.decode(res.body);
    statusCode = res.statusCode;
    if (res.statusCode == 200) {
      for (var item in body['data']) {
        listOfSalaryColumns.add(SalaryModel.fromJson(item));
      }
      // print(listOfPunchColumns);
      notifyListeners();
    }
  }

  num getTotalSalary() {
    num sum = 0;
    for (var element in listOfSalaryColumns) {
      sum += element.salary;
    }
    return sum;
  }
}
