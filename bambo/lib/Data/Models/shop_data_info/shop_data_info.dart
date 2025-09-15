import 'dart:convert';

import '../sub_category.dart';
import 'city.dart';
import 'image.dart';
import 'phone.dart';
import 'province.dart';
import 'status.dart';

class ShopDataInfo {
  int? code;
  String? name;
  Status? status;
  bool? isActive;
  List<SubCategory>? subCategory;
  List<Phone>? phone;
  String? locationOnMapLat;
  String? address;
  String? locationOnMapLng;
  Province? province;
  City? city;
  List<Image>? image;
  double? avgRating;
  String? zipCode;
  String? description;
  String? registerTime;
  int? nView;
  int? nComment;
  int? rate1;
  int? rate2;
  int? rate3;
  int? rate4;
  int? rate5;

  ShopDataInfo({
    this.code,
    this.name,
    this.status,
    this.isActive,
    this.subCategory,
    this.phone,
    this.locationOnMapLat,
    this.address,
    this.locationOnMapLng,
    this.province,
    this.city,
    this.image,
    this.avgRating,
    this.zipCode,
    this.description,
    this.registerTime,
    this.nView,
    this.nComment,
    this.rate1,
    this.rate2,
    this.rate3,
    this.rate4,
    this.rate5,
  });

  factory ShopDataInfo.fromMap(Map<String, dynamic> data) => ShopDataInfo(
        code: data['Code'] as int?,
        name: data['Name'] as String?,
        status: data['Status'] == null
            ? null
            : Status.fromMap(data['Status'] as Map<String, dynamic>),
        isActive: data['isActive'] as bool?,
        subCategory: (data['SubCategory'] as List<dynamic>?)
            ?.map((e) => SubCategory.fromMap(e as Map<String, dynamic>))
            .toList(),
        phone: (data['Phone'] as List<dynamic>?)
            ?.map((e) => Phone.fromMap(e as Map<String, dynamic>))
            .toList(),
        locationOnMapLat: data['LocationOnMap_LAT'] as String?,
        address: data['Address'] as String?,
        locationOnMapLng: data['LocationOnMap_LNG'] as String?,
        province: data['Province'] == null
            ? null
            : Province.fromMap(data['Province'] as Map<String, dynamic>),
        city: data['City'] == null
            ? null
            : City.fromMap(data['City'] as Map<String, dynamic>),
        image: (data['Image'] as List<dynamic>?)
            ?.map((e) => Image.fromMap(e as Map<String, dynamic>))
            .toList(),
        avgRating: (data['AvgRating'] as num?)?.toDouble(),
        zipCode: data['ZipCode'] as String?,
        description: data['Description'] as String?,
        registerTime: data['RegisterTime'] as String?,
        nView: data['nView'] as int?,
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
        'Status': status?.toMap(),
        'isActive': isActive,
        'SubCategory': subCategory?.map((e) => e.toMap()).toList(),
        'Phone': phone?.map((e) => e.toMap()).toList(),
        'LocationOnMap_LAT': locationOnMapLat,
        'Address': address,
        'LocationOnMap_LNG': locationOnMapLng,
        'Province': province?.toMap(),
        'City': city?.toMap(),
        'Image': image?.map((e) => e.toMap()).toList(),
        'AvgRating': avgRating,
        'ZipCode': zipCode,
        'Description': description,
        'RegisterTime': registerTime,
        'nView': nView,
        'nComment': nComment,
        'Rate1': rate1,
        'Rate2': rate2,
        'Rate3': rate3,
        'Rate4': rate4,
        'Rate5': rate5,
      };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [ShopDataInfo].
  factory ShopDataInfo.fromJson(String data) {
    return ShopDataInfo.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [ShopDataInfo] to a JSON string.
  String toJson() => json.encode(toMap());
}
