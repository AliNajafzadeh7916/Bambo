import 'dart:convert';

class Phone {
	int? code;
	String? title;
	String? phone;

	Phone({this.code, this.title, this.phone});

	factory Phone.fromMap(Map<String, dynamic> data) => Phone(
				code: data['Code'] as int?,
				title: data['Title'] as String?,
				phone: data['Phone'] as String?,
			);

	Map<String, dynamic> toMap() => {
				'Code': code,
				'Title': title,
				'Phone': phone,
			};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [Phone].
	factory Phone.fromJson(String data) {
		return Phone.fromMap(json.decode(data) as Map<String, dynamic>);
	}
  /// `dart:convert`
  ///
  /// Converts [Phone] to a JSON string.
	String toJson() => json.encode(toMap());
}
