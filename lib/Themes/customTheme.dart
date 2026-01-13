import 'package:flutter/material.dart';
import '../utility/hex_color.dart';

class CustomTheme {
  static ThemeData get lightTheme {
    return ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.indigo,
        primaryColor: HexColor('154F9B'),
        applyElevationOverlayColor: true,
        bottomAppBarColor: Colors.grey.shade700,
        backgroundColor: HexColor('E5E5E5'),
        fontFamily: 'Proxima',
        appBarTheme: AppBarTheme(
            centerTitle: true,
            color: HexColor('154F9B'),
            titleTextStyle: const TextStyle(
              fontSize: 24,
            )),
        tabBarTheme: TabBarTheme(
          indicator: BoxDecoration(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(10),
              topRight: Radius.circular(10),
            ),
            color: HexColor('154F9B'),
          ),
          labelColor: Colors.white,
          unselectedLabelColor: Colors.black,
          labelStyle: TextStyle(color: HexColor('F5F5F5')),
          unselectedLabelStyle: TextStyle(color: HexColor('F5F5F5')),
        ),
        bottomAppBarTheme: const BottomAppBarTheme(),
        buttonTheme: const ButtonThemeData(buttonColor: Colors.deepOrange));
  }

  // static ThemeData get darkTheme {
  //   return ThemeData(
  //       primaryColor: CustomColor.darkGrey,
  //       scaffoldBackgroundColor: Colors.black,
  //       fontFamily: 'Montserrat',
  //       textTheme: ThemeData.dark().textTheme,
  //       buttonTheme: ButtonThemeData(
  //         shape:
  //             RoundedRectangleBorder(borderRadius: BorderRadius.circular(18.0)),
  //         buttonColor: CustomColor.lightPurple,
  //       ));
  // }
}
