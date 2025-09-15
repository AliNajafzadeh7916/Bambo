import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';

import 'package:icons_plus/icons_plus.dart';
import 'profile.dart';
import 'search.dart';
import 'shops.dart';
import 'package:provider/provider.dart';
import 'package:sdga_icons/sdga_icons.dart';
import 'package:smooth_corner_updated/smooth_corner.dart';
import '../../CustomLib/BottomBarBubble/bottom_bar_matu.dart';
import '../../Logic/Providers/Api/api_connection.dart';
import '../../Logic/Providers/Route/routeProvider.dart';
import 'home.dart';

class NavigationScreen extends StatefulWidget {
  static String routeName = '/navigation';

  const NavigationScreen({super.key});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen>
    with SingleTickerProviderStateMixin {
  int currentIndex = 0;
  late TabController tabController;

  Future logoutApp() async {
    showDialog(
        context: context,
        builder: (context) {
          return StatefulBuilder(builder: (context, changeState) {
            return AlertDialog(
              shape: SmoothRectangleBorder(
                borderRadius: BorderRadius.circular(25),
                smoothness: 1,
              ),
              icon: Icon(
                Iconsax.logout_1_outline,
                size: 35,
                color: Colors.black87,
              ),
              title: SizedBox(
                width: MediaQuery.of(context).size.width,
                child: Align(
                  child: Text(
                    'آیا می‌خواهید از برنامه خارج شوید؟',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              actions: [
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 5),
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          height: 45,
                          decoration: ShapeDecoration(
                            color: Color(0XFFF0F3F8),
                            shape: SmoothRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                              smoothness: 1,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              'انصراف',
                              style: TextStyle(
                                  color: Theme.of(context).colorScheme.primary),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 5),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          exit(0);
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 5),
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          height: 45,
                          decoration: ShapeDecoration(
                            color: Color(0XFFFF0022),
                            shape: SmoothRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                              smoothness: 1,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              'خارج شدن',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            );
          });
        });
  }

  Future getInfo() async {
    await getInfoProject(context: context);
    await getFAQ(context: context);
    await getSocialMediaList(context: context);
    await getPhoneOfProject(context: context);
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    tabController =
        TabController(initialIndex: currentIndex, length: 4, vsync: this);
    getInfo();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (value, result) {
        if (currentIndex == 0) {
          logoutApp();
        } else {
          setState(() {
            currentIndex = 0;
          });
          tabController.animateTo(
            currentIndex,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeOut,
          );
        }
      },
      child: SafeArea(
        child: Consumer<RouteProvider>(
          builder: (
            context,
            routeProvider,
            child,
          ) {
            bool showGroupSection = routeProvider.routedProfile;
            if (showGroupSection) {
              routeProvider.routedProfile = false;
              currentIndex = 3;
              tabController.animateTo(currentIndex);
            }

            bool showSearch = routeProvider.routedSearch;
            if (showSearch) {
              routeProvider.routedSearch = false;
              currentIndex = 1;
              tabController.animateTo(currentIndex);
            }

            return Scaffold(
              body: TabBarView(
                physics: const NeverScrollableScrollPhysics(),
                controller: tabController,
                children: [
                  HomeScreen(),
                  SearchScreen(),
                  ShopsScreen(),
                  ProfileScreen(),
                ],
              ),
              bottomNavigationBar: Padding(
                padding: const EdgeInsets.only(bottom: 5),
                child: BottomBarBubble(
                  selectedIndex: tabController.index,
                  color: Theme.of(context).primaryColor,
                  bubbleSize: 10,
                  items: [
                    BottomBarItem(
                      iconBuilder: (selected) => currentIndex == 0
                          ? SDGAIcon(
                              size: 30,
                              SDGAIconsDuotone.home01,
                              color: Theme.of(context).primaryColor,
                              toneOpacity: 0.1,
                            )
                          : SDGAIcon(
                              size: 30,
                              SDGAIconsTwotone.home01,
                              color: Colors.grey,
                            ),
                      label: 'خانه',
                      labelTextStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    BottomBarItem(
                      iconBuilder: (selected) => currentIndex == 1
                          ? SDGAIcon(
                              size: 30,
                              SDGAIconsDuotone.search01,
                              color: Theme.of(context).primaryColor,
                              toneOpacity: 0.1,
                            )
                          : SDGAIcon(
                              size: 30,
                              SDGAIconsTwotone.search01,
                              color: Colors.grey,
                            ),
                      label: 'جستجو',
                      labelTextStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    BottomBarItem(
                      iconBuilder: (selected) => currentIndex == 2
                          ? SDGAIcon(
                              size: 30,
                              SDGAIconsDuotone.store01,
                              color: Theme.of(context).primaryColor,
                              toneOpacity: 0.1,
                            )
                          : SDGAIcon(
                              size: 30,
                              SDGAIconsTwotone.store01,
                              color: Colors.grey,
                            ),
                      label: 'فروشگاه ها',
                      labelTextStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    BottomBarItem(
                      iconBuilder: (selected) => currentIndex == 3
                          ? SDGAIcon(
                              size: 30,
                              SDGAIconsDuotone.userCircle02,
                              color: Theme.of(context).primaryColor,
                              toneOpacity: 0.1,
                            )
                          : SDGAIcon(
                              size: 30,
                              SDGAIconsTwotone.userCircle02,
                              color: Colors.grey,
                            ),
                      label: 'پروفایل',
                      labelTextStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                  onSelect: (index) {
                    setState(() {
                      currentIndex = index;
                    });
                    tabController.animateTo(index);
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
