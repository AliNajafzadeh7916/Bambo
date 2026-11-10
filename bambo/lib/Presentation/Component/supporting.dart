import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import '../../Data/App/dynamic_data.dart';
import 'package:smooth_corner_updated/smooth_corner.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../Data/Models/shop_data_info/phone.dart';
import '../Screens/faq.dart';

Future supporting(BuildContext context) async {
  showModalBottomSheet(
    context: context,
    builder: (context) {
      return StatefulBuilder(builder: (context, changeState) {
        return Container(
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: SmoothRectangleBorder(
              borderRadius: BorderRadius.circular(40),
              smoothness: 0.6,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                margin: const EdgeInsets.symmetric(vertical: 15),
                width: 50,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              Text(
                'بامبو لاین',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Text(
                  'این پلتفرم سعی در تنظیم و ارائه بهترین رده بندی ها را به مصرف کنندگان را دارد',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black54,
                  ),
                ),
              ),
              SizedBox(height: 10),
              Divider(
                height: 0,
                color: Colors.grey.shade300,
              ),
              ListTile(
                leading: Icon(
                  Iconsax.message_question_outline,
                ),
                title: Text(
                  'سوالات متداول',
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, FAQScreen.routeName);
                },
              ),
              Divider(
                height: 0,
                color: Colors.grey.shade300,
              ),
              ListTile(
                leading: Icon(
                  Iconsax.messages_outline,
                ),
                title: Text(
                  'گفتگو',
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                onTap: () async {
                  await launchUrl(
                    Uri.parse(
                      infoProject.chatOnlineLink ?? 'https://bamboo24.ir',
                    ),
                  );
                },
              ),
              Divider(
                height: 0,
                color: Colors.grey.shade300,
              ),
              ListTile(
                leading: Icon(
                  Iconsax.call_calling_outline,
                ),
                title: Text(
                  'تماس',
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                onTap: () async {
                  Navigator.pop(context);

                  goToCall(context: context);
                },
              ),
            ],
          ),
        );
      });
    },
  );
}

Future goToCall({required BuildContext context}) async {
  showDialog(
    context: context,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, changeState) {
          return AlertDialog(
            shape: SmoothRectangleBorder(
              borderRadius: BorderRadius.circular(25),
              smoothness: 1,
            ),
            icon: Icon(
              Iconsax.call_bold,
              color: Colors.black,
              size: 30,
            ),
            title: Align(
              child: Text(
                'تماس با بامبو',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            content: Column(
              spacing: 10,
              mainAxisSize: MainAxisSize.min,
              children: [
                for (Phone phone in supportPhoneList)
                  GestureDetector(
                    onTap: () async {
                      await launchUrl(
                        Uri.parse('tel:${phone.phone!}'),
                        mode: LaunchMode.externalApplication,
                      );
                    },
                    child: Container(
                      margin: EdgeInsets.symmetric(horizontal: 5),
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      height: 50,
                      decoration: ShapeDecoration(
                        color: Theme.of(context).primaryColor,
                        shape: SmoothRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          smoothness: 1,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          '${phone.title}',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w400,
                            fontSize: 17,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      );
    },
  );
}
