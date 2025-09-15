import 'dart:convert';

class Device {
	int? code;
	String? deviceModel;
	String? registerTime;

	Device({this.code, this.deviceModel, this.registerTime});

	factory Device.fromMap(Map<String, dynamic> data) => Device(
				code: data['Code'] as int?,
				deviceModel: data['DeviceModel'] as String?,
				registerTime: data['RegisterTime'] as String?,
			);

	Map<String, dynamic> toMap() => {
				'Code': code,
				'DeviceModel': deviceModel,
				'RegisterTime': registerTime,
			};

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [Device].
	factory Device.fromJson(String data) {
		return Device.fromMap(json.decode(data) as Map<String, dynamic>);
	}
  /// `dart:convert`
  ///
  /// Converts [Device] to a JSON string.
	String toJson() => json.encode(toMap());
}
