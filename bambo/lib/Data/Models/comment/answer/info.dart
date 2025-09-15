import 'dart:convert';

class Info {
	int? code;
	String? name;
	String? family;

	Info({this.code, this.name, this.family});

	factory Info.fromMap(Map<String, dynamic> data) => Info(
				code: data['Code'] as int?,
				name: data['Name'] as String?,
				family: data['Family'] as String?,
			);

	Map<String, dynamic> toMap() => {
				'Code': code,
				'Name': name,
				'Family': family,
			};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [Info].
	factory Info.fromJson(String data) {
		return Info.fromMap(json.decode(data) as Map<String, dynamic>);
	}
  /// `dart:convert`
  ///
  /// Converts [Info] to a JSON string.
	String toJson() => json.encode(toMap());
}
