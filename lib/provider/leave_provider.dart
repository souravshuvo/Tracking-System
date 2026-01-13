import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:tracking_system/helper/toaster.dart';
import 'package:tracking_system/model/late_approve_model.dart';
import 'package:tracking_system/model/leave_approve_model.dart';
import 'package:tracking_system/model/leave_model.dart';
import 'package:tracking_system/model/tour_approve_model.dart';
import 'package:tracking_system/model/tour_history_model.dart';
import '../model/late_model.dart';
import '../model/leave_history_model.dart';
import '../network/network.dart';

class LeaveProvider with ChangeNotifier {
  LeaveModel leaveModel = LeaveModel();
  List<LeaveType> leaveTypeList = [];
  int statusCode = 0;
  int totalDay = 0;
  List<LeaveHistoryModel> listOfLeaveHistory = [];
  List<LeaveApproveModel> listOfLeaveApprove = [];
  List<LateModel> listOfLateHistory = [];
  List<LateApproveModel> listOfLateApprove = [];

  List<TourHistoryModel> listOfTourHistory = [];
  List<TourApproveModel> listOfTourApprove = [];

  Future<void> getAllLeave() async {
    var res = await Network().getData('leave_types');

    if (res.statusCode == 200) {
      statusCode = res.statusCode;
      var body = json.decode(res.body);
      //print(body);
      leaveModel = LeaveModel.fromJson(body['data']['leaveCount']);
      leaveTypeList.clear();
      for (var item in body['data']['leaveType']) {
        leaveTypeList.add(LeaveType.fromJson(item));
      }
      notifyListeners();
    }
  }

  Future<void> getLeaveApprove() async {
    var res = await Network().getData('getTeamLeaves');

    if (res.statusCode == 200) {
      listOfLeaveApprove.clear();
      statusCode = res.statusCode;
      var body = json.decode(res.body);
      //print(body);

      for (var item in body['data']) {
        listOfLeaveApprove.add(LeaveApproveModel.fromJson(item));
      }
      notifyListeners();
    }
  }

  Future<void> leaveApprove(int id) async {
    try {
      var data = {'id': id};

      var res = await Network().postData(data, 'approve_leave');

      if (res.statusCode == 200) {
        listOfLeaveApprove.removeWhere((item) => item.id == id);
        Toaster.success('Leave Approve successful');
      }
      notifyListeners();
    } catch (e) {
      Toaster.error('Leave Approve failed.Try again', error: "$e");
    }
  }

  Future<void> leaveCancel(int id) async {
    try {
      var data = {'id': id};

      var res = await Network().postData(data, 'cancel_leave');

      if (res.statusCode == 200) {
        listOfLeaveApprove.removeWhere((item) => item.id == id);
        Toaster.success('Leave cancel successful');
      }
      notifyListeners();
    } catch (e) {
      Toaster.error('Leave cancel failed.Try again', error: "$e");
    }
  }

  Future<void> getLeaveHistory() async {
    var res = await Network().getData('leaves');

    if (res.statusCode == 200) {
      listOfLeaveHistory.clear();
      statusCode = res.statusCode;
      var body = json.decode(res.body);

      for (var item in body['data']) {
        listOfLeaveHistory.add(LeaveHistoryModel.fromJson(item));
      }
      notifyListeners();
    }
  }

  daysBetween(DateTime from, DateTime to) {
    from = DateTime(from.year, from.month, from.day);
    to = DateTime(to.year, to.month, to.day);
    totalDay = (to.difference(from).inHours / 24).round() + 1;
    notifyListeners();
  }

  Future<void> applyForLeave(BuildContext context, int type, DateTime start,
      DateTime end, String reason) async {
    try {
      var data = {
        'type_id': type,
        'start_date': start.toString(),
        'end_date': end.toString(),
        'reason': reason.toString(),
      };

      var res = await Network().postData(data, "leaves");

      if (res.statusCode == 200) {
        var body = json.decode(res.body);
        totalDay = 0;

        Toaster.success(body['message']);
        Navigator.pop(context);
      }
      notifyListeners();
    } catch (e) {
      Toaster.error('leaves application failed.Try again', error: "$e");
    }
  }

