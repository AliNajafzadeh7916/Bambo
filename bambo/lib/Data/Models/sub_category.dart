import 'dart:convert';

import 'category.dart';

class SubCategory {
	int? code;
	Category? category;
	String? name;

	SubCategory({this.code, this.category, this.name});

	factory SubCategory.fromMap(Map<String, dynamic> data) => SubCategory(
				code: data['Code'] as int?,
				category: data['Category'] == null
						? null
						: Category.fromMap(data['Category'] as Map<String, dynamic>),
				name: data['Name'] as String?,
			);

	Map<String, dynamic> toMap() => {
				'Code': code,
				'Category': category?.toMap(),
				'Name': name,
			};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [SubCategory].
	factory SubCategory.fromJson(String data) {
		return SubCategory.fromMap(json.decode(data) as Map<String, dynamic>);
	}
  /// `dart:convert`
  ///
  /// Converts [SubCategory] to a JSON string.
	String toJson() => json.encode(toMap());
}
