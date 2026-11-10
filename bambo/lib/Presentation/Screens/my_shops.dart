import 'package:app_links/app_links.dart';
import 'package:bambo/Data/App/dynamic_data.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../Data/Models/shop_data/shop_data.dart';
import '../../env/env.dart';
import 'add_shop.dart';
import 'package:smooth_corner_updated/smooth_corner.dart';

import '../../Constant/urls.dart';
import '../../Logic/Providers/Api/api_connection.dart';
import '../Component/supporting.dart';
import 'my_shop.dart';

class MyShopsScreen extends StatefulWidget {
  const MyShopsScreen({super.key});

  static String routeName = '/myShopsScreen';

  @override
  State<MyShopsScreen> createState() => _MyShopsScreenState();
}

class _MyShopsScreenState extends State<MyShopsScreen> {
  List<ShopData>? myShops;
  final appLinks = AppLinks();

  Future acceptPayment({required ShopData shop}) async {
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
              title: Align(
                child: Column(
                  children: [
                    Text(
                      '✅ پرداخت با موفقیت انجام شد',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'پرداخت شما با موفقیت انجام شد. فروشگاه شما اکنون فعال شده و در اپلیکیشن نمایش داده خواهد شد. از همراهی شما سپاسگزاریم! 🎉',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black54),
                  ),
                ],
              ),
              actions: [
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: GestureDetector(
                        onTap: () async {
                          await Navigator.pushNamed(
                            context,
                            MyShopScreen.routeName,
                            arguments: shop,
                          );
                          Navigator.pop(context);
                          setState(() {
                            myShops = null;
                          });
                          getShops();
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 5),
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          height: 45,
                          decoration: ShapeDecoration(
                            color: Theme.of(context).primaryColor,
                            shape: SmoothRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                              smoothness: 1,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              'ورود به فروشگاه',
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
          },
        );
      },
    );
  }

  Future acceptShop({required ShopData shop}) async {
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
              title: Align(
                child: Column(
                  children: [
                    Text(
                      'تبریک! فروشگاه شما تأیید شد.',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'توضیحات وضعیت:',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black54),
                  ),
                  Text(
                    '${shop.status!.description!}',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    'فروشگاه شما با موفقیت تأیید شده است. برای فعال‌سازی و نمایش در اپلیکیشن، لطفاً هزینه پلن انتخابی خود را پرداخت کنید.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black54),
                  ),
                ],
              ),
              actions: [
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: GestureDetector(
                        onTap: () async {
                          await launchUrl(
                            Uri(
                              scheme: 'https',
                              host: Env.domain.substring(8),
                              path: 'payment/',
                              queryParameters: {
                                'Code': shop.code.toString(),
                                'Session': userData.session!.session,
                              },
                            ),
                            mode: LaunchMode.externalApplication,
                          );
                          appLinks.uriLinkStream.listen((uri) {
                            if (uri.path.toLowerCase().contains('ok')) {
                              Navigator.pop(context);
                              acceptPayment( shop: shop);
                            }
                          });
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 5),
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          height: 45,
                          decoration: ShapeDecoration(
                            color: Theme.of(context).primaryColor,
                            shape: SmoothRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                              smoothness: 1,
                            ),
                          ),
                          child: Center(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Iconsax.card_pos_outline,
                                  color: Colors.white,
                                ),
                                SizedBox(width: 5),
                                Text(
                                  'پرداخت هزینه',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 5),
                    Expanded(
                      flex: 2,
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
                          child: Center(child: Text('انصراف')),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future rejectShop({required ShopData shop}) async {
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
              title: Align(
                child: Column(
                  children: [
                    Text(
                      'متأسفیم! درخواست شما رد شد.',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'درخواست ثبت فروشگاه شما به دلیل زیر رد شده است:',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black54),
                  ),
                  Text(
                    '${shop.status!.description!}',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    'لطفاً اطلاعات را بررسی کرده و درخواست خود را مجدداً ارسال کنید.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black54),
                  ),
                ],
              ),
              actions: [
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AddShopScreen.routeName,
                            arguments: shop,
                          );
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 5),
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          height: 45,
                          decoration: ShapeDecoration(
                            color: Theme.of(context).primaryColor,
                            shape: SmoothRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                              smoothness: 1,
                            ),
                          ),
                          child: Center(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Iconsax.refresh_2_bold,
                                  color: Colors.white,
                                ),
                                SizedBox(width: 5),
                                Text(
                                  'درخواست مجدد',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 5),
                    Expanded(
                      flex: 2,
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
                          child: Center(child: Text('بستن')),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future pendingShop() async {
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
              title: Align(
                child: Column(
                  children: [
                    Text(
                      'درخواست شما در حال بررسی است',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'اطلاعات ثبت‌شده برای فروشگاه شما توسط تیم ما در حال بررسی است. نتیجه بررسی طی ۲۴ تا ۴۸ ساعت آینده به شما اطلاع داده خواهد شد.از صبر و شکیبایی شما سپاسگزاریم. 🙏',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black54),
                  ),
                ],
              ),
              actions: [
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 5),
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          height: 45,
                          decoration: ShapeDecoration(
                            color: Theme.of(context).primaryColor,
                            shape: SmoothRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                              smoothness: 1,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              'متوجه شدم',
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
          },
        );
      },
    );
  }

  Future getShops() async {
    myShops = await getShopUserList(context: context, status: null);
    setState(() {});
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getShops();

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
            'فروشگاه های من',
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
        body: myShops != null
            ? myShops!.isNotEmpty
                  ? SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 20,
                          children: [
                            for (ShopData shop in myShops!)
                              GestureDetector(
                                onTap: shop.status!.status == -1
                                    ? () {
                                        rejectShop(shop: shop);
                                      }
                                    : shop.status!.status == 1
                                    ? () {
                                        pendingShop();
                                      }
                                    : shop.status!.status == 2
                                    ? () {
                                        acceptShop(shop: shop);
                                      }
                                    : shop.status!.status == 3
                                    ? () async {
                                        await Navigator.pushNamed(
                                          context,
                                          MyShopScreen.routeName,
                                          arguments: shop,
                                        );
                                        setState(() {
                                          myShops = null;
                                        });
                                        getShops();
                                      }
                                    : () {},
                                child: Container(
                                  color: Colors.transparent,
                                  child: Row(
                                    children: [
                                      Container(
                                        height: 70,
                                        width: 70,
                                        decoration: ShapeDecoration(
                                          shape: SmoothRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                            smoothness: 1,
                                          ),
                                          color: Colors.amber,
                                        ),
                                        child: SmoothClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          smoothness: 1,
                                          child: Image.network(
                                            '${Urls.baseUrl}${shop.image?.image}',
                                            errorBuilder:
                                                (
                                                  BuildContext context,
                                                  Object exception,
                                                  StackTrace? stackTrace,
                                                ) {
                                                  return Image.asset(
                                                    'assets/icon/icon.png',
                                                    fit: BoxFit.cover,
                                                  );
                                                },
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 15),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisSize: MainAxisSize.min,
                                          spacing: 5,
                                          children: [
                                            Row(
                                              children: [
                                                Flexible(
                                                  child: Text(
                                                    shop.name!,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: TextStyle(
                                                      fontSize: 15,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(width: 3),
                                                if (shop.blueTick ?? false)
                                                  Icon(
                                                    Iconsax.verify_bold,
                                                    size: 20,
                                                    color: Colors.blueAccent,
                                                  ),
                                              ],
                                            ),
                                            Text(
                                              '${shop.subCategory?.first.name}',
                                              style: TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            Text.rich(
                                              TextSpan(
                                                text: 'وضعیت : ',
                                                style: TextStyle(fontSize: 13),
                                                children: [
                                                  WidgetSpan(
                                                    alignment:
                                                        PlaceholderAlignment
                                                            .middle,
                                                    child: Container(
                                                      padding:
                                                          const EdgeInsets.symmetric(
                                                            horizontal: 8,
                                                          ),
                                                      decoration: BoxDecoration(
                                                        color:
                                                            shop
                                                                    .status!
                                                                    .status ==
                                                                -1
                                                            ? Color(
                                                                0xFFFF616D,
                                                              ).withAlpha(50)
                                                            : shop
                                                                      .status!
                                                                      .status ==
                                                                  1
                                                            ? Color(
                                                                0xFFFFB37C,
                                                              ).withAlpha(50)
                                                            : shop
                                                                      .status!
                                                                      .status ==
                                                                  2
                                                            ? Theme.of(context)
                                                                  .primaryColor
                                                                  .withAlpha(50)
                                                            : shop
                                                                      .status!
                                                                      .status ==
                                                                  3
                                                            ? Color(
                                                                0xFF3AC0A0,
                                                              ).withAlpha(50)
                                                            : Colors.grey
                                                                  .withAlpha(
                                                                    50,
                                                                  ),
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              20,
                                                            ),
                                                      ),
                                                      child: Text(
                                                        shop.status!.status ==
                                                                -1
                                                            ? 'رد شده'
                                                            : shop
                                                                      .status!
                                                                      .status ==
                                                                  1
                                                            ? 'در حال بررسی'
                                                            : shop
                                                                      .status!
                                                                      .status ==
                                                                  2
                                                            ? 'در انتظار پرداخت'
                                                            : shop
                                                                      .status!
                                                                      .status ==
                                                                  3
                                                            ? 'تایید شده'
                                                            : 'نامشخص',
                                                        style: TextStyle(
                                                          fontSize: 13,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          color:
                                                              shop
                                                                      .status!
                                                                      .status ==
                                                                  -1
                                                              ? Color(
                                                                  0xFFFF616D,
                                                                )
                                                              : shop
                                                                        .status!
                                                                        .status ==
                                                                    1
                                                              ? Color(
                                                                  0xFFFFB37C,
                                                                )
                                                              : shop
                                                                        .status!
                                                                        .status ==
                                                                    2
                                                              ? Theme.of(
                                                                  context,
                                                                ).primaryColor
                                                              : shop
                                                                        .status!
                                                                        .status ==
                                                                    3
                                                              ? Color(
                                                                  0xFF3AC0A0,
                                                                )
                                                              : Colors.grey,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    )
                  : Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Iconsax.shop_outline,
                            size: 60,
                            color: Colors.black54,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'هنوز فروشگاهی ثبت نشده',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    )
            : Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    LoadingAnimationWidget.staggeredDotsWave(
                      color: Theme.of(context).primaryColor,
                      size: 40,
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'در حال بارگذاری',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
        floatingActionButton: IconButton(
          onPressed: () async {
            await Navigator.pushNamed(context, AddShopScreen.routeName);
            setState(() {
              myShops = null;
            });
            getShops();
          },
          icon: CircleAvatar(
            radius: 30,
            backgroundColor: Theme.of(context).primaryColor,
            child: Center(
              child: Icon(
                Iconsax.shop_add_outline,
                color: Colors.white,
                size: 28,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// top: size.height * 0.058,
// left: size.width * 0.042,
