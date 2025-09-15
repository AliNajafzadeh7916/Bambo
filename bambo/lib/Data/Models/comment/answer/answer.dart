import 'dart:convert';

import 'answered_by.dart';

class Answer {
	int? code;
	String? content;
	AnsweredBy? answeredBy;
	String? registerTime;

	Answer({this.code, this.content, this.answeredBy, this.registerTime});

	factory Answer.fromMap(Map<String, dynamic> data) => Answer(
				code: data['Code'] as int?,
				content: data['Content'] as String?,
				answeredBy: data['AnsweredBy'] == null
						? null
						: AnsweredBy.fromMap(data['AnsweredBy'] as Map<String, dynamic>),
				registerTime: data['RegisterTime'] as String?,
			);

	Map<String, dynamic> toMap() => {
				'Code': code,
				'Content': content,
				'AnsweredBy': answeredBy?.toMap(),
				'RegisterTime': registerTime,
			};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [Answer].
	factory Answer.fromJson(String data) {
		return Answer.fromMap(json.decode(data) as Map<String, dynamic>);
	}
  /// `dart:convert`
  ///
  /// Converts [Answer] to a JSON string.
	String toJson() => json.encode(toMap());
}
