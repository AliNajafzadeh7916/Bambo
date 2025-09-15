import 'dart:convert';

class InfoProject {
	String? aboutUs;
	String? policy;
	String? startTime;
	String? chatOnlineLink;

	InfoProject({
		this.aboutUs, 
		this.policy, 
		this.startTime, 
		this.chatOnlineLink, 
	});

	factory InfoProject.fromMap(Map<String, dynamic> data) => InfoProject(
				aboutUs: data['AboutUs'] as String?,
				policy: data['Policy'] as String?,
				startTime: data['StartTime'] as String?,
				chatOnlineLink: data['ChatOnlineLink'] as String?,
			);

	Map<String, dynamic> toMap() => {
				'AboutUs': aboutUs,
				'Policy': policy,
				'StartTime': startTime,
				'ChatOnlineLink': chatOnlineLink,
			};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [InfoProject].
	factory InfoProject.fromJson(String data) {
		return InfoProject.fromMap(json.decode(data) as Map<String, dynamic>);
	}
  /// `dart:convert`
  ///
  /// Converts [InfoProject] to a JSON string.
	String toJson() => json.encode(toMap());
}
