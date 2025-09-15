import 'dart:convert';

import 'social.dart';

class SocialMedia {
	String? title;
	String? logo;
	List<Social>? social;

	SocialMedia({this.title, this.logo, this.social});

	factory SocialMedia.fromMap(Map<String, dynamic> data) => SocialMedia(
				title: data['Title'] as String?,
				logo: data['Logo'] as String?,
				social: (data['Social'] as List<dynamic>?)
						?.map((e) => Social.fromMap(e as Map<String, dynamic>))
						.toList(),
			);

	Map<String, dynamic> toMap() => {
				'Title': title,
				'Logo': logo,
				'Social': social?.map((e) => e.toMap()).toList(),
			};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [SocialMedia].
	factory SocialMedia.fromJson(String data) {
		return SocialMedia.fromMap(json.decode(data) as Map<String, dynamic>);
	}
  /// `dart:convert`
  ///
  /// Converts [SocialMedia] to a JSON string.
	String toJson() => json.encode(toMap());
}
