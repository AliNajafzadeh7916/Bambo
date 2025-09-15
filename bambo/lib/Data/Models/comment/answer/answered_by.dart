import 'dart:convert';

import 'info.dart';

class AnsweredBy {
	int? type;
	Info? info;

	AnsweredBy({this.type, this.info});

	factory AnsweredBy.fromMap(Map<String, dynamic> data) => AnsweredBy(
				type: data['Type'] as int?,
				info: data['Info'] == null
						? null
						: Info.fromMap(data['Info'] as Map<String, dynamic>),
			);

	Map<String, dynamic> toMap() => {
				'Type': type,
				'Info': info?.toMap(),
			};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [AnsweredBy].
	factory AnsweredBy.fromJson(String data) {
		return AnsweredBy.fromMap(json.decode(data) as Map<String, dynamic>);
	}
  /// `dart:convert`
  ///
  /// Converts [AnsweredBy] to a JSON string.
	String toJson() => json.encode(toMap());
}
