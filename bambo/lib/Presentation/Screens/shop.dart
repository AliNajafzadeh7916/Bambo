import 'package:bambo/Presentation/Component/supporting.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../Data/Models/shop_info/phone.dart';
import '../../Data/Models/shop_info/shop_info.dart';
import '../../Logic/Helpers/date.dart';
import '../../Logic/Providers/Api/api_connection.dart';
import '../../env/env.dart';
import '../Component/waiting.dart';
import 'comment_shop.dart';
import 'rate_shop.dart';
import 'package:persian_datetime_picker/persian_datetime_picker.dart';
import 'package:smooth_corner_updated/smooth_corner.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../Constant/urls.dart';
import '../../Data/Models/comment/answer/answer.dart';
import '../../Data/Models/comment/comment.dart';
import '../../Data/Models/shop/shop.dart';
import '../Component/qr.dart';
import '../Component/reply_comment.dart';

class ShopScreen extends StatefulWidget {
  static String routeName = '/shop';

  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  late Shop args;
  ShopInfo? info;
  List<Comment>? comments;
  List<Shop>? similarShop = [Shop()];

  Future getInfo() async {
    showWaiting();
    info = await getShopInfo(context: context, code: args.code!);
    hideWaiting();
    setState(() {});
    getComments();
  }

