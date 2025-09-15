import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'edit_password.dart';
import '../Component/supporting.dart';

class PrivacyScreen extends StatefulWidget {
  static const String routeName = '/privacy';
  const PrivacyScreen({super.key});

  @override
  State<PrivacyScreen> createState() => _PrivacyScreenState();
}

class _PrivacyScreenState extends State<PrivacyScreen> {
  bool finger = false;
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
          'امنیت و حریم خصوصی',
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
      body: Column(
        spacing: 15,
        children: [
          ListTile(
            leading: CircleAvatar(
              radius: 25,
              backgroundColor: Theme.of(context).primaryColor,
              child: Center(
                child: Icon(
                  Iconsax.key_outline,
                  color: Colors.white,
                ),
              ),
            ),
            title: Text(
              'تغییر رمز عبور',
            ),
            trailing: Icon(
              Iconsax.arrow_left_2_outline,
              color: Theme.of(context).primaryColor,
            ),
            onTap: () {
              Navigator.pushNamed(context, EditPasswordScreen.routeName);
            },
          ),
          Opacity(
            opacity: 0.5,
            child: ListTile(
              leading: CircleAvatar(
                radius: 25,
                backgroundColor: Theme.of(context).primaryColor,
                child: Center(
                  child: Icon(
                    Iconsax.finger_scan_outline,
                    color: Colors.white,
                  ),
                ),
              ),
              title: Text(
                'ورود با اثر انگشت',
              ),
              trailing: SizedBox(
                  child: Switch(
                value: finger,
                onChanged: (value) {
                  // setState(() {
                  //   finger = value;
                  // });
                },
                padding: EdgeInsets.zero,
              )),
            ),
          ),
        ],
      ),
    );
  }
}
