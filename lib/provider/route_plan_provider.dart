import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:tracking_system/model/assign_area_model.dart';
import 'package:tracking_system/model/assign_route_model.dart';
import 'package:tracking_system/model/my_route_model.dart';
import 'package:tracking_system/model/visit_history_model.dart';
import 'package:tracking_system/model/visit_model.dart';
import '../model/store_model.dart';
import '../network/network.dart';

class RoutePlanProvider with ChangeNotifier {
  List<AssignRoute> routeList = [];
  List<AssignArea> areaList = [];
  MyRouteModel myRoute;
  List<Store> storeList = [];
  List<VisitModel> checkList = [];
  VisitHistoryModel totalVisitHistory;
  int totalWeek = 0;
  int statusCode = 0;
  bool isLoading = true;
  VisitModel visitModel = VisitModel();

  loadAllData() async {
    isLoading = true;
    await getAssignedArea();
    await getAssignedRoute();
    await getMyRoute();
    await getShopMarker();
    await getCheckInMarker();

    //print('load complete');
    isLoading = false;
    notifyListeners();
  }

  Future<void> getVisitHistory({month = '', year = ''}) async {
    var res = await Network().postData({'month': month, 'year': year},'getCustomerVisitHistory');
    var body = json.decode(res.body);
    print(body);
    statusCode = res.statusCode;
    if (res.statusCode == 200) {
      totalVisitHistory = VisitHistoryModel.fromJson(body['visitHistory']);

      notifyListeners();
    }
  }

  Future<void> getAssignedRoute() async {
    routeList.clear();
    var res = await Network().getData('get-my-route-plan');
    var body = json.decode(res.body);
    //print(body);
    statusCode = res.statusCode;
    if (res.statusCode == 200) {
      for (var item in body['data']) {
        routeList.add(AssignRoute.fromJson(item));
      }
      notifyListeners();
    }
  }

  Future<void> getAssignedArea() async {
    areaList.clear();
    var res = await Network().getData('route-and-area-api');
    var body = json.decode(res.body);
    //print(body);
    statusCode = res.statusCode;
    if (res.statusCode == 200) {
      for (var item in body['data']) {
        areaList.add(AssignArea.fromJson(item));
      }
      notifyListeners();
    }
  }

  Future<void> getMyRoute() async {
    var res = await Network().postData({}, 'ownLivetracking_lines');
    var body = json.decode(res.body);
    //print(body);
    statusCode = res.statusCode;
    if (res.statusCode == 200) {
      // for (var item in body['data']) {
      myRoute = null;
      myRoute = MyRouteModel.fromJson(body['data']);
      // }
      notifyListeners();
    }
  }

  Future<void> getShopMarker() async {
    storeList.clear();
    var res = await Network().getData('customer-info');
    var body = json.decode(res.body);
    statusCode = res.statusCode;
    if (res.statusCode == 200) {
      for (var item in body['data']) {
        storeList.add(Store.fromJson(item));
      }
      //print("Store length ${storeList.length}");
      notifyListeners();
    }
  }

  Future<void> getCheckInMarker() async {
    var res = await Network().getData('visits');
    var body = json.decode(res.body);
    //print(body);
    statusCode = res.statusCode;
    if (res.statusCode == 200) {
      checkList.clear();
      //visitModel = VisitModel.fromJson(body['data']['checkin_data']);
      for (var item in body['data']) {
        for (var checkIn in item['checkin_data']) {
          checkList.add(VisitModel.fromJson(checkIn));
        }
      }
      notifyListeners();
    }
  }
}
