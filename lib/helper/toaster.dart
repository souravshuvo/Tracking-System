import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter/material.dart';

class Toaster {
  static bool readyToDebug = false;
  static bool debug = false;
  static void success(String message,
      {fontSize = 16.0,
      fontColor = Colors.white,
      gravity = ToastGravity.CENTER}) {
    Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_LONG,
        gravity: gravity,
        backgroundColor: Colors.green,
        textColor: fontColor,
        fontSize: fontSize);
  }

  static void error(String message,
      {fontSize = 16.0,
      fontColor = Colors.white,
      gravity = ToastGravity.CENTER,
      error = 'Error!!'}) {
    Fluttertoast.showToast(
        msg: debug ? error : message,
        toastLength: Toast.LENGTH_LONG,
        gravity: gravity,
        backgroundColor: Colors.red,
        textColor: fontColor,
        fontSize: fontSize);
  }

  static setReadyTodebug() {
    readyToDebug = !readyToDebug;
    if (!readyToDebug) {
      if (debug) {
        debug = false;
        Toaster.error("Debug mode disable");
      }
    }
  }

  static setDebug() {
    if (readyToDebug) {
      debug = !debug;
      if (debug) {
        Toaster.success("Debug mode enable");
      } else {
        Toaster.error("Debug mode disable");
      }
    }
  }
}
