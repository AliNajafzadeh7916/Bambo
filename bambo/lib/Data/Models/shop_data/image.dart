import 'dart:convert';

class Image {
	int? code;
	String? image;
	DateTime? registerTime;

	Image({this.code, this.image, this.registerTime});

	factory Image.fromMap(Map<String, dynamic> data) => Image(
				code: data['Code'] as int?,
				image: data['Image'] as String?,
				registerTime: data['RegisterTime'] == null
						? null
						: DateTime.parse(data['RegisterTime'] as String),
			);

	Map<String, dynamic> toMap() => {
				'Code': code,
				'Image': image,
				'RegisterTime': registerTime?.toIso8601String(),
			};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [Image].
	factory Image.fromJson(String data) {
		return Image.fromMap(json.decode(data) as Map<String, dynamic>);
	}
  /// `dart:convert`
  ///
  /// Converts [Image] to a JSON string.
	String toJson() => json.encode(toMap());
}
