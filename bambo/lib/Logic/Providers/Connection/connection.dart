import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

import '../../../Presentation/Component/connecting.dart';

class ConnectionProvider extends ChangeNotifier {
  late StreamSubscription<List<ConnectivityResult>> subscription;

  ConnectionProvider() {
    subscription = Connectivity()
        .onConnectivityChanged
        .listen((List<ConnectivityResult> result) {
      print(result);
      if (!(result.contains(ConnectivityResult.mobile) ||
          result.contains(ConnectivityResult.wifi))) {
        showConnecting();
      } else {
        EasyLoading.dismiss();
      }
    });
  }
}
