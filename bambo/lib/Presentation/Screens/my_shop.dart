import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../Data/Models/shop_data/shop_data.dart';
import '../../Data/Models/shop_data_info/shop_data_info.dart';
import 'add_shop.dart';
import 'package:smooth_corner_updated/smooth_corner.dart';

import '../../Constant/urls.dart';
import '../../Logic/Providers/Api/api_connection.dart';
import '../Component/supporting.dart';
import 'reply_comment_shop.dart';

class MyShopScreen extends StatefulWidget {
  const MyShopScreen({super.key});
  static String routeName = '/myShopScreen';

  @override
  State<MyShopScreen> createState() => _MyShopScreenState();
}

class _MyShopScreenState extends State<MyShopScreen> {
  int status = 3;
  late ShopData args;
  ShopDataInfo? info;
  Future getInfo() async {
    info = await getFullShopInfo(
      context: context,
      code: args.code!,
    );

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    args = ModalRoute.of(context)!.settings.arguments as ShopData;

    if (info == null) {
      getInfo();
    }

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
            'فروشگاه من',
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
                Row(
                  children: [
                    Container(
                      height: 90,
                      width: 90,
                      decoration: ShapeDecoration(
                        shape: SmoothRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          smoothness: 1,
                        ),
                        color: Colors.amber,
                      ),
                      child: SmoothClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        smoothness: 1,
                        child: Image.network(
                          info != null
                              ? '${Urls.baseUrl}${info!.image?.first.image}'
                              : '${Urls.baseUrl}${args.image?.image}',
                          errorBuilder: (BuildContext context, Object exception,
                              StackTrace? stackTrace) {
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
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      spacing: 5,
                      children: [
                        Text(
                          info != null ? '${info!.name}' : '${args.name}',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        info != null
                            ? Text(
                                '${info!.subCategory?.first.name}',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              )
                            : Row(
                                children: [
                                  Text(
                                    'در حال بارگذاری',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  LoadingAnimationWidget.staggeredDotsWave(
                                    color: Theme.of(context).primaryColor,
                                    size: 25,
                                  ),
                                ],
                              ),
                        Row(
                          children: [
                            Text(
                              'وضعیت : ',
                              style: TextStyle(
                                fontSize: 13,
                              ),
                            ),
                            Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8),
                              decoration: BoxDecoration(
                                color: args.status!.status == -1
                                    ? Color(0xFFFF616D).withAlpha(50)
                                    : args.status!.status == 1
                                        ? Color(0xFFFFB37C).withAlpha(50)
                                        : args.status!.status == 2
                                            ? Theme.of(context)
                                                .primaryColor
                                                .withAlpha(50)
                                            : args.status!.status == 3
                                                ? Color(0xFF3AC0A0)
                                                    .withAlpha(50)
                                                : Colors.grey.withAlpha(50),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                args.status!.status == -1
                                    ? 'رد شده'
                                    : args.status!.status == 1
                                        ? 'در حال بررسی'
                                        : args.status!.status == 2
                                            ? 'در انتظار پرداخت'
                                            : args.status!.status == 3
                                                ? 'تایید شده - ' +
                                                    (args.isActive!
                                                        ? 'فعال'
                                                        : 'غیرفعال')
                                                : 'نامشخص',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: args.status!.status == -1
                                      ? Color(0xFFFF616D)
                                      : args.status!.status == 1
                                          ? Color(0xFFFFB37C)
                                          : args.status!.status == 2
                                              ? Theme.of(context).primaryColor
                                              : args.status!.status == 3
                                                  ? Color(0xFF3AC0A0)
                                                  : Colors.grey,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    )
                  ],
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    Text(
                      'آمار کلی فروشگاه',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        height: 60,
                        decoration: ShapeDecoration(
                          color: Theme.of(context).primaryColor,
                          shape: SmoothRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            smoothness: 1,
                          ),
                        ),
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Iconsax.star_bold,
                                color: Colors.white,
                              ),
                              SizedBox(width: 5),
                              Text(
                                'میانگین امتیار : ${info?.avgRating ?? '...'}',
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
                    SizedBox(width: 10),
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        height: 60,
                        decoration: ShapeDecoration(
                          color: Theme.of(context).primaryColor,
                          shape: SmoothRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            smoothness: 1,
                          ),
                        ),
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Iconsax.status_up_bold,
                                color: Colors.white,
                              ),
                              SizedBox(width: 5),
                              Text(
                                'تعداد بازدیدها: ${info?.nView ?? '...'}',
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
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        height: 60,
                        decoration: ShapeDecoration(
                          color: Theme.of(context).primaryColor,
                          shape: SmoothRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            smoothness: 1,
                          ),
                        ),
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Iconsax.like_bold,
                                color: Colors.white,
                              ),
                              SizedBox(width: 5),
                              Text(
                                'تعداد نظرات ثبت‌شده: ${info?.nComment ?? '...'} نظر',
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
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      'نظرات کاربران',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    radius: 25,
                    backgroundColor: Theme.of(context).primaryColor,
                    child: Center(
                      child: Icon(
                        Iconsax.like_dislike_bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  title: Text('نظرات ثبت‌شده کاربران'),
                  subtitle: Text(
                    'مدیریت و پاسخ نظرات کاربران',
                    style: TextStyle(color: Colors.black54),
                  ),
                  trailing: Icon(
                    Iconsax.arrow_left_2_outline,
                    color: Theme.of(context).primaryColor,
                  ),
                  onTap: () {
                    Navigator.pushNamed(
                        context, ReplyCommentShopScreen.routeName,
                        arguments: info);
                  },
                ),
                Row(
                  children: [
                    Text(
                      'مدیریت فروشگاه',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    radius: 25,
                    backgroundColor: Theme.of(context).primaryColor,
                    child: Center(
                      child: Icon(
                        Iconsax.shop_bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  title: Text('مدیریت فروشگاه'),
                  subtitle: Text(
                    'ویرایش اطلاعات فروشگاه و..',
                    style: TextStyle(color: Colors.black54),
                  ),
                  trailing: Icon(
                    Iconsax.arrow_left_2_outline,
                    color: Theme.of(context).primaryColor,
                  ),
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      AddShopScreen.routeName,
                      arguments: args,
                    );
                  },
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
