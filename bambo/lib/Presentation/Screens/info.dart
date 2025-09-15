import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import '../../Data/App/dynamic_data.dart';
import '../../Data/Models/social_media/social.dart';
import '../../Data/Models/social_media/social_media.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:smooth_corner_updated/smooth_corner.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../Constant/urls.dart';
import '../../Logic/Providers/Api/api_connection.dart';
import '../Component/supporting.dart';

class InfoScreen extends StatefulWidget {
  static const String routeName = '/info';

  const InfoScreen({super.key});

  @override
  State<InfoScreen> createState() => _InfoScreenState();
}

class _InfoScreenState extends State<InfoScreen> {
  String appVersion = '';

  Future getInfo() async {
    PackageInfo appInfo = await PackageInfo.fromPlatform();
    setState(() {
      appVersion = appInfo.version;
    });

    if (infoProject.aboutUs == null) {
      await getInfoProject(context: context);
      setState(() {});
    }

    if (socialMediaList.isEmpty) {
      await getSocialMediaList(context: context);
      setState(() {});
    }
  }

  Future goToSocialMedia({required SocialMedia socialMedia}) async {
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
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: 80,
                    width: 80,
                    child: Image.network(
                      '${Urls.baseUrl}${socialMedia.logo}',
                      errorBuilder: (BuildContext context, Object exception,
                          StackTrace? stackTrace) {
                        return Icon(
                          Iconsax.gallery_slash_outline,
                          size: 40,
                          color: Colors.grey,
                        );
                      },
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'بامبو در ${socialMedia.title}',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 20),
                  if (socialMedia.social != null)
                    Column(
                      spacing: 10,
                      children: [
                        for (Social social in socialMedia.social!)
                          GestureDetector(
                            onTap: () async {
                              await launchUrl(
                                Uri.parse(social.content!),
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
                                  '${social.title}',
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
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getInfo();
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
          'درباره برنامه',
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
      body: Center(
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 10),
              Center(
                child: Container(
                  margin: const EdgeInsets.all(10),
                  height: 250,
                  width: 250,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/icon/logo_light.png'),
                      fit: BoxFit.fitWidth,
                    ),
                  ),
                ),
              ),
              const Text(
                'بامبو',
                style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              const Text.rich(
                TextSpan(children: [
                  TextSpan(text: 'پلتفرم'),
                  TextSpan(
                    text: ' یکپارچه ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: 'نظرسنجی'),
                ]),
                style: TextStyle(fontSize: 20),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Text(
                  '${infoProject.aboutUs}',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'بامبو در شبکه های اجتماعی',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Wrap(
                  alignment: WrapAlignment.center,
                  children: [
                    for (SocialMedia social in socialMediaList)
                      if (social.social != null)
                        GestureDetector(
                          onTap: () {
                            goToSocialMedia(socialMedia: social);
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SizedBox(
                                  height: 40,
                                  width: 40,
                                  child: Image.network(
                                    '${Urls.baseUrl}${social.logo}',
                                    errorBuilder: (BuildContext context,
                                        Object exception,
                                        StackTrace? stackTrace) {
                                      return Icon(
                                        Iconsax.gallery_slash_outline,
                                        size: 35,
                                        color: Colors.grey,
                                      );
                                    },
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                SizedBox(width: 5),
                                Text(
                                  '${social.title}',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                  ],
                ),
              ),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'نسخه برنامه  :  ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Bambo-$appVersion',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 5),
                  Image.asset(
                    'assets/icon/logo_light.png',
                    height: 25,
                  ),
                ],
              ),
              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
      bottomSheet: Container(
        decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(width: 0.3, color: Colors.grey))),
        width: double.infinity,
        padding: const EdgeInsets.all(10),
        child: Row(
          textDirection: TextDirection.ltr,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text.rich(
              textAlign: TextAlign.center,
              TextSpan(
                children: [
                  const TextSpan(
                    text: 'Copyright © 2025 ',
                  ),
                  WidgetSpan(
                    child: Icon(
                      Iconsax.verify_bold,
                      color: Theme.of(context).primaryColor,
                    ),
                    alignment: PlaceholderAlignment.middle,
                  ),
                  WidgetSpan(
                    alignment: PlaceholderAlignment.middle,
                    child: GestureDetector(
                      onTap: () async {
                        await launchUrl(Uri.parse('https://Bambo.ir'));
                      },
                      child: Text(
                        'Bambo',
                        style: TextStyle(
                          color: Theme.of(context).primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const TextSpan(text: ' All Rights Reserved'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
