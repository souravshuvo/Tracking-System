import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

import '../widgets/fft_widget.dart';

class InternetProvider with ChangeNotifier {
  FFTState _state;
  bool isDeviceConnected = true;
  ConnectivityResult connectionStatus = ConnectivityResult.none;
  final Connectivity _connectivity = Connectivity();
  StreamSubscription<ConnectivityResult> _connectivitySubscription;
  init(FFTState state) {
    _state = state;
    if(_connectivitySubscription == null){
      initConnectivity();
      _connectivitySubscription =
          _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
    }

  }
  // Platform messages are asynchronous, so we initialize in an async method.
  Future<void> initConnectivity() async {
     ConnectivityResult result;
    try {
      result = await _connectivity.checkConnectivity();
    } on PlatformException catch (e) {
      return;
    }
    if (!_state.mounted) {
      return Future.value(null);
    }
     notifyListeners();
    return _updateConnectionStatus(result);
  }

  Future<void> _updateConnectionStatus(ConnectivityResult result) async {
    connectionStatus = result;
    if(result != ConnectivityResult.none) {
      isDeviceConnected = await InternetConnectionChecker().hasConnection;
    }else{
      isDeviceConnected = false;
    }
    notifyListeners();
  }

  stop() {
    _connectivitySubscription.cancel();
  }
}
