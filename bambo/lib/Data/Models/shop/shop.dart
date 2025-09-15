import 'dart:convert';

import 'image.dart';
import 'sub_category.dart';

class Shop {
  int? code;
  String? name;
  Image? image;
  num? avgRating;
  String? description;
  List<SubCategory>? subCategory;
  String? registerTime;
  bool? blueTick;

  Shop({
    this.code,
    this.name,
    this.image,
    this.avgRating,
    this.description,
    this.subCategory,
    this.registerTime,
    this.blueTick,
  });

  factory Shop.fromMap(Map<String, dynamic> data) => Shop(
    code: data['Code'] as int?,
    name: data['Name'] as String?,
    image: data['Image'] == null
        ? null
        : Image.fromMap(data['Image'] as Map<String, dynamic>),
    avgRating: data['AvgRating'] as num?,
    description: data['Description'] as String?,
    subCategory: (data['SubCategory'] as List<dynamic>?)
        ?.map((e) => SubCategory.fromMap(e as Map<String, dynamic>))
        .toList(),
    registerTime: data['RegisterTime'] as String?,
    blueTick: data['BlueTick'] as bool?,
  );

  Map<String, dynamic> toMap() => {
    'Code': code,
    'Name': name,
    'Image': image?.toMap(),
    'AvgRating': avgRating,
    'Description': description,
    'SubCategory': subCategory?.map((e) => e.toMap()).toList(),
    'RegisterTime': registerTime,
    'BlueTick': blueTick,
  };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [Shop].
  factory Shop.fromJson(String data) {
    return Shop.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [Shop] to a JSON string.
  String toJson() => json.encode(toMap());
}
