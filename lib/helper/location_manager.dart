import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:geocoder/geocoder.dart';
import 'package:intl/intl.dart';
import 'package:location/location.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tracking_system/model/UserTrail.dart';
import 'dart:math';

import '../network/network.dart';

class LocationManager {
  static int _last_time = 0;
  static int _last_update_time = 0;
  static Location location = Location();
  static int _interval = 1000 * 17; // 17 seconds
  static int _update_interval = 1000 * 60 * 10; //10 mins
  static double _distanceFilter = 10; //10 meter
  static String subtitle = "";

  static Future<bool> isLocationEnabled() async {
    bool status = false;
    bool _serviceEnabled;

    PermissionStatus _permissionGranted;

    if (location == null) {
      location = Location();
    }

    _permissionGranted = await location.hasPermission();
    if (_permissionGranted == PermissionStatus.denied) {
      _permissionGranted = await location.requestPermission();
      if (_permissionGranted != PermissionStatus.denied) {
        status = false;
      }
    }

    _serviceEnabled = await location.serviceEnabled();
    if (!_serviceEnabled) {
      _serviceEnabled = await location.requestService();
      if (!_serviceEnabled) {
        status = false;
      } else {
        status = true;
      }
    }
    status = true;
    getLastTracking();
    return status;
  }

  static startTracking(String accuracy) {
    //Location setting
    location.changeSettings(
      accuracy: getGPSAccuracy(accuracy),
      interval: _interval,
      distanceFilter: _distanceFilter,
    );
    //location notification
    location.changeNotificationOptions(
      onTapBringToFront: true,
      title: "FFT Running",
      subtitle: subtitle,
      channelName: "fft-notification-channel",
      description: "This is fft backgound notification service",
    );

    location.onLocationChanged.listen((LocationData currentLocation) {
      int _currentTime = DateTime.now().millisecondsSinceEpoch;
      //Get Location
      if (_currentTime - _last_time > _interval) {
        writeTrailLocal(currentLocation);
        _last_time = _currentTime;
      }
      //Update location to server
      if (_currentTime - _last_update_time > _update_interval) {
        debugPrint("Updated");
        updateUserLocation();
        _last_update_time = _currentTime;
        subtitle =
            "Last update: ${DateFormat('yyyy-MM-dd h:mm a').format(DateTime.now())}";
        //location notification
        location.changeNotificationOptions(
          onTapBringToFront: true,
          title: "FFT Running",
          subtitle: subtitle,
          channelName: "fft-notification-channel",
          description: "This is fft backgound notification service",
        );
      }
    });
    location.enableBackgroundMode(enable: true);
    _setTracking(true);
  }

  static requestAlwaysOnePermission(bool status) {
    location.enableBackgroundMode(enable: status);
  }

  static stopTracking() {
    location.enableBackgroundMode(enable: false);
    _setTracking(false);
  }

 static LocationAccuracy getGPSAccuracy(String accuracy) {
    switch (accuracy) {
      case 'powerSave':
        return LocationAccuracy.powerSave;
      case 'low':
        return LocationAccuracy.low;
      case 'balanced':
        return LocationAccuracy.balanced;
      case 'high':
        return LocationAccuracy.high;
      case 'navigation':
        return LocationAccuracy.navigation;
      case 'reduced':
        return LocationAccuracy.reduced;
      default:
        return LocationAccuracy.high;
    }
  }

  static writeTrailLocal(LocationData locationData) async {
    // if (locationData.speed <= 0) {
    //   return;
    // }
    try {
      UserTrail userTrail = await UserTrail.last();
      // final coordinates =
      //     Coordinates(locationData.latitude, locationData.longitude);
      // final address =
      //     await Geocoder.local.findAddressesFromCoordinates(coordinates);

      if (userTrail != null) {
        List<String> latlon = userTrail.geoLocation.split(',');
        if (getDistanceFromLatLonInM(
                locationData.latitude,
                locationData.longitude,
                double.parse(latlon[0]),
                double.parse(latlon[1])) <
            _distanceFilter) {
          return;
        }
      }
      DateTime now = DateTime.now();
      String formattedDate = DateFormat('yyyy-MM-dd h:mm:ss').format(now);
      //print(formattedDate);
      UserTrail.create(UserTrail(
          datetime: formattedDate,
          //address: address.first.addressLine,
          address: 'N/A',
          geoLocation:
              "${locationData.latitude.toString()},${locationData.longitude.toString()}"));
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  static updateUserLocation() async {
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

  static getLastTracking() async {
    SharedPreferences localStorage = await SharedPreferences.getInstance();
    if (localStorage.getBool('is_tracking') != null &&
        localStorage.getBool('is_tracking') == true) {
      startTracking('high');
    }
  }

  static _setTracking(bool status) async {
    SharedPreferences localStorage = await SharedPreferences.getInstance();
    localStorage.setBool('is_tracking', status);
  }

  static getDistanceFromLatLonInM(lat1, lon1, lat2, lon2) {
    var R = 6371; // Radius of the earth in km
    var dLat = deg2rad(lat2 - lat1); // deg2rad below
    var dLon = deg2rad(lon2 - lon1);
    var a = sin(dLat / 2) * sin(dLat / 2) +
        cos(deg2rad(lat1)) * cos(deg2rad(lat2)) * sin(dLon / 2) * sin(dLon / 2);
    var c = 2 * atan2(sqrt(a), sqrt(1 - a));
    var d = (R * c) * 1000; // Distance in m
    return d;
  }

  static deg2rad(deg) {
    return deg * (pi / 180);
  }
}
