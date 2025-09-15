import 'dart:convert';

class Representative {
	int? code;
	String? manager;
	String? title;
	String? logo;
	String? description;
	bool? isActive;
	String? registerTime;

	Representative({
		this.code, 
		this.manager, 
		this.title, 
		this.logo, 
		this.description, 
		this.isActive, 
		this.registerTime, 
	});

	factory Representative.fromMap(Map<String, dynamic> data) {
		return Representative(
			code: data['Code'] as int?,
			manager: data['Manager'] as String?,
			title: data['Title'] as String?,
			logo: data['Logo'] as String?,
			description: data['Description'] as String?,
			isActive: data['isActive'] as bool?,
			registerTime: data['RegisterTime'] as String?,
		);
	}



	Map<String, dynamic> toMap() => {
				'Code': code,
				'Manager': manager,
				'Title': title,
				'Logo': logo,
				'Description': description,
				'isActive': isActive,
				'RegisterTime': registerTime,
			};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [Representative].
	factory Representative.fromJson(String data) {
		return Representative.fromMap(json.decode(data) as Map<String, dynamic>);
	}
  /// `dart:convert`
  ///
  /// Converts [Representative] to a JSON string.
	String toJson() => json.encode(toMap());
}
