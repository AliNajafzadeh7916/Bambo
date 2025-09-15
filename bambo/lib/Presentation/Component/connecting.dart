import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';

showConnecting() {
  EasyLoading.instance
    ..indicatorWidget = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        children: [
          Image.asset(
            'assets/images/disconnected.png',
            height: 300,
            width: 300,
          ),
          Neumorphic(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            style: NeumorphicStyle(
              color: Color(0XFF02A458),
              shadowDarkColor: Colors.black,
              depth: 5,
              intensity: 0.4,
              boxShape: NeumorphicBoxShape.roundRect(BorderRadius.circular(12)),
            ),
            child: const Text(
              'اتصال به اینترنت را بررسی نمایید',
              style: TextStyle(
                color: Colors.white,
                fontSize: 15,
              ),
            ),
          ),
        ],
      ),
    )
    ..loadingStyle = EasyLoadingStyle.custom
    ..maskType = EasyLoadingMaskType.custom
    ..radius = 30
    ..backgroundColor = Colors.transparent
    ..maskColor = Color(0XFFEAF2FF).withAlpha(200)
    ..dismissOnTap = false
    ..indicatorSize = 60
    ..indicatorColor = Colors.red
    ..textColor = Colors.red
    ..textStyle =
        const TextStyle(fontWeight: FontWeight.bold, color: Colors.red)
    ..boxShadow = const [];
  EasyLoading.show();
}
