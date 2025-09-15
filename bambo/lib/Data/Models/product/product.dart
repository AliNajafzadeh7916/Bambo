import 'dart:convert';

import 'brand.dart';
import 'image.dart';
import 'representative.dart';

class Product {
  int? code;
  String? name;
  Representative? representative;
  Brand? brand;
  List<dynamic>? subCategory;
  bool? isActive;
  String? description;
  Image? image;
  num? avgRating;
  String? registerTime;

  Product({
    this.code,
    this.name,
    this.representative,
    this.brand,
    this.subCategory,
    this.isActive,
    this.description,
    this.image,
    this.avgRating,
    this.registerTime,
  });

  factory Product.fromMap(Map<String, dynamic> data) => Product(
        code: data['Code'] as int?,
        name: data['Name'] as String?,
        representative: data['Representative'] == null
            ? null
            : Representative.fromMap(
                data['Representative'] as Map<String, dynamic>),
        brand: data['Brand'] == null
            ? null
            : Brand.fromMap(data['Brand'] as Map<String, dynamic>),
        subCategory: data['SubCategory'] as List<dynamic>?,
        isActive: data['isActive'] as bool?,
        description: data['Description'] as String?,
        image: data['Image'] == null
            ? null
            : Image.fromMap(data['Image'] as Map<String, dynamic>),
        avgRating: data['AvgRating'] as num?,
        registerTime: data['RegisterTime'] as String?,
      );

  Map<String, dynamic> toMap() => {
        'Code': code,
        'Name': name,
        'Representative': representative?.toMap(),
        'Brand': brand?.toMap(),
        'SubCategory': subCategory,
        'isActive': isActive,
        'Description': description,
        'Image': image?.toMap(),
        'AvgRating': avgRating,
        'RegisterTime': registerTime,
      };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [Product].
  factory Product.fromJson(String data) {
    return Product.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [Product] to a JSON string.
  String toJson() => json.encode(toMap());
}
