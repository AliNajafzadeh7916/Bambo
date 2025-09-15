import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../Data/Models/user/session.dart';
import '../../Logic/Providers/Api/api_connection.dart';
import '../../Logic/Providers/SharedPreferences/shared_preferences.dart';
import 'auth.dart';
import 'intro.dart';
import 'navigation.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../Component/custom_toast.dart';

class SplashScreen extends StatefulWidget {
  static String routeName = '/splash';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  bool? check = false;

  Future initialCheck() async {
    await checkUpdate();

    Session? session = await getSession();

    if (session == null) {
      Navigator.pushReplacementNamed(context, IntroScreen.routeName);
      // Navigator.pushReplacementNamed(context, AuthScreen.routeName);
    } else {
      bool state = await checkSession(context: context, session: session);
      if (state) {
        Navigator.pushNamedAndRemoveUntil(
            context, NavigationScreen.routeName, (route) => false);
      } else {
        Navigator.pushReplacementNamed(context, AuthScreen.routeName);
        showCustomToast(
          context: context,
          text: 'نشست شما منقضی شده است',
          backgroundColor: Colors.red,
          iconSize: 30,
          icon: Iconsax.close_circle_bold,
        );
      }
    }
  }

  Future checkUpdate() async {
    PackageInfo appInfo = await PackageInfo.fromPlatform();
    String appVersion = appInfo.version;

    await checkVersionApp(context: context, appVersion: appVersion);
  }

  @override
  void initState() {
    super.initState();
    initialCheck();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/icon/logo_h_dark.png',
                height: 250,
                width: 250,
              ),
              const SizedBox(height: 10),
              const Text(
                'نظر بده ، ثمر بده',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 5),
              const Text(
                '« پلتفرم یکپارچه نطرسنجی »',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                ),
              ),
            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 60),
                child: LoadingAnimationWidget.staggeredDotsWave(
                  color: Colors.white,
                  size: 60,
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
