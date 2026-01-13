import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:minimize_app/minimize_app.dart';
import 'package:tracking_system/db/database.dart';
import 'package:tracking_system/pages/home_page.dart';
import 'package:tracking_system/pages/profile_page.dart';
import 'package:tracking_system/pages/task_today_page.dart';
import 'package:tracking_system/pages/zone_page.dart';

import 'helper/UserData.dart';

class BottomNavBar extends StatefulWidget {
  static const routeName = '/bottom_nav_bar';

  @override
  _BottomNavBarState createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  List<Map<String, Object>> _pages;
  int _selectedPageIndex = 0;
  //final floating = Floating();
  @override
  void initState() {
    _pages = [
      {
        'page': const HomePage(),
      },
      {
        'page': TaskTodayPage(),
      },
      {
        'page': const ZonePage(),
      },
      {
        'page': ProfilePage(),
      }
    ];

    FFTDatabase.instance.database;
    super.initState();
    //WidgetsBinding.instance.addObserver(this);
  }

  void _selectPage(int index) {
    setState(() {
      _selectedPageIndex = index;
    });
  }

  // @override
  // void didChangeAppLifecycleState(AppLifecycleState lifecycleState) {
  //   if (lifecycleState == AppLifecycleState.inactive) {
  //     float_window();
  //   }
  // }

  // float_window() async {
  //   final canUsePiP = await floating.isPipAvailable;
  //   if (canUsePiP) {
  //     floating.enable(Rational(2,1));
  //   }
  // }

  // @override
  // void dispose() async {
  //   WidgetsBinding.instance.removeObserver(this);
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    return
        // PiPSwitcher(
        // childWhenEnabled:
        //    Container(
        //       decoration: BoxDecoration(
        //           color: Colors.white,
        //           shape: BoxShape.rectangle
        //       ),
        //     child: Image.asset('assets/image/company.png')
        //   ),
        //
        // childWhenDisabled:
        WillPopScope(
      onWillPop: onWillPop,
      child: Scaffold(
        body: _pages[_selectedPageIndex]['page'],
        bottomNavigationBar: BottomAppBar(
          shape: const CircularNotchedRectangle(),
          notchMargin: 0.01,
          clipBehavior: Clip.antiAlias,
          child: SizedBox(
            height: kBottomNavigationBarHeight * 0.98,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(
                  top: BorderSide(
                    color: Theme.of(context).primaryColor,
                    width: 0.5,
                  ),
                ),
              ),
              child: BottomNavigationBar(
                onTap: _selectPage,
                backgroundColor: Theme.of(context).primaryColor,
                unselectedItemColor: Colors.grey.shade500,
                selectedItemColor: Theme.of(context).primaryColor,
                currentIndex: _selectedPageIndex,
                showUnselectedLabels: true,
                items: const [
                  BottomNavigationBarItem(
                      icon: Icon(Icons.home), label: 'Home'),
                  BottomNavigationBarItem(
                      icon: Icon(Icons.task), label: 'Tasks'),
                  BottomNavigationBarItem(
                      icon: Icon(Icons.location_city), label: 'Zone'),
                  BottomNavigationBarItem(
                      icon: Icon(Icons.location_history), label: 'Profile'),
                ],
              ),
            ),
          ),
        ),
        //   ),
      ),
    );
  }

  Future<bool> onWillPop() async {
    return (await showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Are you sure?'),
            content: const Text('Do you want to exit an App'),
            actions: <Widget>[
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('No'),
              ),
              TextButton(
                onPressed: () async {
                  if (UserData.lastPunchedStatus == 'OUT') {
                    exit(0);
                  } else {
                    Navigator.of(context).pop(false);
                    //float_window();
                    MinimizeApp.minimizeApp();
                  }
                },
                child: const Text('Yes'),
              ),
            ],
          ),
        )) ??
        false;
  }
}
