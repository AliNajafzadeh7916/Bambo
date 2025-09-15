import 'dart:convert';

import 'character.dart';
import 'session.dart';

class User {
  int? code;
  String? name;
  String? family;
  String? username;
  String? phone;
  String? email;
  Character? character;
  String? profile;
  String? referralCode;
  bool? setPass;
  DateTime? registerTime;
  Session? session;

  User({
    this.code,
    this.name,
    this.family,
    this.username,
    this.phone,
    this.email,
    this.character,
    this.profile,
    this.referralCode,
    this.setPass,
    this.registerTime,
    this.session,
  });

  factory User.fromMap(Map<String, dynamic> data) => User(
        code: data['Code'] as int?,
        name: data['Name'] as String?,
        family: data['Family'] as String?,
        username: data['Username'] as String?,
        phone: data['Phone'] as String?,
        email: data['Email'] as String?,
        character: data['Character'] == null
            ? null
            : Character.fromMap(data['Character'] as Map<String, dynamic>),
        profile: data['Profile'] as String?,
        referralCode: data['ReferralCode'] as String?,
        setPass: data['setPass'] as bool?,
        registerTime: data['RegisterTime'] == null
            ? null
            : DateTime.parse(data['RegisterTime'] as String),
        session: data['Session'] == null
            ? null
            : Session.fromMap(data['Session'] as Map<String, dynamic>),
      );

  Map<String, dynamic> toMap() => {
        'Code': code,
        'Name': name,
        'Family': family,
        'Username': username,
        'Phone': phone,
        'Email': email,
        'Character': character?.toMap(),
        'Profile': profile,
        'ReferralCode': referralCode,
        'setPass': setPass,
        'RegisterTime': registerTime?.toIso8601String(),
        'Session': session?.toMap(),
      };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [User].
  factory User.fromJson(String data) {
    return User.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [User] to a JSON string.
  String toJson() => json.encode(toMap());
}
