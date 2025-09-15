import 'dart:convert';

class Session {
	String? deviceModel;
	String? session;
	String? registerTime;

	Session({this.deviceModel, this.session, this.registerTime});

	factory Session.fromMap(Map<String, dynamic> data) => Session(
				deviceModel: data['DeviceModel'] as String?,
				session: data['Session'] as String?,
				registerTime: data['RegisterTime'] as String?,
			);

	Map<String, dynamic> toMap() => {
				'DeviceModel': deviceModel,
				'Session': session,
				'RegisterTime': registerTime,
			};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [Session].
	factory Session.fromJson(String data) {
		return Session.fromMap(json.decode(data) as Map<String, dynamic>);
	}
  /// `dart:convert`
  ///
  /// Converts [Session] to a JSON string.
	String toJson() => json.encode(toMap());
}
