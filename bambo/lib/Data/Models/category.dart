import 'dart:convert';

class Category {
	int? code;
	String? subUrl;
	String? name;
	String? image;
	DateTime? registerTime;

	Category({
		this.code, 
		this.subUrl, 
		this.name, 
		this.image, 
		this.registerTime, 
	});

	factory Category.fromMap(Map<String, dynamic> data) => Category(
				code: data['Code'] as int?,
				subUrl: data['SubUrl'] as String?,
				name: data['Name'] as String?,
				image: data['Image'] as String?,
				registerTime: data['RegisterTime'] == null
						? null
						: DateTime.parse(data['RegisterTime'] as String),
			);

	Map<String, dynamic> toMap() => {
				'Code': code,
				'SubUrl': subUrl,
				'Name': name,
				'Image': image,
				'RegisterTime': registerTime?.toIso8601String(),
			};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [Category].
	factory Category.fromJson(String data) {
		return Category.fromMap(json.decode(data) as Map<String, dynamic>);
	}
  /// `dart:convert`
  ///
  /// Converts [Category] to a JSON string.
	String toJson() => json.encode(toMap());
}
