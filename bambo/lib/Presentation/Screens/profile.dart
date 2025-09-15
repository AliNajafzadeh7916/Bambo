import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:icons_plus/icons_plus.dart';
import '../../Data/App/dynamic_data.dart';
import '../../Logic/Providers/Api/api_connection.dart';
import 'account.dart';
import 'develop.dart';
import 'invite.dart';
import 'my_shops.dart';
import 'policy.dart';
import 'privacy.dart';
import 'splash.dart';
import 'update.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:sdga_icons/sdga_icons.dart';
import 'package:smooth_corner_updated/smooth_corner.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../Constant/urls.dart';
import '../../Data/Models/banner_slide.dart';
import '../../Data/Models/user/user.dart';
import '../Component/supporting.dart';
import 'info.dart';

class ProfileScreen extends StatefulWidget {
  static String routeName = '/profile';
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool fullScreen = true;
  String appVersion = '';
  CarouselSliderController carouselController = CarouselSliderController();
  int currentIndex = 0;
  List<BannerSlide> slides = [BannerSlide()];

  DraggableScrollableController draggableScrollableController =
      DraggableScrollableController();

  Future logoutAccount() async {
    showDialog(
        context: context,
        builder: (context) {
          return StatefulBuilder(builder: (context, changeState) {
            return AlertDialog(
              shape: SmoothRectangleBorder(
                borderRadius: BorderRadius.circular(25),
                smoothness: 1,
              ),
              icon: Icon(Iconsax.logout_1_outline),
              title: Align(
                child: Text(
                  'خروج از حساب کاربری!',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'مطمئن هستید که می‌خواهید از حساب کاربری خود خارج شوید؟',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black87),
                  )
                ],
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
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 5),
                    Expanded(
                      child: GestureDetector(
                        onTap: () async {
                          await logout(context: context);

                          userData = User();

                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            SplashScreen.routeName,
                            (route) => false,
                          );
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
                              'خروج',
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

  Future getSliders() async {
    slides = await getMiniSlider(context: context);
    setState(() {});
  }

  Future getAppVersion() async {
    PackageInfo appInfo = await PackageInfo.fromPlatform();
    setState(() {
      appVersion = appInfo.version;
    });
  }

  @override
  void initState() {
    super.initState();
    getSliders();
    getAppVersion();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFFF0F3F8),
      body: Stack(
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: Column(
              children: [
                AppBar(
                  title: const Text(
                    'پروفایل',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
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
                SizedBox(height: 10),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Image.asset(
                      'assets/images/BackgroundProfile.png',
                      height: 70,
                    ),
                    CircleAvatar(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      backgroundImage: userData.profile == null
                          ? AssetImage('assets/images/avatar.png')
                          : NetworkImage('${Urls.baseUrl}${userData.profile}'),
                      radius: 40,
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Text(
                  '${userData.name!} ${userData.family!}',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  '${userData.phone!.substring(0, 4)} ${userData.phone!.substring(4, 7)} ${userData.phone!.substring(7, 11)}',
                  textDirection: TextDirection.ltr,
                  style: TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),
          DraggableScrollableSheet(
            controller: draggableScrollableController,
            initialChildSize: 0.70,
            minChildSize: 0.70,
            builder: (BuildContext context, ScrollController scrollController) {
              return Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(25),
                  ),
                ),
                child: ListView(
                  controller: scrollController,
                  children: [
                    Align(
                      child: Container(
                          margin: const EdgeInsets.only(top: 15),
                          height: 6,
                          width: 55,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(10),
                          )),
                    ),
                    SizedBox(height: 20),
                    if (slides.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 15),
                        child: CarouselSlider(
                          options: CarouselOptions(
                            autoPlay: slides.length > 1 ? true : false,
                            autoPlayAnimationDuration: Duration(seconds: 3),
                            aspectRatio: 4 / 1,
                            viewportFraction: 1,
                            enableInfiniteScroll:
                                slides.length > 1 ? true : false,
                            initialPage: currentIndex,
                            scrollDirection: Axis.horizontal,
                            onPageChanged: (index, reason) {
                              setState(() {
                                currentIndex = index;
                              });
                            },
                          ),
                          items: slides.map((slide) {
                            return Builder(
                              builder: (BuildContext context) {
                                return GestureDetector(
                                  onTap: () async {
                                    await launchUrl(
                                      Uri.parse(slide.link!),
                                      mode: LaunchMode.externalApplication,
                                    );
                                  },
                                  child: Container(
                                    margin:
                                        EdgeInsets.symmetric(horizontal: 15),
                                    decoration: ShapeDecoration(
                                      color: Colors.grey.shade300,
                                      image: slide.image != null
                                          ? DecorationImage(
                                              image: NetworkImage(
                                                  '${Urls.baseUrl}${slide.image}'),
                                              fit: BoxFit.cover)
                                          : null,
                                      shape: SmoothRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                        smoothness: 1,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          }).toList(),
                        ),
                      ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Text(
                                ' تنظیمات',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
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
                        'حساب کاربری',
                      ),
                      subtitle: Text(
                        'اطلاعات حساب شحصی',
                        style: TextStyle(color: Colors.black54),
                      ),
                      trailing: Icon(
                        Iconsax.arrow_left_2_outline,
                        color: Theme.of(context).primaryColor,
                      ),
                      onTap: () async {
                        await Navigator.pushNamed(
                            context, AccountScreen.routeName);
                        setState(() {});
                      },
                    ),
                    ListTile(
                      leading: CircleAvatar(
                        radius: 25,
                        backgroundColor: Theme.of(context).primaryColor,
                        child: Center(
                          child: Icon(
                            Iconsax.shield_tick_outline,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      title: Text('امنیت و حریم خصوصی'),
                      subtitle: Text(
                        'رمز عبور ، اثر انگشت و ...',
                        style: TextStyle(color: Colors.black54),
                      ),
                      trailing: Icon(
                        Iconsax.arrow_left_2_outline,
                        color: Theme.of(context).primaryColor,
                      ),
                      onTap: () {
                        Navigator.pushNamed(context, PrivacyScreen.routeName);
                      },
                    ),
                    // ListTile(
                    //   leading: CircleAvatar(
                    //     radius: 25,
                    //     backgroundColor: Theme.of(context).primaryColor,
                    //     child: Center(
                    //       child: Icon(
                    //         Iconsax.notification_outline,
                    //         color: Colors.white,
                    //       ),
                    //     ),
                    //   ),
                    //   title: Text('اطلاع رسانی'),
                    //   subtitle: Text(
                    //     'تنظیمات نوتیفیکیشن',
                    //     style: TextStyle(color: Colors.black54),
                    //   ),
                    //   trailing: Icon(
                    //     Iconsax.arrow_left_2_outline,
                    //     color: Theme.of(context).primaryColor,
                    //   ),
                    //   onTap: () {},
                    // ),
                    ListTile(
                      leading: CircleAvatar(
                        radius: 25,
                        backgroundColor: Theme.of(context).primaryColor,
                        child: Transform.scale(
                          scaleX: -1,
                          child: SDGAIcon(
                            SDGAIconsStroke.rocket,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      title: Text('به‌روزرسانی'),
                      subtitle: Text(
                        'بررسی نسخه برنامه',
                        style: TextStyle(color: Colors.black54),
                      ),
                      trailing: Icon(
                        Iconsax.arrow_left_2_outline,
                        color: Theme.of(context).primaryColor,
                      ),
                      onTap: () {
                        Navigator.pushNamed(context, UpdateScreen.routeName);
                      },
                    ),
                    if (userData.character?.code == 915447)
                      ListTile(
                        leading: CircleAvatar(
                          radius: 25,
                          backgroundColor: Theme.of(context).primaryColor,
                          child: Center(
                            child: Icon(
                              Iconsax.shop_outline,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        title: Text('فروشگاه های من'),
                        subtitle: Text(
                          'ثبت و بررسی فروشگاه‌های من',
                          style: TextStyle(color: Colors.black54),
                        ),
                        trailing: Icon(
                          Iconsax.arrow_left_2_outline,
                          color: Theme.of(context).primaryColor,
                        ),
                        onTap: () {
                          Navigator.pushNamed(context, MyShopsScreen.routeName);
                        },
                      ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: Row(
                        children: [
                          Text(
                            ' عمومی',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),
                    ListTile(
                      leading: CircleAvatar(
                        radius: 25,
                        backgroundColor: Theme.of(context).primaryColor,
                        child: Center(
                          child: Icon(
                            Iconsax.message_question_outline,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      title: Text('پشتیبانی'),
                      subtitle: Text(
                        'گفتگو، تماس و سوالات متدوال',
                        style: TextStyle(color: Colors.black54),
                      ),
                      trailing: Icon(
                        Iconsax.arrow_left_2_outline,
                        color: Theme.of(context).primaryColor,
                      ),
                      onTap: () {
                        supporting(context);
                      },
                    ),
                    ListTile(
                      leading: CircleAvatar(
                        radius: 25,
                        backgroundColor: Theme.of(context).primaryColor,
                        child: Center(
                          child: Icon(
                            Iconsax.profile_2user_outline,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      title: Text('دعوت از دوستان'),
                      subtitle: Text(
                        'هدیه برای شما',
                        style: TextStyle(color: Colors.black54),
                      ),
                      trailing: Icon(
                        Iconsax.arrow_left_2_outline,
                        color: Theme.of(context).primaryColor,
                      ),
                      onTap: () {
                        Navigator.pushNamed(context, InviteScreen.routeName);
                      },
                    ),
                    ListTile(
                      leading: CircleAvatar(
                        radius: 25,
                        backgroundColor: Theme.of(context).primaryColor,
                        child: Center(
                          child: Icon(
                            Iconsax.book_1_outline,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      title: Text('قوانین و شرایط'),
                      subtitle: Text(
                        'سیاست‌های حریم خصوصی',
                        style: TextStyle(color: Colors.black54),
                      ),
                      trailing: Icon(
                        Iconsax.arrow_left_2_outline,
                        color: Theme.of(context).primaryColor,
                      ),
                      onTap: () {
                        Navigator.pushNamed(context, PolicyScreen.routeName);
                      },
                    ),
                    ListTile(
                      leading: CircleAvatar(
                        radius: 25,
                        backgroundColor: Theme.of(context).primaryColor,
                        child: Center(
                          child: Image.asset(
                            'assets/icon/logo_dark.png',
                            height: 30,
                            width: 30,
                          ),
                        ),
                      ),
                      title: Text('بامبو'),
                      subtitle: Text(
                        'درباره ما',
                        style: TextStyle(color: Colors.black54),
                      ),
                      trailing: Icon(
                        Iconsax.arrow_left_2_outline,
                        color: Theme.of(context).primaryColor,
                      ),
                      onTap: () {
                        Navigator.pushNamed(context, InfoScreen.routeName);
                      },
                    ),
                    ListTile(
                      leading: CircleAvatar(
                        radius: 25,
                        backgroundColor: Theme.of(context).primaryColor,
                        child: Center(
                          child: Icon(
                            Iconsax.code_circle_outline,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      title: Text('توسعه دهندگان'),
                      subtitle: Text(
                        'اعضای تیم توسعه نرم افزار',
                        style: TextStyle(color: Colors.black54),
                      ),
                      trailing: Icon(
                        Iconsax.arrow_left_2_outline,
                        color: Theme.of(context).primaryColor,
                      ),
                      onTap: () {
                        Navigator.pushNamed(context, DevelopScreen.routeName);
                      },
                    ),
                    ListTile(
                      leading: CircleAvatar(
                        radius: 25,
                        backgroundColor: Color(0XFFE5002B),
                        child: Center(
                          child: Icon(
                            Iconsax.logout_outline,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      title: Text(
                        'خروج از حساب کاربری',
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                      trailing: Icon(
                        Iconsax.arrow_left_2_outline,
                        color: Color(0XFFE5002B),
                      ),
                      onTap: () async {
                        await logoutAccount();
                      },
                    ),
                    SizedBox(height: 20),
                    Column(
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'version $appVersion',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            SizedBox(width: 5),
                            Icon(
                              Bootstrap.android2,
                              color: Theme.of(context).primaryColor,
                              size: 20,
                            ),
                          ],
                        ),
                        Text(
                          'اپلیکیشن نظردهی بامبو',
                          style: TextStyle(color: Colors.black54),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
