import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tracking_system/Themes/customTheme.dart';
import 'package:tracking_system/db/database.dart';
import 'package:tracking_system/firebase/fcm.dart';
import 'package:tracking_system/provider/attendence_provider.dart';
import 'package:tracking_system/provider/cart_provider.dart';
import 'package:tracking_system/provider/internet_provider.dart';
import 'package:tracking_system/provider/leave_provider.dart';
import 'package:tracking_system/provider/location_provider.dart';
import 'package:tracking_system/provider/notice_provider.dart';
import 'package:tracking_system/provider/product_provider.dart';
import 'package:tracking_system/provider/route_plan_provider.dart';
import 'package:tracking_system/provider/salary_provider.dart';
import 'package:tracking_system/provider/task_provider.dart';
import 'package:tracking_system/provider/user_provider.dart';
import 'package:tracking_system/router/app_route.dart';
import 'dart:async';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  FCM.Init();
  FFTDatabase.instance;
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(create: (_) => InternetProvider()),
    ChangeNotifierProvider(create: (_) => NoticeProvider()),
    ChangeNotifierProvider(create: (_) => AttendanceProvider()),
    ChangeNotifierProvider(create: (_) => RoutePlanProvider()),
    ChangeNotifierProvider(create: (_) => UserProvider()),
    ChangeNotifierProvider(create: (_) => SalaryProvider()),
    ChangeNotifierProvider(create: (_) => TaskProvider()),
    ChangeNotifierProvider(create: (_) => LeaveProvider()),
    ChangeNotifierProvider(create: (_) => ProductProvider()),
    ChangeNotifierProvider(create: (_) => CartProvider()),
    ChangeNotifierProvider(create: (_) => LocationProvider()),
  ], child: MyApp()));
}

class MyApp extends StatelessWidget {
  // This widget is the root of your application.
  final AppRouter _appRouter = AppRouter();
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: CustomTheme.lightTheme,
      onGenerateRoute: _appRouter.onGenerateRoute,
    );
  }
}
