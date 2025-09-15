import 'package:get_time_ago/get_time_ago.dart';

class CustomMessages implements Messages {
  /// Prefix added before the time message.
  @override
  String prefixAgo() => '';

  /// Suffix added after the time message.
  @override
  String suffixAgo() => 'قبل';

  /// Message when the elapsed time is less than 15 seconds.
  @override
  String justNow(int seconds) => 'همین الان';

  /// Message for when the elapsed time is less than a minute.
  @override
  String secsAgo(int seconds) => '$seconds ثانیه';

  /// Message for when the elapsed time is about a minute.
  @override
  String minAgo(int minutes) => 'یک دقیقه';

  /// Message for when the elapsed time is in minutes.
  @override
  String minsAgo(int minutes) => '${minutes} دقیقه';

  /// Message for when the elapsed time is about an hour.
  @override
  String hourAgo(int minutes) => 'یک ساعت';

  /// Message for when the elapsed time is in hours.
  @override
  String hoursAgo(int hours) => '$hours ساعت';

  /// Message for when the elapsed time is about a day.
  @override
  String dayAgo(int hours) => 'یک روز';

  /// Message for when the elapsed time is in days.
  @override
  String daysAgo(int days) => '$days روز';

  /// Word separator to be used when joining the parts of the message.
  @override
  String wordSeparator() => ' ';
}
