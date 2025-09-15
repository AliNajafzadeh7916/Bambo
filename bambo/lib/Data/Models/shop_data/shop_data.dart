import 'dart:convert';

import 'image.dart';
import 'status.dart';
import '../sub_category.dart';

class ShopData {
  int? code;
  String? name;
  Status? status;
  List<SubCategory>? subCategory;
  bool? isActive;
  bool? blueTick;
  Image? image;
  String? registerTime;

  ShopData({
    this.code,
    this.name,
    this.status,
    this.subCategory,
    this.isActive,
    this.blueTick,
    this.image,
    this.registerTime,
  });

  factory ShopData.fromMap(Map<String, dynamic> data) => ShopData(
    code: data['Code'] as int?,
    name: data['Name'] as String?,
    status: data['Status'] == null
        ? null
        : Status.fromMap(data['Status'] as Map<String, dynamic>),
    subCategory: (data['SubCategory'] as List<dynamic>?)
        ?.map((e) => SubCategory.fromMap(e as Map<String, dynamic>))
        .toList(),
    isActive: data['isActive'] as bool?,
    blueTick: data['BlueTick'] as bool?,
    image: data['Image'] == null
        ? null
        : Image.fromMap(data['Image'] as Map<String, dynamic>),
    registerTime: data['RegisterTime'] as String?,
  );

  Map<String, dynamic> toMap() => {
    'Code': code,
    'Name': name,
    'Status': status?.toMap(),
    'SubCategory': subCategory?.map((e) => e.toMap()).toList(),
    'isActive': isActive,
    'BlueTick': blueTick,
    'Image': image?.toMap(),
    'RegisterTime': registerTime,
  };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [ShopData].
  factory ShopData.fromJson(String data) {
    return ShopData.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [ShopData] to a JSON string.
  String toJson() => json.encode(toMap());
}
