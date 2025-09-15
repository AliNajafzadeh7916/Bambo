import 'dart:convert';

class Social {
	int? code;
	String? title;
	String? content;
	int? socialMedia;

	Social({this.code, this.title, this.content, this.socialMedia});

	factory Social.fromMap(Map<String, dynamic> data) => Social(
				code: data['Code'] as int?,
				title: data['Title'] as String?,
				content: data['Content'] as String?,
				socialMedia: data['SocialMedia'] as int?,
			);

	Map<String, dynamic> toMap() => {
				'Code': code,
				'Title': title,
				'Content': content,
				'SocialMedia': socialMedia,
			};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [Social].
	factory Social.fromJson(String data) {
		return Social.fromMap(json.decode(data) as Map<String, dynamic>);
	}
  /// `dart:convert`
  ///
  /// Converts [Social] to a JSON string.
	String toJson() => json.encode(toMap());
}
