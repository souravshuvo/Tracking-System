import 'package:flutter/material.dart';
import 'package:tracking_system/constants.dart';
import 'package:tracking_system/helper/UserData.dart';
import 'package:tracking_system/model/visit_model.dart';
import 'package:tracking_system/network/network.dart';
import 'package:tracking_system/pages/PGP_page.dart';
import 'package:tracking_system/pages/contact_page.dart';
import 'package:tracking_system/pages/leave_page.dart';
import 'package:tracking_system/pages/login_page.dart';
import 'package:tracking_system/pages/punch_history.dart';
import 'package:tracking_system/pages/salary_management.dart';
import 'package:tracking_system/pages/tour_management.dart';
import 'package:tracking_system/pages/visit_history.dart';
import 'Hrs_management.dart';
import 'order_management.dart';
import 'package:tracking_system/widgets/fft_widget.dart';

class ProfilePage extends StatefulWidget {
  static const String routeName = '/profilePage';
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool off = true;
  @override
  void dispose() {
    // TODO: implement dispose
    //print("Profile Page Disposed");
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FFT(
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: const Text(
            'Profile',
          ),
        ),
        body: SingleChildScrollView(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: Column(
                      children: [
                        CircleAvatar(
                          backgroundImage: UserData.profilePicture !=
                                  '${Network().getSiteUrl()}NO'
                              ? NetworkImage(UserData.profilePicture,
                                  scale: 0.2)
                              : const AssetImage('assets/image/user.png'),
                          radius: 35,
                          backgroundColor: Colors.transparent,
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        Text(UserData.name, style: txtBigStyle),
                      ],
                    ),
                  ),
                  Divider(
                    color: Colors.grey.shade200,
                    thickness: 1,
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.account_circle,
                        color: Theme.of(context).bottomAppBarColor,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        UserData.designation,
                        style: txtProfileStyle,
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      Icon(
                        Icons.email,
                        color: Theme.of(context).bottomAppBarColor,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        UserData.email,
                        style: txtProfileStyle,
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      Icon(
                        Icons.phone,
                        color: Theme.of(context).bottomAppBarColor,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        UserData.mobile,
                        style: txtProfileStyle,
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        color: Theme.of(context).bottomAppBarColor,
                      ),
                      const SizedBox(width: 10),
                      Flexible(
                        child: Text(
                          UserData.address,
                          style: txtProfileStyle,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      Icon(
                        Icons.work,
                        color: Theme.of(context).bottomAppBarColor,
                      ),
                      const SizedBox(width: 10),
                      Flexible(
                        child: Text(
                          UserData.company,
                          style: txtProfileStyle,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: <Widget>[
                      Icon(
                        Icons.store,
                        color: Theme.of(context).bottomAppBarColor,
                      ),
                      const SizedBox(width: 10),
                      Flexible(
                        child: Text(
                          UserData.shop,
                          style: txtProfileStyle,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Divider(
              color: Colors.grey.shade200,
              thickness: 1,
            ),
            UserData.orderIsEnable
                ? ListTile(
                    horizontalTitleGap: 0.0,
                    leading: Icon(Icons.shopping_bag,
                        size: 25, color: Theme.of(context).bottomAppBarColor),
                    title: Text(
                      'Order Management',
                      style: txtProfileHeaderStyle,
                    ),
                    trailing: Icon(Icons.arrow_forward_ios_rounded,
                        size: 20, color: Theme.of(context).bottomAppBarColor),
                    onTap: () {
                      Navigator.pushNamed(context, OrderManagement.routeName);
                    },
                  )
                : Container(),
            UserData.leaveIsEnable
                ? ListTile(
                    horizontalTitleGap: 0.0,
                    leading: Icon(Icons.settings,
                        size: 25, color: Theme.of(context).bottomAppBarColor),
                    title: Text(
                      'Leave Management',
                      style: txtProfileHeaderStyle,
                    ),
                    trailing: Icon(Icons.arrow_forward_ios_rounded,
                        size: 20, color: Theme.of(context).bottomAppBarColor),
                    onTap: () {
                      Navigator.pushNamed(context, Leave.routeName);
                    },
                  )
                : Container(),
            off
                ? ListTile(
                    horizontalTitleGap: 0.0,
                    leading: Icon(Icons.people,
                        size: 25, color: Theme.of(context).bottomAppBarColor),
                    title: Text(
                      'Late Management',
                      style: txtProfileHeaderStyle,
                    ),
                    trailing: Icon(Icons.arrow_forward_ios_rounded,
                        size: 20, color: Theme.of(context).bottomAppBarColor),
                    onTap: () {
                      Navigator.pushNamed(context, Hrs.routeName);
                    },
                  )
                : Container(),
            ListTile(
              horizontalTitleGap: 0.0,
              leading: Icon(Icons.webhook_sharp,
                  size: 25, color: Theme.of(context).bottomAppBarColor),
              title: Text(
                'Tour Management',
                style: txtProfileHeaderStyle,
              ),
              trailing: Icon(Icons.arrow_forward_ios_rounded,
                  size: 20, color: Theme.of(context).bottomAppBarColor),
              onTap: () {
                Navigator.pushNamed(context, TourPage.routeName);
              },
            ),
            UserData.surveyIsEnable
                ? ListTile(
                    horizontalTitleGap: 0.0,
                    leading: Icon(Icons.query_stats_sharp,
                        size: 25, color: Theme.of(context).bottomAppBarColor),
                    title: Text(
                      'Survey',
                      style: txtProfileHeaderStyle,
                    ),
                    trailing: Icon(Icons.arrow_forward_ios_rounded,
                        size: 20, color: Theme.of(context).bottomAppBarColor),
                    onTap: () {
                      //Navigator.pushNamed(context, Leave.routeName);
                    },
                  )
                : Container(),
            ListTile(
              horizontalTitleGap: 0.0,
              leading: Icon(Icons.touch_app_outlined,
                  size: 25, color: Theme.of(context).bottomAppBarColor),
              title: Text(
                'Punch History',
                style: txtProfileHeaderStyle,
              ),
              trailing: Icon(Icons.arrow_forward_ios_rounded,
                  size: 20, color: Theme.of(context).bottomAppBarColor),
              onTap: () {
                Navigator.pushNamed(context, PunchHistory.routeName);
              },
            ),
            ListTile(
              horizontalTitleGap: 0.0,
              leading: Icon(Icons.run_circle_outlined,
                  size: 25, color: Theme.of(context).bottomAppBarColor),
              title: Text(
                'Visit History',
                style: txtProfileHeaderStyle,
              ),
              trailing: Icon(Icons.arrow_forward_ios_rounded,
                  size: 20, color: Theme.of(context).bottomAppBarColor),
              onTap: () {
                Navigator.pushNamed(context, VisitHistory.routeName);
              },
            ),
            !off
                ? ListTile(
                    horizontalTitleGap: 0.0,
                    leading: Icon(Icons.attach_money_rounded,
                        size: 25, color: Theme.of(context).bottomAppBarColor),
                    title: Text(
                      'Salary Status',
                      style: txtProfileHeaderStyle,
                    ),
                    trailing: Icon(Icons.arrow_forward_ios_rounded,
                        size: 20, color: Theme.of(context).bottomAppBarColor),
                    onTap: () {
                      Navigator.pushNamed(context, Salary.routeName);
                    },
                  )
                : Container(),
            off
                ? ListTile(
                    horizontalTitleGap: 0.0,
                    leading: Icon(Icons.people,
                        size: 25, color: Theme.of(context).bottomAppBarColor),
                    title: Text(
                      'PGP',
                      style: txtProfileHeaderStyle,
                    ),
                    trailing: Icon(Icons.arrow_forward_ios_rounded,
                        size: 20, color: Theme.of(context).bottomAppBarColor),
                    onTap: () {
                      Navigator.pushNamed(context, PGP.routeName);
                    },
                  )
                : Container(),
            ListTile(
              horizontalTitleGap: 0.0,
              leading: Icon(Icons.change_circle,
                  color: Theme.of(context).bottomAppBarColor),
              title: Text(
                'Change Password',
                style: txtProfileHeaderStyle,
              ),
              trailing: Icon(Icons.arrow_forward_ios_rounded,
                  size: 20, color: Theme.of(context).bottomAppBarColor),
              onTap: () {
                Navigator.of(context).pushNamed('/passChange');
              },
            ),
            ListTile(
                horizontalTitleGap: 0.0,
                leading: Icon(Icons.info,
                    size: 25, color: Theme.of(context).bottomAppBarColor),
                title: Text(
                  'Info',
                  style: txtProfileHeaderStyle,
                ),
                trailing: Icon(Icons.arrow_forward_ios_rounded,
                    size: 20, color: Theme.of(context).bottomAppBarColor),
                onTap: () {
                  Navigator.pushNamed(context, ContactPage.routeName);
                }),
            ListTile(
              horizontalTitleGap: 0.0,
              leading: Icon(Icons.logout,
                  size: 25, color: Theme.of(context).bottomAppBarColor),
              title: Text(
                'logout',
                style: txtProfileHeaderStyle,
              ),
              trailing: Icon(Icons.arrow_forward_ios_rounded,
                  size: 20, color: Theme.of(context).bottomAppBarColor),
              onTap: () {
                UserData.destroyer();
                Navigator.of(context)
                    .pushNamedAndRemoveUntil(Login.routeName, (route) => false);
              },
            )
          ]),
        ),
      ),
    );
  }
}
