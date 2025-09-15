import 'dart:convert';

class User {
	String? name;
	String? family;

	User({this.name, this.family});

	factory User.fromMap(Map<String, dynamic> data) => User(
				name: data['Name'] as String?,
				family: data['Family'] as String?,
			);

	Map<String, dynamic> toMap() => {
				'Name': name,
				'Family': family,
			};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [User].
	factory User.fromJson(String data) {
		return User.fromMap(json.decode(data) as Map<String, dynamic>);
	}
  /// `dart:convert`
  ///
  /// Converts [User] to a JSON string.
	String toJson() => json.encode(toMap());
}
