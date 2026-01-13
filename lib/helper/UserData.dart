import 'package:shared_preferences/shared_preferences.dart';
import 'package:tracking_system/helper/graph.dart';
import 'package:tracking_system/helper/toaster.dart';

import 'location_manager.dart';

class UserData {
  static GraphData graph = GraphData();
  static bool isLogin = false;
  static String name = '';
  static String email = '';
  static String mobile = '';
  static String employee_id = '';
  static String company = '';
  static String department = '';
  static String designation = '';
  static String lastPunchedStatus = '';
  static String profilePicture = '';
  static String shop = '';
  static String address = '';
  static double lat;
  static double long;
  static bool isLoading = false;
  static bool punchFromAnywhere = false;

  static bool orderIsEnable = false,
      trackIsEnable = false,
      surveyIsEnable = false,
      leaveIsEnable = false;

  static Future<void> init() async {
    SharedPreferences localStorage = await SharedPreferences.getInstance();
    try {
      isLogin = localStorage.getBool('isLogin');
      name = localStorage.getString('name');
      email = localStorage.getString('email');
      mobile = localStorage.getString('mobile');
      employee_id = localStorage.getString('employee_id');
      company = localStorage.getString('company');
      department = localStorage.getString('department');
      designation = localStorage.getString('designation');
      lastPunchedStatus = localStorage.getString('lastPunchedStatus');
      profilePicture = localStorage.getString('profilePicture');
      shop = localStorage.getString('shop');
      address = localStorage.getString('address');
      punchFromAnywhere = localStorage.getBool('punchFromAnywhere');
      orderIsEnable = localStorage.getBool('orderIsEnable');
      leaveIsEnable = localStorage.getBool('leaveIsEnable');
      surveyIsEnable = localStorage.getBool('surveyIsEnable');
      trackIsEnable = localStorage.getBool('trackIsEnable');
    } catch (e) {
      //print("Failed init : ${e.toString()}");
      Toaster.error('Failed to fetch data from server', error: "$e");
      isLogin = false;
    }
  }

  static Future<void> destroyer() async {
    SharedPreferences localStorage = await SharedPreferences.getInstance();
    localStorage.remove('isLogin');
    localStorage.remove('name');
    localStorage.remove('email');
    localStorage.remove('mobile');
    localStorage.remove('employee_id');
    localStorage.remove('department');
    localStorage.remove('designation');
    localStorage.remove('punchStatus');
    localStorage.remove('lastPunchedStatus');
    localStorage.remove('profilePicture');
    localStorage.remove('shop');
    localStorage.remove('offDay');
    localStorage.remove('workStartTime');
    localStorage.remove('address');
    localStorage.remove('punchFromAnywhere');
    localStorage.remove('company');
    localStorage.remove('token');
    localStorage.remove('orderIsEnable');
    localStorage.remove('trackIsEnable');
    localStorage.remove('surveyIsEnable');
    localStorage.remove('leaveIsEnable');
    LocationManager.stopTracking();
  }
}
