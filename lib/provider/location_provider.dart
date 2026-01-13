import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geocoder/geocoder.dart';
import 'package:geolocator/geolocator.dart';
import 'package:tracking_system/helper/location_manager.dart';
import '../helper/toaster.dart';
import 'package:flutter/cupertino.dart';

class LocationProvider with ChangeNotifier {
  bool isLoading = false;
  Position userLocation;
  List<Address> userAddress = [];

  Future<void> getUserLocation() async {
    if (isLoading) {
      return;
    }
    bool status = await LocationManager.isLocationEnabled();
    if (status) {
      try {
        isLoading = true;
        userLocation =
            await Geolocator.getCurrentPosition().catchError((error) {
          Toaster.error("GPS data fetching error");
          userAddress = [];
          userLocation = null;
          isLoading = false;
        });
        if (userLocation != null) {
          final coordinates =
              Coordinates(userLocation.latitude, userLocation.longitude);
          userAddress =
              await Geocoder.local.findAddressesFromCoordinates(coordinates);
        }
        isLoading = false;
      } catch (e) {
        isLoading = false;
        Toaster.error('Something went wrong',error: "$e");
      }
    } else {
      //print("GPS Permission Issue");
      Toaster.error('GPS Permission Denied');
    }
    notifyListeners();
  }
}
