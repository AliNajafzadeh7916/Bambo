import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import '../../Data/App/dynamic_data.dart';

import '../../Logic/Providers/Api/api_connection.dart';
import '../Component/supporting.dart';

class PolicyScreen extends StatefulWidget {
  const PolicyScreen({super.key});
  static String routeName = '/policy';

  @override
  State<PolicyScreen> createState() => _PolicyScreenState();
}

class _PolicyScreenState extends State<PolicyScreen> {
  Future getInfo() async {
    if (infoProject.policy == null) {
      await getInfoProject(context: context);
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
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
            'قوانین و شرایط',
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
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      'قوانین و شرایط استفاده از اپلیکیشن',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Text(
                  '${infoProject.policy}',
                  textAlign: TextAlign.justify,
                  style: TextStyle(
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// top: size.height * 0.058,
// left: size.width * 0.042,
