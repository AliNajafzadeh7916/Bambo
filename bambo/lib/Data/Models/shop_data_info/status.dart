import 'dart:convert';

import 'action_by.dart';

class Status {
	int? code;
	ActionBy? actionBy;
	int? status;
	String? description;
	String? registerTime;

	Status({
		this.code, 
		this.actionBy, 
		this.status, 
		this.description, 
		this.registerTime, 
	});

	factory Status.fromMap(Map<String, dynamic> data) => Status(
				code: data['Code'] as int?,
				actionBy: data['ActionBy'] == null
						? null
						: ActionBy.fromMap(data['ActionBy'] as Map<String, dynamic>),
				status: data['Status'] as int?,
				description: data['Description'] as String?,
				registerTime: data['RegisterTime'] as String?,
			);

	Map<String, dynamic> toMap() => {
				'Code': code,
				'ActionBy': actionBy?.toMap(),
				'Status': status,
				'Description': description,
				'RegisterTime': registerTime,
			};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [Status].
	factory Status.fromJson(String data) {
		return Status.fromMap(json.decode(data) as Map<String, dynamic>);
	}
  /// `dart:convert`
  ///
  /// Converts [Status] to a JSON string.
	String toJson() => json.encode(toMap());
}
