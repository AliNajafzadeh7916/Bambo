import 'dart:convert';

import 'answer/answer.dart';
import 'user.dart';

class Comment {
  int? code;
  User? user;
  String? content;
  int? param1;
  int? param2;
  int? param3;
  int? param4;
  int? param5;
  int? like;
  int? disLike;
  num? avg;
  bool? isVerify;
  bool? isReply;
  String? registerTime;
  bool? youDo;

  List<Answer>? answers;

  Comment({
    this.code,
    this.user,
    this.content,
    this.param1,
    this.param2,
    this.param3,
    this.param4,
    this.param5,
    this.like,
    this.disLike,
    this.avg,
    this.isVerify,
    this.isReply,
    this.registerTime,
    this.youDo,
  });

  factory Comment.fromMap(Map<String, dynamic> data) => Comment(
        code: data['Code'] as int?,
        user: data['User'] == null
            ? null
            : User.fromMap(data['User'] as Map<String, dynamic>),
        content: data['Content'] as String?,
        param1: data['Param1'] as int?,
        param2: data['Param2'] as int?,
        param3: data['Param3'] as int?,
        param4: data['Param4'] as int?,
        param5: data['Param5'] as int?,
        like: data['Like'] as int?,
        disLike: data['DisLike'] as int?,
        avg: data['Avg'] as num?,
        isVerify: data['isVerify'] as bool?,
        isReply: data['isReply'] as bool?,
        registerTime: data['RegisterTime'] as String?,
        youDo: (data['YouDo'] == 1
            ? true
            : data['YouDo'] == 2
                ? false
                : null),
      );

  Map<String, dynamic> toMap() => {
        'Code': code,
        'User': user?.toMap(),
        'Content': content,
        'Param1': param1,
        'Param2': param2,
        'Param3': param3,
        'Param4': param4,
        'Param5': param5,
        'Like': like,
        'DisLike': disLike,
        'Avg': avg,
        'isVerify': isVerify,
        'isReply': isReply,
        'RegisterTime': registerTime,
        'YouDo': youDo,
      };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [Comment].
  factory Comment.fromJson(String data) {
    return Comment.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [Comment] to a JSON string.
  String toJson() => json.encode(toMap());
}
