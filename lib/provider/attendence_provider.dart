import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geocoder/model.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tracking_system/helper/location_manager.dart';
import 'package:tracking_system/helper/toaster.dart';
import '../constants.dart';
import '../helper/UserData.dart';
import '../model/attendance_model.dart';
import '../model/pgp_model.dart';
import '../model/punch_history.dart';
import '../network/network.dart';

class AttendanceProvider with ChangeNotifier {
  List<AttendanceModel> listOfPunchColumns = [];
  List<PunchHistory> listOfAllPunchColumns = [];
  List<PgpModel> listOfAllPgpColumns = [];
  int statusCode = 0;
  bool isLoading = false;

  Future<void> getTodayAttendance() async {
    try {
      listOfPunchColumns.clear();
      var res = await Network().getData('attendance');
      var body = json.decode(res.body);
      if (res.statusCode == 200) {
        statusCode = res.statusCode;
        for (var item in body['data']) {
          listOfPunchColumns.add(AttendanceModel.fromJson(item));
          //print(item['lastPunchedStatus']);
          UserData.lastPunchedStatus = item['lastPunchedStatus'];
        }
        // print(listOfPunchColumns);
        notifyListeners();
      }
    } catch (e) {
      Toaster.error("Unable to parse data", error: "$e");
    }
  }

