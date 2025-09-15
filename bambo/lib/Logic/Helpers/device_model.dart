import 'package:device_info_plus/device_info_plus.dart';
import 'package:package_info_plus/package_info_plus.dart';

Future getDeviceModel() async {
  AndroidDeviceInfo androidDeviceInfo = await DeviceInfoPlugin().androidInfo;
  PackageInfo appInfo = await PackageInfo.fromPlatform();
  String deviceModel = '';

  if (androidDeviceInfo.name.contains(androidDeviceInfo.brand)) {
    deviceModel += androidDeviceInfo.manufacturer;
  } else {
    deviceModel += androidDeviceInfo.brand;
  }

  deviceModel += ' - ${androidDeviceInfo.name}';

  if (!androidDeviceInfo.name.contains(androidDeviceInfo.model)) {
    deviceModel += ' (${androidDeviceInfo.model})';
  }

  deviceModel += ' # Android ${androidDeviceInfo.version.release}';

  deviceModel += ' # v${appInfo.version}';

  print(deviceModel);

  return deviceModel;
}
