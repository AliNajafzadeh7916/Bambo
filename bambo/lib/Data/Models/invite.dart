import 'dart:convert';

class Invite {
	int? code;
	String? name;
	String? family;
	String? registerTime;

	Invite({this.code, this.name, this.family, this.registerTime});

	factory Invite.fromMap(Map<String, dynamic> data) => Invite(
				code: data['Code'] as int?,
				name: data['Name'] as String?,
				family: data['Family'] as String?,
				registerTime: data['RegisterTime'] as String?,
			);

	Map<String, dynamic> toMap() => {
				'Code': code,
				'Name': name,
				'Family': family,
				'RegisterTime': registerTime,
			};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [Invite].
	factory Invite.fromJson(String data) {
		return Invite.fromMap(json.decode(data) as Map<String, dynamic>);
	}
  /// `dart:convert`
  ///
  /// Converts [Invite] to a JSON string.
	String toJson() => json.encode(toMap());
}