  Future getComments() async {
    comments = await getCommentOfShopList(
      context: context,
      code: args.code!,
      from: 0,
      to: 3,
    );
    setState(() {});
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    args = ModalRoute.of(context)!.settings.arguments as Shop;
    if (info == null) {
      getInfo();
    }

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
        actions: [
          PopupMenuButton(
            icon: RotatedBox(
              quarterTurns: 1,
              child: Icon(
                Iconsax.more_outline,
                color: Theme.of(context).iconTheme.color,
              ),
            ),
            elevation: 3,
            tooltip: 'گزینه ها',
            shape: SmoothRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              smoothness: 1,
            ),
            itemBuilder: (BuildContext context) {
              return [
                PopupMenuItem(
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Iconsax.share_outline),
                      SizedBox(width: 8),
                      Text('اشتراک گذاری'),
                    ],
                  ),
                  onTap: () async {
                    showQrCode(context: context, link: '${Urls.siteUrl}/shop?code=${info!.code}');
                  },
                ),
                PopupMenuItem(
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Iconsax.info_circle_outline),
                      SizedBox(width: 8),
                      Text('گزارش خدمات دهنده'),
                    ],
                  ),
                  onTap: () async {
                    supporting(context);
                  },
                ),
              ];
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: (args.name != null || info !=null )  ? Column(
          children: [
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        height: 100,
                        width: 100,
                        decoration: ShapeDecoration(
                          shape: SmoothRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            smoothness: 1,
                          ),
                        ),
                        child: SmoothClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          smoothness: 1,
                          child: Image.network(
                            info != null
                                ? '${Urls.baseUrl}${info!.image?.first.image}'
                                : '${Urls.baseUrl}${args.image?.image}',
                            errorBuilder:
                                (
                                  BuildContext context,
                                  Object exception,
                                  StackTrace? stackTrace,
                                ) {
                                  return Icon(
                                    Iconsax.gallery_slash_outline,
                                    size: 90,
                                    color: Colors.grey,
                                  );
                                },
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      SizedBox(width: 15),
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          spacing: 5,
                          children: [
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    info != null ? '${info!.name}' : '${args.name}',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 5),
                                if ( (info?.blueTick ?? false) || (args.blueTick ?? false) )
                                  Icon(
                                    Iconsax.verify_bold,
                                    size: 24,
                                    color: Colors.blueAccent,
                                  ),
                              ],
                            ),
                            SizedBox(height: 3),
                            info != null
                                ? Text(
                                    info!.subCategory?.first.name ?? 'بدون دسته بندی',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: info!.subCategory != null
                                          ? Colors.black
                                          : Colors.black38,
                                    ),
                                  )
                                : Row(
                                    children: [
                                      Text(
                                        'در حال بارگذاری',
                                        style: TextStyle(
                                          fontSize: 16,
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
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          Text.rich(
                            textDirection: TextDirection.ltr,
                            TextSpan(
                              text:
                                  '${(info != null ? info!.avgRating : args.avgRating)!.toDouble()}',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                              ),
                              children: [
                                WidgetSpan(
                                  alignment: PlaceholderAlignment.middle,
                                  child: Icon(
                                    Iconsax.star_bulk,
                                    color: Colors.amber,
                                    size: 20,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            '${info?.nComment ?? '...'} نظر',
                            style: TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                      // if (info?.blueTick ?? false)
                      //   Column(
                      //     children: [
                      //       Icon(
                      //         Iconsax.verify_bold,
                      //         size: 30,
                      //         color: Colors.blueAccent,
                      //       ),
                      //       Text('تایید شده', style: TextStyle(fontSize: 16)),
                      //     ],
                      //   ),
                      GestureDetector(
                        onTap: () async {
                          await launchUrl(
                            Uri.parse(
                              'google.navigation:q=${info?.locationOnMapLat},${info?.locationOnMapLng}',
                            ),
                            mode: LaunchMode.externalApplication,
                          );
                        },
                        child: Column(
                          children: [
                            Icon(Iconsax.location_outline),
                            Text('مسیریابی', style: TextStyle(fontSize: 16)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Divider(height: 40, thickness: 0.5, color: Colors.grey),
            if (info != null)
              Column(
                children: [
                  SizedBox(
                    height: 200,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        for (
                          int i = 0;
                          i <
                              ((info != null && info!.image != null)
                                  ? info!.image!.length
                                  : 1);
                          i++
                        )
                          Container(
                            margin: EdgeInsets.only(
                              left: 10,
                              right: i == 0 ? 20 : 0,
                            ),
                            width: 130,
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
                                    ? '${Urls.baseUrl}${info!.image?[i].image}'
                                    : '${Urls.baseUrl}${args.image?.image}',
                                errorBuilder:
                                    (
                                      BuildContext context,
                                      Object exception,
                                      StackTrace? stackTrace,
                                    ) {
                                      return Image.asset(
                                        'assets/icon/icon.png',
                                      );
                                    },
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text.rich(
                              TextSpan(
                                text: 'درباره خدمات دهنده',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                                children: [
                                  TextSpan(
                                    text: ' ( توضیحات ) ',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 3),
                        Text(
                          '${info!.description}',
                          style: TextStyle(fontSize: 15),
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Text(
                              'آدرس',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 3),
                        Text(
                          '${info!.province!.name} - ${info!.city!.name}',
                          style: TextStyle(fontSize: 15),
                        ),
                        Text(
                          '${info!.address}',
                          style: TextStyle(fontSize: 15),
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Text(
                              'شماره تماس',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 3),
                        Column(
                          spacing: 5,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            for (Phone phone in info!.phone!)
                              Row(
                                children: [
                                  Text(
                                    '${phone.title} : ',
                                    style: TextStyle(fontSize: 15),
                                  ),
                                  Spacer(),
                                  GestureDetector(
                                    onTap: () async {
                                      await launchUrl(
                                        Uri.parse('tel:${phone.phone!}'),
                                      );
                                    },
                                    child: Row(
                                      children: [
                                        Text(
                                          '${phone.phone}',
                                          style: TextStyle(
                                            fontSize: 15,
                                            color: Theme.of(
                                              context,
                                            ).primaryColor,
                                          ),
                                        ),
                                        SizedBox(width: 3),
                                        Icon(
                                          Iconsax.call_bold,
                                          color: Theme.of(context).primaryColor,
                                          size: 22,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        ),
                        SizedBox(height: 10),
                        // if (similarShop == null || similarShop!.isNotEmpty)
                        //   Column(
                        //     children: [
                        //       Row(
                        //         children: [
                        //           Text(
                        //             ' خدمات مشابه',
                        //             style: TextStyle(
                        //               fontSize: 18,
                        //               fontWeight: FontWeight.w600,
                        //             ),
                        //           ),
                        //         ],
                        //       ),
                        //       SizedBox(height: 5),
                        //       if (similarShop != null)
                        //         for (int i = 0; i < 3; i++)
                        //           Padding(
                        //             padding: const EdgeInsets.symmetric(
                        //                 vertical: 10),
                        //             child: GestureDetector(
                        //               onTap: () {
                        //                 Navigator.pushNamed(
                        //                     context, ShopScreen.routeName);
                        //               },
                        //               child: Container(
                        //                 color: Colors.transparent,
                        //                 child: Row(
                        //                   children: [
                        //                     Container(
                        //                       height: 80,
                        //                       width: 80,
                        //                       decoration: ShapeDecoration(
                        //                         shape: SmoothRectangleBorder(
                        //                           borderRadius:
                        //                               BorderRadius.circular(12),
                        //                           smoothness: 1,
                        //                         ),
                        //                         color: Colors.amber,
                        //                       ),
                        //                     ),
                        //                     SizedBox(width: 15),
                        //                     Column(
                        //                       crossAxisAlignment:
                        //                           CrossAxisAlignment.start,
                        //                       mainAxisSize: MainAxisSize.min,
                        //                       spacing: 5,
                        //                       children: [
                        //                         Text(
                        //                           'خدمات دهنده شماره ${i + 1}',
                        //                           style: TextStyle(
                        //                             fontSize: 15,
                        //                             fontWeight: FontWeight.w500,
                        //                           ),
                        //                         ),
                        //                         Text(
                        //                           'دسته بندی',
                        //                           style: TextStyle(
                        //                             fontSize: 13,
                        //                             fontWeight: FontWeight.w500,
                        //                           ),
                        //                         ),
                        //                         Text.rich(
                        //                           textDirection:
                        //                               TextDirection.ltr,
                        //                           TextSpan(
                        //                             text: '0.0',
                        //                             style: TextStyle(
                        //                               fontSize: 12,
                        //                               fontWeight:
                        //                                   FontWeight.w500,
                        //                             ),
                        //                             children: [
                        //                               WidgetSpan(
                        //                                 alignment:
                        //                                     PlaceholderAlignment
                        //                                         .middle,
                        //                                 child: Icon(
                        //                                   Iconsax.star_bulk,
                        //                                   color: Colors.amber,
                        //                                   size: 15,
                        //                                 ),
                        //                               ),
                        //                             ],
                        //                           ),
                        //                         ),
                        //                       ],
                        //                     )
                        //                   ],
                        //                 ),
                        //               ),
                        //             ),
                        //           )
                        //       else
                        //         Center(
                        //           child: Padding(
                        //             padding: const EdgeInsets.symmetric(
                        //                 vertical: 30),
                        //             child: Column(
                        //               children: [
                        //                 LoadingAnimationWidget
                        //                     .staggeredDotsWave(
                        //                   color: Theme.of(context).primaryColor,
                        //                   size: 40,
                        //                 ),
                        //                 const SizedBox(height: 5),
                        //                 Text(
                        //                   'در حال بارگذاری',
                        //                   style: TextStyle(
                        //                     fontSize: 18,
                        //                     fontWeight: FontWeight.w500,
                        //                     color:
                        //                         Theme.of(context).primaryColor,
                        //                   ),
                        //                 ),
                        //               ],
                        //             ),
                        //           ),
                        //         ),
                        //       SizedBox(height: 5),
                        //     ],
                        //   ),
                        Row(
                          children: [
                            Text(
                              'به این ارائه دهنده خدمت نظر دهید',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        Text.rich(
                          TextSpan(
                            text: 'امکان ثبت نظر برای',
                            children: [
                              TextSpan(
                                text:
                                    ' قیمت، کیفیت، تنوع، مشتری مداری و خدمات پس از فروش ',
                                style: TextStyle(
                                  color: Theme.of(context).primaryColor,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          child: Row(
                            children: [
                              Expanded(
                                child: FilledButton(
                                  style: FilledButton.styleFrom(
                                    backgroundColor: Theme.of(
                                      context,
                                    ).colorScheme.primary,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                  ),
                                  onPressed: () {
                                    Navigator.pushNamed(
                                      context,
                                      RateShopScreen.routeName,
                                      arguments: args,
                                    );
                                  },
                                  child: Text(
                                    'ثبت نظر',
                                    style: TextStyle(fontSize: 18),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              'رتبه بندی ها و نظرات',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Spacer(),
                            IconButton(
                              onPressed: () async {
                                await Navigator.pushNamed(
                                  context,
                                  CommentShopScreen.routeName,
                                  arguments: info,
                                );
                                getComments();
                              },
                              icon: Icon(Iconsax.arrow_left_outline),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: Column(
                                children: [
                                  Text(
                                    '${args.avgRating ?? 0}',
                                    style: TextStyle(
                                      fontSize: 50,
                                      height: 1.2,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      for (int index = 1; index <= 5; index++)
                                        Icon(
                                          OctIcons.star_fill,
                                          size: 20,
                                          color: index <= info!.avgRating!
                                              ? Colors.amber
                                              : index <= info!.avgRating! + 1
                                              ? (info!.avgRating! -
                                                            info!.avgRating!
                                                                .toInt()) >
                                                        0
                                                    ? Colors.amber.withAlpha(
                                                        (255 *
                                                                (info!.avgRating! -
                                                                    info!
                                                                        .avgRating!
                                                                        .toInt()))
                                                            .toInt(),
                                                      )
                                                    : Colors.grey.shade200
                                              : Colors.grey.shade200,
                                        ),
                                    ],
                                  ),
                                  SizedBox(height: 5),
                                  Text(
                                    '${info?.nComment} نظر',
                                    style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              flex: 5,
                              child: Column(
                                children: [
                                  for (int index = 1; index <= 5; index++)
                                    Row(
                                      children: [
                                        Icon(
                                          Iconsax.star_bulk,
                                          size: 15,
                                          color: Theme.of(context).primaryColor,
                                        ),
                                        SizedBox(
                                          width: 20,
                                          child: Align(
                                            alignment: Alignment.center,
                                            child: Text(
                                              '$index',
                                              style: TextStyle(
                                                color: Colors.grey.shade800,
                                              ),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          child: LinearProgressIndicator(
                                            value:
                                                (index == 1
                                                    ? info!.rate1
                                                    : index == 2
                                                    ? info!.rate2
                                                    : index == 3
                                                    ? info!.rate3
                                                    : index == 4
                                                    ? info!.rate4
                                                    : index == 5
                                                    ? info!.rate5
                                                    : 0)! /
                                                (info!.nComment! == 0
                                                    ? 1
                                                    : info!.nComment!),
                                            color: Theme.of(
                                              context,
                                            ).colorScheme.primary,
                                            backgroundColor:
                                                Colors.grey.shade300,
                                            minHeight: 8,
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 15),
                        if (comments != null)
                          if (comments!.isNotEmpty)
                            Column(
                              children: comments!.map((comment) {
                                double remind =
                                    (comment.avg! - comment.avg!.toInt())
                                        .toDouble();

                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  spacing: 10,
                                  children: [
                                    Row(
                                      children: [
                                        CircleAvatar(
                                          backgroundColor: Theme.of(
                                            context,
                                          ).primaryColor,
                                          radius: 22,
                                          child: Center(
                                            child: Icon(
                                              Iconsax.frame_bold,
                                              size: 30,
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 14),
                                        Text(
                                          '${comment.user!.name} ${comment.user!.family}',
                                          style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Row(
                                          children: [
                                            for (
                                              int index = 1;
                                              index <= 5;
                                              index++
                                            )
                                              Icon(
                                                OctIcons.star_fill,
                                                size: 18,
                                                color: index <= comment.avg!
                                                    ? Colors.amber
                                                    : index <= comment.avg! + 1
                                                    ? remind > 0
                                                          ? Colors.amber
                                                                .withAlpha(
                                                                  (255 * remind)
                                                                      .toInt(),
                                                                )
                                                          : Colors.grey.shade200
                                                    : Colors.grey.shade200,
                                              ),
                                          ],
                                        ),
                                        SizedBox(width: 10),
                                        Text(
                                          strToJalaliDate(comment.registerTime!)
                                              .formatShortDate()
                                              .replaceAll(' ,', ''),
                                        ),
                                      ],
                                    ),
                                    if (comment.content != null)
                                      Text(
                                        '${comment.content}',
                                        style: TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    if (comment.isReply ?? false)
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          GestureDetector(
                                            onTap: () async {
                                              int index = comments!.indexOf(
                                                comment,
                                              );
                                              comments![index].isReply = null;

                                              comments![index].answers =
                                                  await getCommentOfShopInfo(
                                                    context: context,
                                                    code: comment.code!,
                                                  );

                                              setState(() {});
                                            },
                                            child: Text(
                                              'دیدن پاسخ ها',
                                              style: TextStyle(
                                                color: Theme.of(
                                                  context,
                                                ).primaryColor,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    if (comment.isReply == null &&
                                        comment.answers != null)
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          right: 50,
                                        ),
                                        child: Column(
                                          spacing: 10,
                                          children: [
                                            for (Answer answer
                                                in comment.answers!)
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    children: [
                                                      CircleAvatar(
                                                        backgroundColor: Colors
                                                            .grey
                                                            .shade300,
                                                        radius: 18,
                                                        child: Center(
                                                          child: Icon(
                                                            Iconsax.frame_bold,
                                                            size: 25,
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(width: 10),
                                                      Text(
                                                        '${answer.answeredBy!.info?.name} ${answer.answeredBy!.info?.family}',
                                                        style: TextStyle(
                                                          fontSize: 14,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  Text(
                                                    '${answer.content}',
                                                    style: TextStyle(
                                                      fontSize: 15,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                          ],
                                        ),
                                      ),
                                    Row(
                                      children: [
                                        GestureDetector(
                                          onTap: () async {
                                            if (comment.youDo == null ||
                                                comment.youDo == false) {
                                              int index = comments!.indexOf(
                                                comment,
                                              );
                                              comments![index].like =
                                                  comments![index].like! + 1;
                                              if (comments![index].youDo !=
                                                  null) {
                                                comments![index].disLike =
                                                    comments![index].disLike! -
                                                    1;
                                              }
                                              comments![index].youDo = true;
                                              setState(() {});
                                              comments![index] =
                                                  await likeCommentOfShop(
                                                    context: context,
                                                    code: comment.code!,
                                                  );

                                              setState(() {});
                                            }
                                          },
                                          child: Icon(
                                            (comment.youDo ?? false)
                                                ? Iconsax.like_1_bold
                                                : Iconsax.like_1_outline,
                                            color: (comment.youDo ?? false)
                                                ? Theme.of(context).primaryColor
                                                : Colors.grey,
                                          ),
                                        ),
                                        SizedBox(width: 3),
                                        Text(
                                          '${comment.like}',
                                          style: TextStyle(fontSize: 16),
                                        ),
                                        SizedBox(width: 10),
                                        GestureDetector(
                                          onTap: () async {
                                            if (comment.youDo == null ||
                                                comment.youDo == true) {
                                              int index = comments!.indexOf(
                                                comment,
                                              );
                                              comments![index].disLike =
                                                  comments![index].disLike! + 1;
                                              if (comments![index].youDo !=
                                                  null) {
                                                comments![index].like =
                                                    comments![index].like! - 1;
                                              }
                                              comments![index].youDo = false;
                                              setState(() {});
                                              comments![index] =
                                                  await disLikeCommentOfShop(
                                                    context: context,
                                                    code: comment.code!,
                                                  );

                                              setState(() {});
                                            }
                                          },
                                          child: Icon(
                                            (comment.youDo ?? true)
                                                ? Iconsax.dislike_outline
                                                : Iconsax.dislike_bold,
                                            color: (comment.youDo ?? true)
                                                ? Colors.grey
                                                : Colors.red,
                                          ),
                                        ),
                                        SizedBox(width: 3),
                                        Text(
                                          '${comment.disLike}',
                                          style: TextStyle(fontSize: 16),
                                        ),
                                        Spacer(),
                                        GestureDetector(
                                          onTap: () {
                                            replyOfComment(
                                              context: context,
                                              code: comment.code!,
                                              name: comment.user!.name!,
                                              type: CommentType.shop,
                                            );
                                          },
                                          child: Row(
                                            children: [
                                              Icon(
                                                Iconsax.path_outline,
                                                size: 20,
                                              ),
                                              SizedBox(width: 5),
                                              Text(
                                                ''
                                                'ارسال پاسخ',
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10),
                                  ],
                                );
                              }).toList(),
                            )
                          else
                            Center(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 50,
                                ),
                                child: Column(
                                  children: [
                                    Icon(
                                      Iconsax.messages_1_outline,
                                      size: 40,
                                      color: Colors.black54,
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      'نظری تا کنون ثبت نشده است',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black54,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                        else
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 50),
                              child: Column(
                                children: [
                                  LoadingAnimationWidget.staggeredDotsWave(
                                    color: Theme.of(context).primaryColor,
                                    size: 40,
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    'در حال بارگذاری نظرات',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        if (comments != null && info!.nComment! > 3)
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                  style: OutlinedButton.styleFrom(
                                    padding: EdgeInsets.symmetric(vertical: 12),
                                    side: BorderSide(
                                      color: Theme.of(context).primaryColor,
                                      width: 1.5,
                                    ),
                                    foregroundColor: Theme.of(
                                      context,
                                    ).primaryColor,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                  ),
                                  onPressed: () async {
                                    await Navigator.pushNamed(
                                      context,
                                      CommentShopScreen.routeName,
                                      arguments: info,
                                    );
                                    getComments();
                                  },
                                  child: Text(
                                    'دیدن تمام نظرات',
                                    style: TextStyle(fontSize: 18),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        SizedBox(height: 20),
                      ],
                    ),
                  ),
                ],
              ),
          ],
        ) : Container(),
      ),
    );
  }
}
