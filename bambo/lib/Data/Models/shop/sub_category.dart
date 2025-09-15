import 'dart:convert';

class SubCategory {
	int? code;
	String? name;

	SubCategory({this.code, this.name});

	factory SubCategory.fromMap(Map<String, dynamic> data) => SubCategory(
				code: data['Code'] as int?,
				name: data['Name'] as String?,
			);

	Map<String, dynamic> toMap() => {
				'Code': code,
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
