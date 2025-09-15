import 'dart:convert';

class BannerSlide {
	int? code;
	String? title;
	String? image;
	String? link;
	int? priority;
	DateTime? registerTime;

	BannerSlide({
		this.code, 
		this.title, 
		this.image, 
		this.link, 
		this.priority, 
		this.registerTime, 
	});

	factory BannerSlide.fromMap(Map<String, dynamic> data) => BannerSlide(
				code: data['Code'] as int?,
				title: data['Title'] as String?,
				image: data['Image'] as String?,
				link: data['Link'] as String?,
				priority: data['Priority'] as int?,
				registerTime: data['RegisterTime'] == null
						? null
						: DateTime.parse(data['RegisterTime'] as String),
			);

	Map<String, dynamic> toMap() => {
				'Code': code,
				'Title': title,
				'Image': image,
				'Link': link,
				'Priority': priority,
				'RegisterTime': registerTime?.toIso8601String(),
			};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [BannerSlide].
	factory BannerSlide.fromJson(String data) {
		return BannerSlide.fromMap(json.decode(data) as Map<String, dynamic>);
	}
  /// `dart:convert`
  ///
  /// Converts [BannerSlide] to a JSON string.
	String toJson() => json.encode(toMap());
}
