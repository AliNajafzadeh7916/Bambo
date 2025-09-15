import 'dart:convert';

class ActionBy {
	int? code;
	String? sirName;
	String? character;

	ActionBy({this.code, this.sirName, this.character});

	factory ActionBy.fromMap(Map<String, dynamic> data) => ActionBy(
				code: data['Code'] as int?,
				sirName: data['SirName'] as String?,
				character: data['Character'] as String?,
			);

	Map<String, dynamic> toMap() => {
				'Code': code,
				'SirName': sirName,
				'Character': character,
			};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [ActionBy].
	factory ActionBy.fromJson(String data) {
		return ActionBy.fromMap(json.decode(data) as Map<String, dynamic>);
	}
  /// `dart:convert`
  ///
  /// Converts [ActionBy] to a JSON string.
	String toJson() => json.encode(toMap());
}
