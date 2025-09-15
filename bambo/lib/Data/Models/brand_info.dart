import 'dart:convert';

class BrandInfo {
  int? code;
  String? name;
  String? logo;
  String? registerTime;

  BrandInfo({this.code, this.name, this.logo, this.registerTime});

  factory BrandInfo.fromMap(Map<String, dynamic> data) => BrandInfo(
        code: data['Code'] as int?,
        name: data['Name'] as String?,
        logo: data['Logo'] as String?,
        registerTime: data['RegisterTime'] as String?,
      );

  Map<String, dynamic> toMap() => {
        'Code': code,
        'Name': name,
        'Logo': logo,
        'RegisterTime': registerTime,
      };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [BrandInfo].
  factory BrandInfo.fromJson(String data) {
    return BrandInfo.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [BrandInfo] to a JSON string.
  String toJson() => json.encode(toMap());
}
