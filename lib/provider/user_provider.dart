import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tracking_system/helper/UserData.dart';
import 'package:tracking_system/helper/toaster.dart';
import 'package:tracking_system/model/user_model.dart';
import 'package:tracking_system/pages/profile_page.dart';

import '../network/network.dart';

class UserProvider with ChangeNotifier {
  UserModel userModel;
  int statusCode = 0;

  List<Addons> addonsList = [];

  Future<UserModel> attemptLogIn(BuildContext context, String email,
      String password, String device_uuid, String device_info) async {
    //RKQ1.201004.002
    // print(device_uuid);
    // print(device_info);
    var data = {
      'username': email,
      'password': password,
      'device_uuid': device_uuid,
      'device_info': device_info
    };
    var res = await Network().postDataOpen(data, 'login');
    var body = json.decode(res.body);
    //print(" Status : ${res.statusCode}");
    if (res.statusCode == 200) {
      // debugPrint("User Login Res: $body");
      // debugPrint("User Login Res: ${body['data']['name']}");

      if (body['data']['token'] != null) {
        try {
          userModel = UserModel.fromJson(body['data']);
          SharedPreferences localStorage =
              await SharedPreferences.getInstance();
          localStorage.setString('token', body['data']['token']);
          localStorage.setString('name', body['data']['name']);
          localStorage.setString('email', body['data']['email']);
          localStorage.setString('employee_id', body['data']['employee_id']);
          localStorage.setString('company', body['data']['company']);
          localStorage.setString('department', body['data']['department']);
          localStorage.setString('designation', body['data']['designation']);
          localStorage.setString('mobile', body['data']['mobile'] ?? "N/A");
          localStorage.setString('shop', body['data']['baseStation']['name']);
          localStorage.setString(
              'address', body['data']['baseStation']['address']);
          localStorage.setString(
              'lastPunchedStatus', body['data']['lastPunchedStatus']);
          localStorage.setString('profilePicture',
              "${Network().getSiteUrl()}${body['data']['profilePicture']}");
          localStorage.setBool('isLogin', true);
          localStorage.setBool(
              'punchFromAnywhere', body['data']['punchFromAnywhere']);

          localStorage.setBool('orderIsEnable', false);
          localStorage.setBool('surveyIsEnable', false);
          localStorage.setBool('trackIsEnable', false);
          localStorage.setBool('leaveIsEnable', false);

          //print("${Network().getSiteUrl()}${body['data']['profilePicture']}");

          addonsList.clear();
          for (var item in body['data']['addons']) {
            if (item != null) {
              addonsList.add(Addons.fromJson(item));
            }
          }

          for (Addons addons in addonsList) {
            if (addons.name == 'Order Management') {
              localStorage.setBool('orderIsEnable', true);
            }

            if (addons.name == 'Survey') {
              localStorage.setBool('surveyIsEnable', true);
            }

            if (addons.name == 'Live Tracking') {
              localStorage.setBool('trackIsEnable', true);
            }

            if (addons.name == 'Leave Management') {
              localStorage.setBool('leaveIsEnable', true);
            }
          }

          //var a = addonsList.map((e) => e.name);

          await UserData.init();
        } catch (e) {
          Toaster.error('Can not initial data');
        }
        Toaster.success(body['message']);

        return userModel;
      }

      Toaster.error('Server Error');

      return null;
    } else if (res.statusCode == 202) {
      Toaster.error(body['message']);
    } else {
      Toaster.error('Invalid Credentials');
    }
    return null;
  }

  attemptPasswordChange(
      BuildContext context, String newPass, String oldPass) async {
    var data = {
      'newPassword': newPass,
      'oldPassword': oldPass,
    };
    var res = await Network().postData(data, 'changePassword');

    var body = json.decode(res.body);

    if (res.statusCode == 200) {
      Toaster.success(body['message']);
      Navigator.pushNamed(context, ProfilePage.routeName);
    } else if (res.statusCode == 422) {
      Toaster.error(body['message'],);
    }
  }
}
