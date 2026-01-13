import 'package:flutter/material.dart';
import 'package:tracking_system/pages/Hrs_management.dart';
import 'package:tracking_system/pages/PGP_page.dart';
import 'package:tracking_system/pages/contact_page.dart';
import 'package:tracking_system/pages/home_page.dart';
import 'package:tracking_system/pages/punch_history.dart';
import 'package:tracking_system/pages/salary_management.dart';
import 'package:tracking_system/pages/survey_page.dart';
import 'package:tracking_system/pages/task_today_page.dart';
import 'package:tracking_system/pages/visit_history.dart';
import '../../bottomNavBar.dart';
import '../../pages/leave_page.dart';
import '../../pages/login_page.dart';
import '../../pages/password_change_form.dart';
import '../../pages/profile_page.dart';
import '../../pages/zone_page.dart';
import '../pages/order_management.dart';
import '../pages/tour_management.dart';

class AppRouter {
  Route onGenerateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => Login());

        break;
      case '/bottom_nav_bar':
        return MaterialPageRoute(builder: (_) => BottomNavBar());
        break;

      case '/home':
        return MaterialPageRoute(builder: (_) => HomePage());
        break;

      case '/leave':
        return MaterialPageRoute(builder: (_) => Leave());
        break;

      case '/hrs':
        return MaterialPageRoute(builder: (_) => Hrs());
        break;

      case '/pgp':
        return MaterialPageRoute(builder: (_) => PGP());
        break;

      // case '/surveyPage':
      //   return MaterialPageRoute(builder: (_) => Survey());
      //   break;

      case '/punchHistory':
        return MaterialPageRoute(builder: (_) => PunchHistory());
        break;

      case '/visitHistory':
        return MaterialPageRoute(builder: (_) => VisitHistory());
        break;

      case '/passChange':
        return MaterialPageRoute(builder: (_) => const PasswordChange());
        break;

      case '/salary':
        return MaterialPageRoute(builder: (_) => Salary());

        break;
      case '/zonePage':
        return MaterialPageRoute(builder: (_) => ZonePage());

        break;

      case '/profilePage':
        return MaterialPageRoute(builder: (_) => ProfilePage());
        break;

      case '/taskTodayPage':
        return MaterialPageRoute(builder: (_) => TaskTodayPage());
        break;

      case '/orderManagement':
        return MaterialPageRoute(builder: (_) => OrderManagement());
        break;

      case '/tourManagement':
        return MaterialPageRoute(builder: (_) => TourPage());
        break;

      case '/contactPage':
        return MaterialPageRoute(builder: (_) => ContactPage());

        break;
      default:
        return null;
    }
  }
}
