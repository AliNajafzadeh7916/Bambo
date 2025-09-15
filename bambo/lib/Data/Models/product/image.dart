import 'dart:convert';

class Image {
	int? code;
	String? image;

	Image({this.code, this.image});

	factory Image.fromMap(Map<String, dynamic> data) => Image(
				code: data['Code'] as int?,
				image: data['Image'] as String?,
			);

	Map<String, dynamic> toMap() => {
				'Code': code,
				'Image': image,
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
