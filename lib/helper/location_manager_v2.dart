import 'dart:async';

import 'package:geolocator/geolocator.dart';

class LocationManagerV2 {
  static LocationSettings locationSettings;
  static StreamSubscription<Position> positionStream;
  static startTracking() {
    locationSettings = AndroidSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 5,
        forceLocationManager: true,
        intervalDuration: const Duration(seconds: 10),
        //(Optional) Set foreground notification config to keep the app alive
        //when going to the background
        foregroundNotificationConfig: const ForegroundNotificationConfig(
          notificationText:
              "Example app will continue to receive your location even when you aren't using it",
          notificationTitle: "Running in Background",
          enableWakeLock: true,
        ));
    positionStream =
        Geolocator.getPositionStream(locationSettings: locationSettings)
            .listen((Position position) {
      // print(position == null
      //     ? 'Unknown'
      //     : 'location ${position.latitude.toString()}, ${position.longitude.toString()}');
    });
  }

  static stopTracking() {
    Geolocator.getPositionStream(locationSettings: locationSettings)
        .listen((Position position) {})
        .cancel();
  }
}
