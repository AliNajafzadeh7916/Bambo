import 'dart:convert';

class Notif {
	int? code;
	String? title;
	String? content;
	bool? isRead;
	String? registerTime;

	Notif({
		this.code, 
		this.title, 
		this.content, 
		this.isRead, 
		this.registerTime, 
	});

	factory Notif.fromMap(Map<String, dynamic> data) => Notif(
				code: data['Code'] as int?,
				title: data['Title'] as String?,
				content: data['Content'] as String?,
				isRead: data['isRead'] as bool?,
				registerTime: data['RegisterTime'] as String?,
			);

	Map<String, dynamic> toMap() => {
				'Code': code,
				'Title': title,
				'Content': content,
				'isRead': isRead,
				'RegisterTime': registerTime,
			};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [Notif].
	factory Notif.fromJson(String data) {
		return Notif.fromMap(json.decode(data) as Map<String, dynamic>);
	}
  /// `dart:convert`
  ///
  /// Converts [Notif] to a JSON string.
	String toJson() => json.encode(toMap());
}