  Future<void> getPgpHistory({month = '', year = ''}) async {
    isLoading = true;
    try {
      listOfAllPgpColumns.clear();

      var res =
          await Network().postData({'month': month, 'year': year}, 'getMyPJP');
      var body = json.decode(res.body);
      //print(body);
      if (res.statusCode == 200) {
        statusCode = res.statusCode;
        for (var item in body['data']) {
          listOfAllPgpColumns.add(PgpModel.fromJson(item));
        }
        isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      Toaster.error("Unable to parse data", error: "$e");
    }
  }

  Future<void> changeSchedule(var selectedDate, var alternativeDate) async {
    try {
      var data = {
        'selectedDate': selectedDate.toString(),
        'alternativeDate': alternativeDate.toString(),
      };
      var res = await Network().postData(data, 'changeMyPJP');
      var body = json.decode(res.body);
      // print(body);
      if (res.statusCode == 200) {
        Toaster.success(body['message']);

        getPgpHistory();
      }
      // else {
      //   Toaster.error(body['message']);
      // }
    } catch (e) {
      Toaster.error("Unable to parse data", error: "$e");
    }
  }

  Future<void> getPunchHistory({month = '', year = ''}) async {
    isLoading = true;

    try {
      listOfAllPunchColumns.clear();

      var res = await Network()
          .postData({'month': month, 'year': year}, 'punch/history');
      var body = json.decode(res.body);
      // print(body);
      if (res.statusCode == 200) {
        statusCode = res.statusCode;
        for (var item in body['data']) {
          listOfAllPunchColumns.add(PunchHistory.fromJson(item));
        }
        isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      Toaster.error("Unable to parse data", error: "$e");
    }
  }

  Future<void> attemptPunchIn(BuildContext context, List<Address> userAddress,
      Position userLocation, File photoFile) async {
    try {
      var data = {
        'punched_location':
            userAddress != null ? userAddress.first.addressLine : 'N/A',
        'punched_geo_location': userLocation != null
            ? "${userLocation.latitude.toString()},${userLocation.longitude.toString()}"
            : "0,0",
        'attachment':
            photoFile != null ? base64Encode(photoFile.readAsBytesSync()) : '',
      };

      var res = await Network().postData(data, "attendance");

      if (res.statusCode == 200) {
        var body = json.decode(res.body);
        // print('body');
        String message = body['message'];
        switch (body['code']) {
          case "0":
            //right time
            await _showDialog(context, message, rightTimeText,
                rightTimeImagePath, rightColor);
            UserData.lat = userLocation.latitude;
            UserData.long = userLocation.longitude;
            break;
          case "1":
            //Late
            await _showDialog(
                context, message, lateTimeImagePath, lateText, lateColor);
            UserData.lat = userLocation.latitude;
            UserData.long = userLocation.longitude;
            break;
          case "2":
            //Holiday
            await _showDialog(
                context, message, holidayImagePath, holidayText, rightColor);
            break;
          case "3":
            //Far distance
            await _showDialog(
                context, message, farImagePath, farText, farColor);
            break;

          case "4":
            //wait timer
            await _showDialog(
                context, message, lateTimeImagePath, waitText, farColor);
            break;

          case "5":
            //Is Punch In
            await _showDialog(
                context, message, orderHistoryImg, punchStateText, farColor);
            break;

          case "6":
            //Multi punch
            await _showDialog(
                context, message, orderHistoryImg, multiVisitText, farColor);
            break;
        }
        SharedPreferences localStorage = await SharedPreferences.getInstance();
        localStorage.setString(
            'lastPunchedStatus', (body['data']['punched_type']));
        UserData.lastPunchedStatus = body['data']['punched_type'];
        //print(UserData.punchStatus);
        if (UserData.lastPunchedStatus == 'OUT') {
          //Start Tracking
          showConfirmationDialog(context,
              "Location Tracking Server has been Turned Off. You can Close this App now.");
          await LocationManager.updateUserLocation();
          await LocationManager.stopTracking();
        } else {
          //Start Tracking
          showConfirmationDialog(context,
              "Location Tracking Service has been Started, Please do not Close this Application. This App is counting your Working Hours");
          await LocationManager.startTracking(body['gps_accuracy']);
        }
        await getTodayAttendance();

        notifyListeners();
      }
    } catch (e) {
      Toaster.error('Unable to parse data',
          gravity: ToastGravity.CENTER, error: "$e");
    }
  }

  Future<void> attemptCheckIn(BuildContext context, List<Address> userAddress,
      Position userLocation, File photoFile, String shopId) async {
    try {
      var data = {
        'punched_location': userAddress.first.addressLine,
        'customer_id': shopId,
        'punched_geo_location':
            "${userLocation.latitude.toString()},${userLocation.longitude.toString()}",
        'attachment':
            photoFile != null ? base64Encode(photoFile.readAsBytesSync()) : '',
      };

      var res = await Network().postData(data, "visits");
      var body = json.decode(res.body);
      if (res.statusCode == 200) {
        String message = body['message'];
        switch (body['code']) {
          case "0":
            //success
            await _showDialog(context, message, rightTimeImagePath,
                rightTimeText, rightColor);
            break;
          case "3":
            //far
            await _showDialog(
                context, message, farImagePath, farText, farColor);
            break;

          case "4":
            //wait timer
            await _showDialog(
                context, message, lateTimeImagePath, waitText, farColor);
            break;

          case "5":
            //Is Punch In
            await _showDialog(
                context, message, orderHistoryImg, punchStateText, farColor);
            break;

          case "6":
            //Multi punch
            await _showDialog(
                context, message, orderHistoryImg, multiVisitText, farColor);
            break;
        }

        notifyListeners();
      }
    } catch (e) {
      Toaster.error("Unable to parse data", error: "$e");
    }
  }

  Future<void> attemptRioCheckIn(
      BuildContext context,
      List<Address> userAddress,
      Position userLocation,
      File photoFile,
      String latLong) async {
    String area = latLong.replaceAll("LatLng(", "");
    area = area.replaceAll(")", "");
    // print(area);
    // print(area.length);

    try {
      var data = {
        'selected_location': area,
        'punched_location': userAddress.first.addressLine,
        'customer_id': '-1',
        'punched_geo_location':
            "${userLocation.latitude.toString()},${userLocation.longitude.toString()}",
        'attachment':
            photoFile != null ? base64Encode(photoFile.readAsBytesSync()) : '',
      };

      var res = await Network().postData(data, "visits");
      var body = json.decode(res.body);
      //print(body);
      if (res.statusCode == 200) {
        String message = body['message'];
        switch (body['code']) {
          case "0":
            //success
            await _showDialog(context, message, rightTimeImagePath,
                rightTimeText, rightColor);
            break;
          case "3":
            //far
            await _showDialog(
                context, message, farImagePath, farText, farColor);
            break;

          case "4":
            //wait timer
            await _showDialog(
                context, message, lateTimeImagePath, waitText, farColor);
            break;

          case "5":
            //Is Punch In
            await _showDialog(
                context, message, orderHistoryImg, punchStateText, farColor);
            break;

          case "6":
            //Multi punch
            await _showDialog(
                context, message, orderHistoryImg, multiVisitText, farColor);
            break;
        }

        notifyListeners();
      }

      // else {
      //   //print(res.statusCode.toString());
      //
      //   _showDialog(context, "Failed", farImagePath,
      //       'Something went wrong On server', Colors.red);
      // }
    } catch (e) {
      Toaster.error("Unable to parse data", error: "$e");
    }
  }

  void showConfirmationDialog(BuildContext context, String text) {
    // Create AlertDialog
    AlertDialog alert = AlertDialog(
      title: const Text("Location Tracking Status"),
      //alignment: Alignment.center,
      content: SizedBox(
        height: MediaQuery.of(context).size.height / 5,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
            child: Text(
              text,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
      contentPadding: EdgeInsets.zero,
      actions: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          width: double.infinity,
          height: 40,
          child: ElevatedButton(
            child: const Text('CLOSE'),
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ],
    );

    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }

  Future<void> _showDialog(BuildContext context, String message,
      String imagePath, String condition, Color color) async {
    showModalBottomSheet(
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.0))),
      context: context,
      builder: (BuildContext context) {
        return SizedBox(
          height: 320,
          child: Center(
            child: Column(
              children: [
                Image.asset(
                  imagePath,
                  height: 180,
                  width: 242,
                ),
                Text(
                  condition,
                  style: popUpHeader.copyWith(color: color),
                ),
                const SizedBox(
                  height: 8,
                ),
                SizedBox(
                  width: 220,
                  child: Text(
                    message,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    style: txtThinStyle.copyWith(color: Colors.black54),
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                SizedBox(
                  width: 280,
                  height: 45,
                  child: ElevatedButton(
                    child: const Text('CLOSE'),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
