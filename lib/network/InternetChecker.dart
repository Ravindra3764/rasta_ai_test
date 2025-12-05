import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:rasta_ai/utils/app_global.dart';

class InternetChecker {
  late final StreamSubscription<List<ConnectivityResult>> subscription;

  void startMonitoring() {
    subscription = Connectivity().onConnectivityChanged.listen((results) {
      AppGlobal.printLog("results => $results");
      if (results.contains(ConnectivityResult.mobile) ||
          results.contains(ConnectivityResult.wifi) ||
          results.contains(ConnectivityResult.ethernet)) {
        AppGlobal.isInternetAvailable.value = true;
      } else {
        AppGlobal.isInternetAvailable.value = false;
      }
    });
  }

  void stopMonitoring() {
    subscription.cancel();
  }
}
