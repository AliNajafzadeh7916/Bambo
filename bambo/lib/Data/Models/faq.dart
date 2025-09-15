import 'dart:convert';

class Faq {
	int? code;
	String? question;
	String? answer;
	String? registerTime;

	Faq({this.code, this.question, this.answer, this.registerTime});

	factory Faq.fromMap(Map<String, dynamic> data) => Faq(
				code: data['Code'] as int?,
				question: data['Question'] as String?,
				answer: data['Answer'] as String?,
				registerTime: data['RegisterTime'] as String?,
			);

	Map<String, dynamic> toMap() => {
				'Code': code,
				'Question': question,
				'Answer': answer,
				'RegisterTime': registerTime,
			};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [Faq].
	factory Faq.fromJson(String data) {
		return Faq.fromMap(json.decode(data) as Map<String, dynamic>);
	}
  /// `dart:convert`
  ///
  /// Converts [Faq] to a JSON string.
	String toJson() => json.encode(toMap());
}
