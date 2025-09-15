import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'edit_info.dart';
import 'sessions.dart';
import '../Component/supporting.dart';
import 'edit_phone.dart';

class AccountScreen extends StatefulWidget {
  static const String routeName = '/account';
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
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
          'حساب کاربری',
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
                  Iconsax.user_outline,
                  color: Colors.white,
                ),
              ),
            ),
            title: Text(
              'تغییر اطلاعات کاربر',
            ),
            trailing: Icon(
              Iconsax.arrow_left_2_outline,
              color: Theme.of(context).primaryColor,
            ),
            onTap: () {
              Navigator.pushNamed(context, EditInfoScreen.routeName);
            },
          ),
          ListTile(
            leading: CircleAvatar(
              radius: 25,
              backgroundColor: Theme.of(context).primaryColor,
              child: Center(
                child: Icon(
                  Iconsax.user_outline,
                  color: Colors.white,
                ),
              ),
            ),
            title: Text(
              'تغییر شماره تلفن همراه',
            ),
            trailing: Icon(
              Iconsax.arrow_left_2_outline,
              color: Theme.of(context).primaryColor,
            ),
            onTap: () {
              Navigator.pushNamed(context, EditPhoneScreen.routeName);
            },
          ),
          ListTile(
            leading: CircleAvatar(
              radius: 25,
              backgroundColor: Theme.of(context).primaryColor,
              child: Center(
                child: Icon(
                  Iconsax.monitor_mobbile_outline,
                  color: Colors.white,
                ),
              ),
            ),
            title: Text(
              'نشست و دستگاه‌های فعال',
            ),
            trailing: Icon(
              Iconsax.arrow_left_2_outline,
              color: Theme.of(context).primaryColor,
            ),
            onTap: () {
              Navigator.pushNamed(context, SessionScreen.routeName);
            },
          ),
        ],
      ),
    );
  }
}
