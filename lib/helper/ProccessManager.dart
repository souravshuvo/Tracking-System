import 'dart:convert';
import 'dart:ffi';

import 'package:flutter_background_service/flutter_background_service.dart';
import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_background_service_android/flutter_background_service_android.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoder/geocoder.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tracking_system/network/network.dart';

import '../model/UserTrail.dart';
import 'UserData.dart';

class ProccessManager {
  static const notificationChannelName = 'FFT BACKGROUND SERVICE';
  static const notificationChannelId = 'fft_foreground';
  static const notificationId = 888;

  static startTracking() async {
    await _setTracking(true);
    initializeService();
    // FlutterBackgroundService().invoke("setAsBackground");
    FlutterBackgroundService().invoke("setAsForeground");
  }

  static Future<Void> stopTracking() async {
    try {
      await _setTracking(false);
      final service = FlutterBackgroundService();
      service.invoke("stopService");
    } catch (e) {
      debugPrint("service stopping : $e");
    }
  }

  static resumeTracking() async {
    final service = FlutterBackgroundService();
    var isRunning = await service.isRunning();
    if (!isRunning) {
      service.startService();
    }
  }

  static getTracking() async {
    SharedPreferences localStorage = await SharedPreferences.getInstance();
    if (localStorage.getBool('is_tracking') != null &&
        localStorage.getBool('is_tracking') == true) {
      resumeTracking();
    } else if (UserData.lastPunchedStatus == 'IN') {
      startTracking();
    } else {
      stopTracking();
    }
  }

  static _setTracking(bool status) async {
    SharedPreferences localStorage = await SharedPreferences.getInstance();
    localStorage.setBool('is_tracking', status);
  }

  static Future<void> initializeService() async {
    final service = FlutterBackgroundService();
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      notificationChannelId, // id
      notificationChannelName, // title
      description:
          'This channel is used for important notifications.', // description
      importance: Importance.low, // importance must be at low or higher level
    );

    final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
        FlutterLocalNotificationsPlugin();

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);

    await service.configure(
      androidConfiguration: AndroidConfiguration(
        onStart: onStart,
        autoStart: true,
        isForegroundMode: true,
        autoStartOnBoot: true,
        notificationChannelId: notificationChannelId,
        initialNotificationTitle: 'Field Force Tracking',
        initialNotificationContent: 'Tracking Service running',
        foregroundServiceNotificationId: notificationId,
      ),
    );

    service.startService();
  }

  static void onStart(ServiceInstance service) async {
    DartPluginRegistrant.ensureInitialized();

    /// OPTIONAL when use custom notification
    final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
        FlutterLocalNotificationsPlugin();

    if (service is AndroidServiceInstance) {
      service.on('setAsForeground').listen((event) {
        service.setAsForegroundService();
      });

      service.on('setAsBackground').listen((event) {
        service.setAsBackgroundService();
      });
    }
    service.on('stopService').listen((event) {
      service.stopSelf();
    });

    // bring to foreground
    Timer.periodic(const Duration(seconds: 30), (timer) async {
      String notificationTitle = "Field Force Tracking";
      String notificationSubTitle = "Tracking Service running";
      SharedPreferences localStorage = await SharedPreferences.getInstance();
      if (localStorage.getBool('is_tracking') == null &&
          localStorage.getBool('is_tracking') == false) {
        service.stopSelf();
      }
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (serviceEnabled) {
        Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.bestForNavigation,
        );
        debugPrint("Lat: ${position.latitude} and lon: ${position.longitude}");
        writeTrailLocal(position);
      } else {
        notificationTitle = "Tracking Service Paused";
        notificationSubTitle = "GPS Unavailable";
      }
      if (service is AndroidServiceInstance) {
        if (!await service.isForegroundService()) {
          flutterLocalNotificationsPlugin.show(
            notificationId,
            notificationTitle,
            notificationSubTitle,
            const NotificationDetails(
              android: AndroidNotificationDetails(
                notificationChannelId,
                notificationChannelName,
                icon: 'ic_bg_service_small',
                ongoing: true,
              ),
            ),
          );
        }
      }
    });

    Timer.periodic(const Duration(minutes: 10), (timer) async {
      _updateUserLocation();
    });
  }

  static writeTrailLocal(Position locationData) async {
    try {
      UserTrail userTrail = await UserTrail.last();
      final coordinates =
          Coordinates(locationData.latitude, locationData.longitude);
      final address =
          await Geocoder.local.findAddressesFromCoordinates(coordinates);
      if (userTrail != null) {
        List<String> latlon = userTrail.geoLocation.split(',');
        if (Geolocator.distanceBetween(
                locationData.latitude,
                locationData.longitude,
                double.parse(latlon[0]),
                double.parse(latlon[1])) <
            5) {
          return;
        }
      }
      DateTime now = DateTime.now();
      String formattedDate = DateFormat('yyyy-MM-dd h:mm a').format(now);
      UserTrail.create(UserTrail(
          datetime: formattedDate,
          address: address.first.addressLine,
          geoLocation:
              "${locationData.latitude.toString()},${locationData.longitude.toString()}"));
    } catch (e) {
      debugPrint("Failed to write trail:$e");
    }
  }

  static _updateUserLocation() async {
    try {
      List<UserTrail> data = await UserTrail.getData();
      //data = List.from(data.reversed);
      var res = await Network().postData(data, 'update-user-location');
      var body = json.decode(res.body);
      if (res.statusCode == 200) {
        UserTrail.clear();
        debugPrint("Location Updated");
      }
    } catch (e) {
      debugPrint("Location Updated Error: " + e.toString());
    }
  }
}
