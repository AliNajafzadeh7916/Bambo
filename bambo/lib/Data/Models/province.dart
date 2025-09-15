import 'dart:convert';

class Province {
	int? code;
	String? name;

	Province({this.code, this.name});

	factory Province.fromMap(Map<String, dynamic> data) => Province(
				code: data['Code'] as int?,
				name: data['Name'] as String?,
			);

	Map<String, dynamic> toMap() => {
				'Code': code,
				'Name': name,
			};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [Province].
	factory Province.fromJson(String data) {
		return Province.fromMap(json.decode(data) as Map<String, dynamic>);
	}
  /// `dart:convert`
  ///
  /// Converts [Province] to a JSON string.
	String toJson() => json.encode(toMap());
}
