import 'package:persian_datetime_picker/persian_datetime_picker.dart';

Jalali strToJalaliDate(String str) {
  Jalali jalalDate = Jalali.now();

  List<String> date;
  List<String> time;

  if (str.contains('-')) {
    date = str.substring(0, 10).split('-');
  } else {
    date = str.substring(0, 10).split('/');
  }

  if (str.contains('T')) {
    time = str.split('T').last.split(':');
  } else {
    time = [];
  }

  jalalDate = Jalali(
    int.parse(date[0]),
    int.parse(date[1]),
    int.parse(date[2]),
    time.isNotEmpty ? int.parse(time[0]) : 0,
    time.isNotEmpty ? int.parse(time[1]) : 0,
    time.isNotEmpty ? int.parse(time[2].substring(0, 2)) : 0,
  );

  return jalalDate;
}
