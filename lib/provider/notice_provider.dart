import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:tracking_system/model/notice_model.dart';

import '../network/network.dart';

class NoticeProvider with ChangeNotifier {
  List<NoticeModel> listOfNotice = [];
  int statusCode = 0;

  Future<void> getAllNotice() async {
    listOfNotice.clear();
    var res = await Network().getData('notices');
    var body = json.decode(res.body);

    if (res.statusCode == 200) {
      statusCode = res.statusCode;
      for (var item in body['data']) {
        if (item != null) {
          listOfNotice.add(NoticeModel.fromJson(item));
        }
      }
      notifyListeners();
    }
  }
}
