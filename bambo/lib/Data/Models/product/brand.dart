import 'dart:convert';

class Brand {
	int? code;
	String? name;
	String? logo;
	String? registerTime;

	Brand({this.code, this.name, this.logo, this.registerTime});

	factory Brand.fromMap(Map<String, dynamic> data) => Brand(
				code: data['Code'] as int?,
				name: data['Name'] as String?,
				logo: data['Logo'] as String?,
				registerTime: data['RegisterTime'] as String?,
			);

	Map<String, dynamic> toMap() => {
				'Code': code,
				'Name': name,
				'Logo': logo,
				'RegisterTime': registerTime,
			};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [Brand].
	factory Brand.fromJson(String data) {
		return Brand.fromMap(json.decode(data) as Map<String, dynamic>);
	}
  /// `dart:convert`
  ///
  /// Converts [Brand] to a JSON string.
	String toJson() => json.encode(toMap());
}
