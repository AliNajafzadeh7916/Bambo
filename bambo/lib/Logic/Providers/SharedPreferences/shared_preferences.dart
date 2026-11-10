import 'package:bambo/Data/Models/province.dart';

import '../../../Data/Models/city.dart';
import '../../../Data/Models/user/session.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Data/App/dynamic_data.dart';

Future saveSession({required Session session}) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setString('session', session.toJson());
  return true;
}

Future<Session?> getSession() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  String? sessionJson = prefs.getString('session');
  if (sessionJson != null) {
    userData.session = Session.fromJson(sessionJson);
  } else {
    userData.session = null;
  }
  return userData.session;
}

Future saveFingerPermission({required bool permissionState}) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setBool('fingerPermission', permissionState);
  return permissionState;
}

Future getFingerPermission() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  return prefs.getBool('fingerPermission') ?? false;
}

Future resetSession() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  return prefs.clear();
}

Future saveLocation({required Province province, required City city}) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setStringList('location', [province.toJson(), city.toJson()]);
  return true;
}

Future<List<String>?> getLocation() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  List<String>? location = prefs.getStringList('location');
  if (location != null) {
     Province province = Province.fromJson(location[0]);
     City city = City.fromJson(location[1]);
     activeCity = city.name;
     return [province.code.toString(), city.code.toString()];
  } else {
    return location;
  }
}

Future saveLastSearch({required List<String> searchPhrases}) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setStringList('search', searchPhrases);
  return true;
}

Future<List<String>> getLastSearch() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  List<String>? searchPhrases = prefs.getStringList('search');

  return searchPhrases ?? [];
}
