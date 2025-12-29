import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

class NetworkChecker {
  static final NetworkChecker _instance = NetworkChecker._internal();
  factory NetworkChecker() => _instance;
  NetworkChecker._internal();

  bool isConnected = true;

  StreamSubscription? _subscription;

  void initialize() {
    _subscription = Connectivity().onConnectivityChanged.listen(_updateStatus);
  }

  Future<void> _updateStatus(List<ConnectivityResult> result) async {
    final hasInternet = await InternetConnectionChecker().hasConnection;

    isConnected = hasInternet;

    if (kDebugMode) {
      print("Internet connected: $hasInternet");
    }
  }

  Future<bool> checkNow() async {
    final hasInternet = await InternetConnectionChecker().hasConnection;
    isConnected = hasInternet;
    return hasInternet;
  }

  void dispose() {
    _subscription?.cancel();
  }
}
