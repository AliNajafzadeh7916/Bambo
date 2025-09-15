import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../Data/App/dynamic_data.dart';
import '../../Logic/Providers/Api/api_connection.dart';
import 'package:smooth_corner_updated/smooth_corner.dart';
import '../../Data/Models/device.dart';
import '../Component/supporting.dart';

class SessionScreen extends StatefulWidget {
  static const String routeName = '/session';
  const SessionScreen({super.key});

  @override
  State<SessionScreen> createState() => _SessionScreenState();
}

class _SessionScreenState extends State<SessionScreen> {
  List<Device>? devices;

  Future getDeviceList() async {
    devices = await getDevices(context: context);
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    // TODO: implement initState
    getDeviceList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Iconsax.arrow_right_1_outline,
            size: 30,
            color: Theme.of(context).primaryColor,
          ),
        ),
        title: Text(
          'نشست های فعال',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              supporting(context);
            },
            icon: Icon(
              Bootstrap.question_circle_fill,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        'همین دستگاه',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            ListTile(
              leading: CircleAvatar(
                radius: 25,
                backgroundColor: Theme.of(context).primaryColor,
                child: Center(
                  child: Icon(
                    userData.session!.deviceModel!.contains('Android')
                        ? Bootstrap.android2
                        : userData.session!.deviceModel!.contains('ios')
                            ? Bootstrap.apple
                            : userData.session!.deviceModel!.contains('Windows')
                                ? Bootstrap.windows
                                : userData.session!.deviceModel!
                                        .contains('WebBrowser')
                                    ? Bootstrap.globe2
                                    : Iconsax.monitor_mobbile_outline,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
              ),
              title: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  userData.session!.deviceModel!.split('#').first,
                  textDirection: TextDirection.ltr,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.7,
                  ),
                ),
              ),
              subtitle: Row(
                children: [
                  Text(
                    userData.session!.registerTime!
                        .substring(0, 19)
                        .replaceAll('T', ' ')
                        .replaceAll('-', '/'),
                    textDirection: TextDirection.ltr,
                    style: TextStyle(
                      color: Colors.black54,
                      letterSpacing: 0.7,
                    ),
                  ),
                  Text(
                    '  -  نسخه : ',
                    style: TextStyle(
                      color: Colors.black54,
                      letterSpacing: 0.7,
                    ),
                  ),
                  Text(
                    userData.session!.deviceModel!.split('#').last,
                    textDirection: TextDirection.ltr,
                    style: TextStyle(
                      color: Colors.black54,
                      letterSpacing: 0.7,
                    ),
                  ),
                ],
              ),
              trailing: PopupMenuButton(
                icon: Icon(
                  Iconsax.info_circle_outline,
                  color: Theme.of(context).iconTheme.color,
                ),
                elevation: 5,
                tooltip: 'اطلاعات بیشتر',
                shape: SmoothRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  smoothness: 1,
                ),
                itemBuilder: (BuildContext context) {
                  return [
                    PopupMenuItem(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Row(
                          textDirection: TextDirection.ltr,
                          children: [
                            Icon(
                              userData.session!.deviceModel!.contains('Android')
                                  ? Bootstrap.android2
                                  : userData.session!.deviceModel!
                                          .contains('ios')
                                      ? Bootstrap.apple
                                      : userData.session!.deviceModel!
                                              .contains('Windows')
                                          ? Bootstrap.windows
                                          : userData.session!.deviceModel!
                                                  .contains('WebBrowser')
                                              ? Bootstrap.globe2
                                              : Iconsax.monitor_mobbile_outline,
                              size: 28,
                            ),
                            SizedBox(width: 15),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    userData.session!.deviceModel!
                                        .split('#')
                                        .first,
                                    textDirection: TextDirection.ltr,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    userData.session!.deviceModel!
                                        .split('#')[1],
                                    textDirection: TextDirection.ltr,
                                    style: const TextStyle(
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ];
                },
              ),
            ),
            if (devices != null && devices!.isNotEmpty)
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Row(
                  children: [
                    Expanded(
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: Color(0XFFE5002B),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () async {
                          for (Device device in devices!) {
                            await terminateDevice(
                              context: context,
                              code: device.code!,
                            );
                          }
                          getDeviceList();
                        },
                        child: Text(
                          'قطع دسترسی سایر دستگاه ها',
                          style: TextStyle(
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        ' سایر دستگاه‌های فعال',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (devices != null && devices!.isNotEmpty)
              Column(
                children: devices!.map(
                  (device) {
                    return ListTile(
                      leading: CircleAvatar(
                        radius: 25,
                        backgroundColor: Theme.of(context).primaryColor,
                        child: Center(
                          child: Icon(
                            device.deviceModel!.contains('Android')
                                ? Bootstrap.android2
                                : device.deviceModel!.contains('ios')
                                    ? Bootstrap.apple
                                    : device.deviceModel!.contains('Windows')
                                        ? Bootstrap.windows
                                        : device.deviceModel!
                                                .contains('WebBrowser')
                                            ? Bootstrap.globe2
                                            : Iconsax.monitor_mobbile_outline,
                            color: Colors.white,
                            size: 28,
                          ),
                        ),
                      ),
                      title: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          device.deviceModel!.split('#').first,
                          textDirection: TextDirection.ltr,
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.7,
                          ),
                        ),
                      ),
                      subtitle: Row(
                        children: [
                          Text(
                            device.registerTime!
                                .substring(0, 19)
                                .replaceAll('T', ' ')
                                .replaceAll('-', '/'),
                            textDirection: TextDirection.ltr,
                            style: TextStyle(
                              color: Colors.black54,
                              letterSpacing: 0.7,
                            ),
                          ),
                          Text(
                            '  -  نسخه : ',
                            style: TextStyle(
                              color: Colors.black54,
                              letterSpacing: 0.7,
                            ),
                          ),
                          Text(
                            device.deviceModel!.split('#').last,
                            textDirection: TextDirection.ltr,
                            style: TextStyle(
                              color: Colors.black54,
                              letterSpacing: 0.7,
                            ),
                          ),
                        ],
                      ),
                      trailing: PopupMenuButton(
                        icon: RotatedBox(
                          quarterTurns: 1,
                          child: Icon(
                            Iconsax.more_outline,
                            color: Theme.of(context).iconTheme.color,
                          ),
                        ),
                        elevation: 5,
                        tooltip: 'گزینه ها',
                        shape: SmoothRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                          smoothness: 1,
                        ),
                        itemBuilder: (BuildContext context) {
                          return [
                            PopupMenuItem(
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 10),
                                child: Row(
                                  textDirection: TextDirection.ltr,
                                  children: [
                                    Icon(
                                      device.deviceModel!.contains('Android')
                                          ? Bootstrap.android2
                                          : device.deviceModel!.contains('ios')
                                              ? Bootstrap.apple
                                              : device.deviceModel!
                                                      .contains('Windows')
                                                  ? Bootstrap.windows
                                                  : device.deviceModel!
                                                          .contains(
                                                              'WebBrowser')
                                                      ? Bootstrap.globe2
                                                      : Iconsax
                                                          .monitor_mobbile_outline,
                                      size: 28,
                                    ),
                                    SizedBox(width: 15),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            device.deviceModel!
                                                .split('#')
                                                .first,
                                            textDirection: TextDirection.ltr,
                                            style: const TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 5),
                                          Text(
                                            device.deviceModel!.split('#')[1],
                                            textDirection: TextDirection.ltr,
                                            style: const TextStyle(
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            PopupMenuItem(
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Iconsax.close_circle_bold,
                                    color: Colors.red,
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    'پایان دادن به نشست',
                                    style: TextStyle(
                                      color: Colors.red,
                                    ),
                                  ),
                                ],
                              ),
                              onTap: () async {
                                await terminateDevice(
                                  context: context,
                                  code: device.code!,
                                );

                                getDeviceList();
                              },
                            ),
                          ];
                        },
                      ),
                    );
                  },
                ).toList(),
              ),
            if (devices != null)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 50),
                child: Column(
                  children: [
                    Icon(
                      Iconsax.monitor_mobbile_outline,
                      size: 100,
                      color: Colors.black12,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'دستگاه دیگری فعال نیست',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black38,
                      ),
                    ),
                  ],
                ),
              )
            else
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 50),
                child: Column(
                  children: [
                    LoadingAnimationWidget.staggeredDotsWave(
                      color: Theme.of(context).primaryColor,
                      size: 60,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'در حال بارگذاری',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black38,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
