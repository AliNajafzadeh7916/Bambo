import 'dart:convert';

class City {
	int? code;
	String? name;

	City({this.code, this.name});

	factory City.fromMap(Map<String, dynamic> data) => City(
				code: data['Code'] as int?,
				name: data['Name'] as String?,
			);

	Map<String, dynamic> toMap() => {
				'Code': code,
				'Name': name,
			};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [City].
	factory City.fromJson(String data) {
		return City.fromMap(json.decode(data) as Map<String, dynamic>);
	}
  /// `dart:convert`
  ///
  /// Converts [City] to a JSON string.
	String toJson() => json.encode(toMap());
}
