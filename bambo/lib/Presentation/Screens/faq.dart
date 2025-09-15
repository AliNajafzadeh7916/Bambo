import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';

import '../../Data/App/dynamic_data.dart';
import '../../Logic/Providers/Api/api_connection.dart';

class FAQScreen extends StatefulWidget {
  const FAQScreen({super.key});
  static String routeName = '/FAQScreen';

  @override
  State<FAQScreen> createState() => _FAQScreenState();
}

class _FAQScreenState extends State<FAQScreen> {
  Future getFaq() async {
    if (faqList.isEmpty) {
      await getFAQ(context: context);
      setState(() {});
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getFaq();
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
            'سوالات متداول',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
          ),
          centerTitle: true,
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
                      'مرکز راهنمایی و سوالات متداول',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                for (int index = 0; index < faqList.length; index++)
                  Column(
                    children: [
                      ExpandablePanel(
                        theme: ExpandableThemeData(
                          iconSize: 30,
                          iconColor: Theme.of(context).primaryColor,
                        ),
                        header: Row(
                          children: [
                            Expanded(
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 10),
                                child: Text(
                                  '${index + 1}-  ${faqList[index].question}',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                        collapsed: Row(),
                        expanded: Row(
                          children: [
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10,
                                ),
                                child: Text('${faqList[index].answer}'),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Divider(),
                    ],
                  )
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
