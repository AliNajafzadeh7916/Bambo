import 'dart:io';

import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:lottie/lottie.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../Data/App/dynamic_data.dart';
import '../../Data/Models/app.dart';
import '/Constant/urls.dart';

class UpdateScreen extends StatefulWidget {
  static String routeName = 'update';
  const UpdateScreen({super.key});

  @override
  State<UpdateScreen> createState() => _UpdateScreenState();
}

class _UpdateScreenState extends State<UpdateScreen> {
  double downloadedPercent = 0;
  bool? isUpdate;
  bool updating = false;
  bool installing = false;
  late String downloadPath;
  Map? infoApp;
  ExpandableController expandableController = ExpandableController();

  checkUpdate() async {
    await Future.delayed(Duration(milliseconds: 1000));
    if (updateAppData == null) {
      isUpdate = true;
    } else {
      isUpdate = false;
    }
    setState(() {});
  }

  @override
  void initState() {
    super.initState();

    checkUpdate();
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
        title: const Text('بروزرسانی'),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: isUpdate == null
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 50, vertical: 10),
                    child: Lottie.asset(
                      'assets/lottie/search.json',
                      height: MediaQuery.of(context).size.width * 0.7,
                      width: MediaQuery.of(context).size.width * 0.7,
                      fit: BoxFit.fill,
                    ),
                  ),
                  const Text(
                    'در حال بررسی وجود بروزرسانی ',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              )
            : isUpdate!
                ? SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 50, vertical: 10),
                          child: Lottie.asset(
                            'assets/lottie/update.json',
                            height: MediaQuery.of(context).size.width * 0.7,
                            width: MediaQuery.of(context).size.width * 0.7,
                            fit: BoxFit.fill,
                          ),
                        ),
                        const Text(
                          'شما بروز هستید',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        const Text(
                          'در حال حاضر از آخرین نسخه حسابچی استفاده می‌کنید',
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        ExpandablePanel(
                          controller: expandableController,
                          header: Container(
                            color: Colors.white24,
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 25,
                                vertical: 20,
                              ),
                              child: Row(
                                children: [
                                  Text(
                                    'امکانات نسخه فعلی',
                                    style: TextStyle(fontSize: 15),
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    '( v${currentAppData!.version} )',
                                    style: const TextStyle(
                                        fontSize: 15, fontFamily: 'Pinar'),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          collapsed: GestureDetector(
                            onTap: () {
                              expandableController.toggle();
                            },
                            child: Row(
                              children: [
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 15),
                                    child: Text(
                                      currentAppData!.feature!,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                          height: 1.6,
                                          color: Colors.black54,
                                          fontSize: 13),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          expanded: GestureDetector(
                            onTap: () {
                              expandableController.toggle();
                            },
                            child: Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 15),
                                  child: Text(
                                    currentAppData!.feature!,
                                    style: const TextStyle(
                                        height: 1.6,
                                        color: Colors.black54,
                                        fontSize: 13),
                                    textAlign: TextAlign.justify,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 50, vertical: 10),
                          child: Lottie.asset(
                            'assets/lottie/newUpdate.json',
                            height: MediaQuery.of(context).size.width * 0.7,
                            width: MediaQuery.of(context).size.width * 0.7,
                            fit: BoxFit.fill,
                          ),
                        ),
                        const Text(
                          'نسخه جدید',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        const Text(
                          'نسخه جدیدی از برنامه در دسترس است',
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 15, vertical: 20),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ExpandablePanel(
                                controller: expandableController,
                                header: Container(
                                  color: Colors.white24,
                                  child: Padding(
                                    padding: EdgeInsets.all(10.0),
                                    child: Row(
                                      children: [
                                        Text(
                                          'امکانات نسخه جدید',
                                          style: TextStyle(fontSize: 15),
                                        ),
                                        SizedBox(width: 5),
                                        Text(
                                          '( v${updateAppData!.version} )',
                                          style: const TextStyle(
                                              fontSize: 15,
                                              fontFamily: 'Pinar'),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                collapsed: GestureDetector(
                                  onTap: () {
                                    expandableController.toggle();
                                  },
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 15),
                                          child: Text(
                                            updateAppData!.feature!,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                                height: 1.6,
                                                color: Colors.black54,
                                                fontSize: 13),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                expanded: GestureDetector(
                                  onTap: () {
                                    expandableController.toggle();
                                  },
                                  child: Row(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 15),
                                        child: Text(
                                          updateAppData!.feature!,
                                          style: const TextStyle(
                                              height: 1.6,
                                              color: Colors.black54,
                                              fontSize: 13),
                                          textAlign: TextAlign.justify,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(height: 30),
                              Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        child: GestureDetector(
                                          onTap: () async {
                                            await launchUrl(
                                              Uri.parse(
                                                '${Urls.baseUrl}${updateAppData!.app}',
                                              ),
                                            );
                                          },
                                          child: Container(
                                            height: 60,
                                            padding: const EdgeInsets.all(10),
                                            decoration: BoxDecoration(
                                              color:
                                                  Colors.greenAccent.shade100,
                                              border: Border.all(
                                                width: 1,
                                                color:
                                                    Colors.greenAccent.shade700,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  'دریافت از بازار',
                                                  style: TextStyle(
                                                    color:
                                                        Colors.green.shade600,
                                                    fontSize: 18,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                  textAlign: TextAlign.center,
                                                ),
                                                SizedBox(width: 10),
                                                Image.asset(
                                                  'assets/images/bazar.png',
                                                  height: 30,
                                                  width: 30,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 20),
                                      Expanded(
                                        child: GestureDetector(
                                          onTap: () async {
                                            await launchUrl(
                                              Uri.parse(
                                                '${Urls.baseUrl}${updateAppData!.app}',
                                              ),
                                            );
                                          },
                                          child: Container(
                                            height: 60,
                                            padding: const EdgeInsets.all(10),
                                            decoration: BoxDecoration(
                                              color: Colors
                                                  .lightBlueAccent.shade100,
                                              border: Border.all(
                                                width: 1,
                                                color: Colors
                                                    .lightBlueAccent.shade700,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  'دریافت از مایکت',
                                                  style: TextStyle(
                                                      color:
                                                          Colors.blue.shade800,
                                                      fontSize: 18,
                                                      fontWeight:
                                                          FontWeight.bold),
                                                  textAlign: TextAlign.center,
                                                ),
                                                SizedBox(width: 10),
                                                Image.asset(
                                                  'assets/images/myket.png',
                                                  height: 30,
                                                  width: 30,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 20),
                                  GestureDetector(
                                    onTap: () async {
                                      await launchUrl(
                                        Uri.parse(
                                            '${Urls.baseUrl}${updateAppData!.app}'),
                                        mode: LaunchMode.externalApplication,
                                      );
                                    },
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Expanded(
                                          child: Container(
                                            height: 60,
                                            padding: const EdgeInsets.all(10),
                                            decoration: BoxDecoration(
                                              color:
                                                  Colors.orangeAccent.shade100,
                                              border: Border.all(
                                                width: 1,
                                                color: Colors
                                                    .orangeAccent.shade700,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  'دانلود مستقیم',
                                                  style: TextStyle(
                                                    color: Colors
                                                        .deepOrange.shade600,
                                                    fontSize: 18,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                  textAlign: TextAlign.center,
                                                ),
                                                const SizedBox(width: 5),
                                                Brand(
                                                  Brands.android_os,
                                                  size: 40,
                                                  colorFilter: ColorFilter.mode(
                                                      Colors.deepOrange,
                                                      BlendMode.srcATop),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 30),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
      ),
    );
  }
}

Future updateSheet({
  required BuildContext context,
  required AppData updateData,
  required AppData? currentData,
}) async {
  ExpandableController expandableController = ExpandableController();

  await showModalBottomSheet(
    isDismissible: currentData == null ? false : true,
    enableDrag: currentData == null ? false : true,
    barrierColor: Colors.transparent,
    context: context,
    isScrollControlled: true,
    sheetAnimationStyle: AnimationStyle(
      curve: Curves.easeInOut,
      duration: const Duration(milliseconds: 1000),
      reverseCurve: Curves.easeInOut,
      reverseDuration: const Duration(milliseconds: 500),
    ),
    backgroundColor: const Color(0x00FFFFFF),
    builder: (context) {
      return PopScope(
        canPop: currentData == null ? false : true,
        onPopInvokedWithResult: (result, t) {
          if (currentData == null) {
            exit(0);
          }
        },
        child: StatefulBuilder(builder: (context, changeState) {
          return Container(
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.red,
                  offset: Offset(0, -1),
                  blurRadius: 10,
                ),
              ],
            ),
            child: SizedBox(
              child: SingleChildScrollView(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 50,
                        height: 5,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(50),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 50, vertical: 10),
                        child: Lottie.asset(
                          'assets/lottie/newUpdate.json',
                          height: MediaQuery.of(context).size.width * 0.5,
                          width: MediaQuery.of(context).size.width * 0.5,
                          fit: BoxFit.fill,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'نسخه جدید نرم‌افزار منتشر شد!',
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Text(
                              'با بروزرسانی، می‌توانید از امکانات جدید و بهبودهای ویژه بهره‌مند شوید.',
                              textAlign: TextAlign.center,
                              softWrap:
                                  true, // اجازه می‌دهد متن به خط بعدی برود
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      ExpandablePanel(
                        controller: expandableController,
                        header: Container(
                          color: Colors.white24,
                          child: Padding(
                            padding: EdgeInsets.all(10.0),
                            child: Row(
                              children: [
                                Text(
                                  'امکانات نسخه جدید',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(width: 5),
                                Text(
                                  'v${updateData.version}',
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: 'Pinar',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        collapsed: GestureDetector(
                          onTap: () {
                            expandableController.toggle();
                          },
                          child: Row(
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 15),
                                  child: Text(
                                    '${updateData.feature}',
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                        height: 1.6,
                                        color: Colors.black54,
                                        fontSize: 13),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        expanded: GestureDetector(
                          onTap: () {
                            expandableController.toggle();
                          },
                          child: Row(
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 15),
                                child: Text(
                                  '${updateData.feature}',
                                  style: const TextStyle(
                                      height: 1.6,
                                      color: Colors.black54,
                                      fontSize: 13),
                                  textAlign: TextAlign.justify,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () async {
                                    await launchUrl(
                                      Uri.parse(
                                          '${Urls.baseUrl}${updateData.app}'),
                                    );
                                  },
                                  child: Container(
                                    height: 60,
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: Colors.greenAccent.shade100,
                                      border: Border.all(
                                        width: 1,
                                        color: Colors.greenAccent.shade700,
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          'دریافت از بازار',
                                          style: TextStyle(
                                            color: Colors.green.shade600,
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                        SizedBox(width: 10),
                                        Image.asset(
                                          'assets/images/bazar.png',
                                          height: 30,
                                          width: 30,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 15),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () async {
                                    await launchUrl(
                                      Uri.parse(
                                          '${Urls.baseUrl}${updateData.app}'),
                                    );
                                  },
                                  child: Container(
                                    height: 60,
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: Colors.lightBlueAccent.shade100,
                                      border: Border.all(
                                        width: 1,
                                        color: Colors.lightBlueAccent.shade700,
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          'دریافت از مایکت',
                                          style: TextStyle(
                                              color: Colors.blue.shade800,
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold),
                                          textAlign: TextAlign.center,
                                        ),
                                        SizedBox(width: 10),
                                        Image.asset(
                                          'assets/images/myket.png',
                                          height: 30,
                                          width: 30,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 15),
                          GestureDetector(
                            onTap: () async {
                              await launchUrl(
                                Uri.parse('${Urls.baseUrl}${updateData.app}'),
                                mode: LaunchMode.externalApplication,
                              );
                            },
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Expanded(
                                  child: Container(
                                    height: 60,
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: Colors.orangeAccent.shade100,
                                      border: Border.all(
                                        width: 1,
                                        color: Colors.orangeAccent.shade700,
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          'دانلود مستقیم',
                                          style: TextStyle(
                                            color: Colors.deepOrange.shade600,
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                        const SizedBox(width: 5),
                                        Brand(
                                          Brands.android_os,
                                          size: 40,
                                          colorFilter: ColorFilter.mode(
                                              Colors.deepOrange,
                                              BlendMode.srcATop),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 15),
                          GestureDetector(
                            onTap: currentData == null
                                ? () {
                                    exit(0);
                                  }
                                : () {
                                    Navigator.pop(context);
                                  },
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Expanded(
                                  child: Container(
                                    height: 60,
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: Colors.red,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          currentData == null
                                              ? 'خروج از برنامه'
                                              : 'رد کردن',
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
      );
    },
  );
  await Future.delayed(Duration(milliseconds: 500));
}
