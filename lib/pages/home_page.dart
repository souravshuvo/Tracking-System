import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tracking_system/helper/location_manager.dart';
import 'package:tracking_system/helper/toaster.dart';
import 'package:tracking_system/provider/attendence_provider.dart';
import 'package:tracking_system/provider/location_provider.dart';
import 'package:tracking_system/provider/notice_provider.dart';
import 'package:tracking_system/widgets/dashboard_section.dart';
import 'package:tracking_system/widgets/refresh.dart';
import 'package:upgrader/upgrader.dart';
import 'package:url_launcher/url_launcher_string.dart';
import '../constants.dart';
import '../firebase/fcm.dart';
import '../helper/UserData.dart';
import '../network/network.dart';
import '../widgets/animated_button.dart';
import '../widgets/fft_widget.dart';
import '../widgets/notice_section.dart';
import '../widgets/punch_section.dart';
import '../widgets/tab_section.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  SharedPreferences localStorage;
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      // You can check if the app has permission here as well, instead of
      // checking if the dialog is displayed or not

      localStorage = await SharedPreferences.getInstance();
      bool isDisplay = localStorage.getBool('isDisplay') ?? false;
      if (!isDisplay) {
        showConfirmationDialog(context);
      }
    });
    getDataFromServer(context);
    // getLastTrackingInfo();

    //print("starting...");
    // ProccessManager.getTracking();
    // initAutoStart();
    FCM.InitUser();
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FFT(
      child: Scaffold(
        appBar: AppBar(
          titleSpacing: 6,
          centerTitle: false,
          leading: Padding(
            padding: const EdgeInsets.only(left: 10),
            child: CircleAvatar(
              backgroundImage:
                  UserData.profilePicture != '${Network().getSiteUrl()}NO'
                      ? NetworkImage(UserData.profilePicture, scale: 0.2)
                      : const AssetImage('assets/image/user.png'),
              radius: 35,
              backgroundColor: Colors.transparent,
            ),
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                UserData.employee_id,
                style: txtHeadline3Style,
              ),
              GestureDetector(
                onDoubleTap: () {
                  setState(() {
                    Toaster.setReadyTodebug();
                  });
                },
                onLongPressUp: () {
                  Toaster.setDebug();
                },
                child: Text(
                  UserData.name,
                  softWrap: true,
                  style: TextStyle(
                    fontSize: 14,
                    letterSpacing: 0.2,
                    overflow: TextOverflow.visible,
                    color: Toaster.readyToDebug ? Colors.red : Colors.white,
                  ),
                ),
              )
            ],
          ),
          actions: [
            IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
            IconButton(
                onPressed: () {
                  _callContact('01322877280', context);
                },
                icon: const Icon(Icons.call)),
            IconButton(
                onPressed: () {
                  _smsContact('01322877280', context);
                },
                icon: const Icon(Icons.email_outlined)),
          ],
        ),
        body: UpgradeAlert(
          upgrader: Upgrader(
            dialogStyle: UpgradeDialogStyle.cupertino,
            showIgnore: false,
            showLater: false,
          ),
          child: PullRefresh(
            onRefresh: (refreshController) async {
              await getDataFromServer(context);
              refreshController.refreshCompleted();
              await context.read<LocationProvider>().getUserLocation();
            },
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  //mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const PunchSection(),
                    //AnimatedButton(),
                    const SizedBox(
                      height: 5,
                    ),
                    if (context.watch<NoticeProvider>().listOfNotice.isNotEmpty)
                      NoticeSection(),
                    const SizedBox(
                      height: 5,
                    ),
                    DashboardSection(),
                    const SizedBox(
                      height: 5,
                    ),
                    const TabSection(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _callContact(String mobile, BuildContext context) async {
    final uri = 'tel:$mobile';
    if (await canLaunchUrlString(uri)) {
      await launchUrlString(uri);
    } else {
      // ScaffoldMessenger.of(context).showSnackBar(
      //     const SnackBar(content: Text('Could not launch application')));
      Toaster.error('Could not launch application');
      throw 'could not launce url';
    }
  }

  void _smsContact(String mobile, BuildContext context) async {
    final uri = 'sms:$mobile';
    if (await canLaunchUrlString(uri)) {
      await launchUrlString(uri);
    } else {
      // ScaffoldMessenger.of(context).showSnackBar(
      //     const SnackBar(content: Text('Could not launch application')));
      Toaster.error('Could not launch application');
      throw 'could not launce url';
    }
  }

  Future<void> getDataFromServer(BuildContext context) async {
    await context.read<NoticeProvider>().getAllNotice();
    //await context.read<TaskProvider>().getAllTask();
    await context.read<AttendanceProvider>().getTodayAttendance();
    if (UserData.lastPunchedStatus == 'IN') {
      await LocationManager.startTracking('high');
    } else {
      await LocationManager.stopTracking();
    }
  }

  Future<void> getLastTrackingInfo() async {
    if (await LocationManager.isLocationEnabled()) {
      await LocationManager.getLastTracking();
    }
  }

  void showConfirmationDialog(BuildContext context) {
    // Create AlertDialog
    AlertDialog alert = AlertDialog(
      title: const Text('Location Permission'),
      alignment: Alignment.center,
      actionsAlignment: MainAxisAlignment.spaceBetween,
      content: const SingleChildScrollView(
          child: Text(
              'DX FFT collects location data to enable Geo Tag based Punch IN/OU (Daily Attendance), Check IN/OUT (Customer site visit validation) & will run on background for Real-time Tracking (During working hours) when the app is always in use or even not in use. ')),
      actions: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          height: 40,
          child: ElevatedButton(
            child: const Text("No"),
            onPressed: () {
              Future.delayed(const Duration(seconds: 3), () {
                localStorage.setBool('isDisplay', false);
                SystemNavigator.pop();
              });

              Navigator.of(context).pop();
              Toaster.error("Please give permission to use our service");
            },
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          height: 40,
          child: ElevatedButton(
            child: const Text("Agree"),
            onPressed: () {
              localStorage.setBool('isDisplay', true);
              Navigator.of(context).pop();
            },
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
}
