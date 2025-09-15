import 'package:flutter/material.dart';

class RouteProvider extends ChangeNotifier {
  bool routedProfile = false;
  bool routedSearch = false;
  String? argSearch;

  goToProfile() async {
    routedProfile = true;
    notifyListeners();
  }

  goToSearch({required String arg}) async {
    routedSearch = true;
    argSearch = arg;
    notifyListeners();
  }
}
