import 'dart:convert';

import '../sub_category.dart';
import 'brand.dart';
import 'image.dart';
import 'representative.dart';

class ProductInfo {
  int? code;
  String? name;
  Representative? representative;
  Brand? brand;
  List<SubCategory>? subCategory;
  List<Image>? image;
  bool? isActive;
  String? description;
  num? avgRating;
  String? registerTime;
  int? nComment;
  int? rate1;
  int? rate2;
  int? rate3;
  int? rate4;
  int? rate5;

  ProductInfo({
    this.code,
    this.name,
    this.representative,
    this.brand,
    this.subCategory,
    this.image,
    this.isActive,
    this.description,
    this.avgRating,
    this.registerTime,
    this.nComment,
    this.rate1,
    this.rate2,
    this.rate3,
    this.rate4,
    this.rate5,
  });

  factory ProductInfo.fromMap(Map<String, dynamic> data) => ProductInfo(
        code: data['Code'] as int?,
        name: data['Name'] as String?,
        representative: data['Representative'] == null
            ? null
            : Representative.fromMap(
                data['Representative'] as Map<String, dynamic>),
        brand: data['Brand'] == null
            ? null
            : Brand.fromMap(data['Brand'] as Map<String, dynamic>),
        subCategory: (data['SubCategory'] as List<dynamic>?)
            ?.map((e) => SubCategory.fromMap(e as Map<String, dynamic>))
            .toList(),
        image: (data['Image'] as List<dynamic>?)
            ?.map((e) => Image.fromMap(e as Map<String, dynamic>))
            .toList(),
        isActive: data['isActive'] as bool?,
        description: data['Description'] as String?,
        avgRating: data['AvgRating'] as num?,
        registerTime: data['RegisterTime'] as String?,
        nComment: data['nComment'] as int?,
        rate1: data['Rate1'] as int?,
        rate2: data['Rate2'] as int?,
        rate3: data['Rate3'] as int?,
        rate4: data['Rate4'] as int?,
        rate5: data['Rate5'] as int?,
      );

  Map<String, dynamic> toMap() => {
        'Code': code,
        'Name': name,
        'Representative': representative?.toMap(),
        'Brand': brand?.toMap(),
        'SubCategory': subCategory?.map((e) => e.toMap()).toList(),
        'Image': image?.map((e) => e.toMap()).toList(),
        'isActive': isActive,
        'Description': description,
        'AvgRating': avgRating,
        'RegisterTime': registerTime,
        'nComment': nComment,
        'Rate1': rate1,
        'Rate2': rate2,
        'Rate3': rate3,
        'Rate4': rate4,
        'Rate5': rate5,
      };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [ProductInfo].
  factory ProductInfo.fromJson(String data) {
    return ProductInfo.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [ProductInfo] to a JSON string.
  String toJson() => json.encode(toMap());
}
