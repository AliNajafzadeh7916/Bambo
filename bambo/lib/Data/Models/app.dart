import 'dart:convert';

class AppData {
  int? code;
  String? title;
  String? version;
  String? app;
  String? feature;
  String? registerTime;

  AppData({
    this.code,
    this.title,
    this.version,
    this.app,
    this.feature,
    this.registerTime,
  });

  factory AppData.fromMap(Map<String, dynamic> data) => AppData(
    code: data['Code'] as int?,
    title: data['Title'] as String?,
    version: data['Version'] as String?,
    app: data['App'] as String?,
    feature: data['Feature'] as String?,
    registerTime: data['RegisterTime'] as String?,
  );

  Map<String, dynamic> toMap() => {
    'Code': code,
    'Title': title,
    'Version': version,
    'App': app,
    'Feature': feature,
    'RegisterTime': registerTime,
  };

  /// `dart:convert`
  /// Parses the string and returns the resulting Json object as [AppData].
  factory AppData.fromJson(String data) {
    return AppData.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  /// Converts [AppData] to a JSON string.
  String toJson() => json.encode(toMap());
}
