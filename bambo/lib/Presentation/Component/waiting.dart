import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

showWaiting() {
  EasyLoading.instance
    ..indicatorWidget = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        children: [
          Image.asset(
            'assets/icon/icon.png',
            height: 120,
            width: 120,
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'صبر نمایید',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0XFF02A458),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 10),
              LoadingAnimationWidget.staggeredDotsWave(
                color: Color(0XFF02A458),
                size: 30,
              ),
            ],
          ),
        ],
      ),
    )
    ..loadingStyle = EasyLoadingStyle.custom
    ..maskType = EasyLoadingMaskType.custom
    ..radius = 30
    ..backgroundColor = Colors.transparent
    ..maskColor = Colors.white.withAlpha(150)
    ..dismissOnTap = false
    ..indicatorSize = 60
    ..indicatorColor = Colors.red
    ..textColor = Colors.red
    ..textStyle =
        const TextStyle(fontWeight: FontWeight.bold, color: Colors.red)
    ..boxShadow = const [];
  EasyLoading.show();
}

hideWaiting() {
  EasyLoading.dismiss();
}
