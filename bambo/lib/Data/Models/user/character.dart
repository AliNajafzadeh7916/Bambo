import 'dart:convert';

class Character {
	int? code;
	String? name;
	String? description;

	Character({this.code, this.name, this.description});

	factory Character.fromMap(Map<String, dynamic> data) => Character(
				code: data['Code'] as int?,
				name: data['Name'] as String?,
				description: data['Description'] as String?,
			);

	Map<String, dynamic> toMap() => {
				'Code': code,
				'Name': name,
				'Description': description,
			};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [Character].
	factory Character.fromJson(String data) {
		return Character.fromMap(json.decode(data) as Map<String, dynamic>);
	}
  /// `dart:convert`
  ///
  /// Converts [Character] to a JSON string.
	String toJson() => json.encode(toMap());
}