  Future<void> getLateApprove() async {
    var res = await Network().getData('getTeamLates');

    if (res.statusCode == 200) {
      listOfLateApprove.clear();
      statusCode = res.statusCode;
      var body = json.decode(res.body);
      //print(body);

      for (var item in body['data']) {
        listOfLateApprove.add(LateApproveModel.fromJson(item));
      }
      notifyListeners();
    }
  }

  Future<void> lateApprove(int id) async {
    try {
      var data = {'id': id};

      var res = await Network().postData(data, 'approve_late');

      if (res.statusCode == 200) {
        listOfLateApprove.removeWhere((item) => item.id == id);
        Toaster.success('Late Approve successful');
      }
      notifyListeners();
    } catch (e) {
      Toaster.error('Late Approve failed.Try again');
    }
  }

  Future<void> lateCancel(int id) async {
    try {
      var data = {'id': id};

      var res = await Network().postData(data, 'cancel_late');

      if (res.statusCode == 200) {
        listOfLateApprove.removeWhere((item) => item.id == id);
        Toaster.success('Late cancel successful');
      }
      notifyListeners();
    } catch (e) {
      Toaster.error('Late cancel failed.Try again');
    }
  }

  Future<void> getLateHistory() async {
    var res = await Network().getData('lates');

    if (res.statusCode == 200) {
      listOfLateHistory.clear();
      statusCode = res.statusCode;
      var body = json.decode(res.body);
      //print(body);

      for (var item in body['data']) {
        listOfLateHistory.add(LateModel.fromJson(item));
      }
      notifyListeners();
    }
  }

  Future<void> applyForLate(BuildContext context, String reason) async {
    try {
      var data = {
        'reason': reason.toString(),
      };

      var res = await Network().postData(data, "lates");

      if (res.statusCode == 200) {
        var body = json.decode(res.body);
        Toaster.success('Late application successful');
      }
    } catch (e) {
      Toaster.error('Late application failed.Try again');
    }
  }

  Future<void> applyForTour(
    BuildContext context,
    int type,
    String startDate,
    String endDate,
    TimeOfDay startTime,
    TimeOfDay endTime,
    String reason,
  ) async {
    try {
      var data = {
        'type_id': type.toString(),
        'start_date': startDate,
        'end_date': (endDate == 'null') ? startDate : endDate,
        'start_time': (startTime.toString() != "null")
            ? startTime.format(context)
            : 'null',
        'end_time':
            (endTime.toString() != "null") ? endTime.format(context) : 'null',
        'reason': reason,
      };

      var res = await Network().postData(data, "tours");

      var body = json.decode(res.body);
      //print(body.toString());

      if (res.statusCode == 200) {
        Toaster.success('Tour application successful');
        Navigator.pop(context);
      }
    } catch (e) {
      Navigator.pop(context);
      Toaster.error('Tour application failed');
    }
  }

  Future<void> getTourApprove() async {
    var res = await Network().getData('getTeamTours');

    if (res.statusCode == 200) {
      listOfTourApprove.clear();
      statusCode = res.statusCode;
      var body = json.decode(res.body);
      //print(body);

      for (var item in body['data']) {
        listOfTourApprove.add(TourApproveModel.fromJson(item));
      }
      notifyListeners();
    }
  }

  Future<void> tourApprove(int id) async {
    try {
      var data = {'id': id};

      var res = await Network().postData(data, 'approve_tour');

      if (res.statusCode == 200) {
        listOfTourApprove.removeWhere((item) => item.id == id);
        Toaster.success('Tour Approve successful');
      }
      notifyListeners();
    } catch (e) {
      Toaster.error("Tour Approve failed.Try again", error: "$e");
    }
  }

  Future<void> tourCancel(int id) async {
    try {
      var data = {'id': id};

      var res = await Network().postData(data, 'cancel_tour');

      var body = json.decode(res.body);
      //print(body);

      if (res.statusCode == 200) {
        listOfTourApprove.removeWhere((item) => item.id == id);
        Toaster.success('Tour cancel successful');
      }
      notifyListeners();
    } catch (e) {
      Toaster.error("Tour cancel failed.Try again", error: "$e");
    }
  }

  Future<void> getTourHistory() async {
    var res = await Network().getData('tours');

    if (res.statusCode == 200) {
      listOfTourHistory.clear();
      statusCode = res.statusCode;
      var body = json.decode(res.body);
      //print(body);

      for (var item in body['data']) {
        listOfTourHistory.add(TourHistoryModel.fromJson(item));
      }
      notifyListeners();
    }
  }
}
