import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../Constant/urls.dart';
import '../../Data/Models/comment/answer/answer.dart';
import '../../Data/Models/product/product.dart';
import '../../Data/Models/product_info/product_info.dart';
import '../Component/qr.dart';
import '../Component/reply_comment.dart';
import 'rate_product.dart';
import 'package:page_view_dot_indicator/page_view_dot_indicator.dart';
import 'package:persian_datetime_picker/persian_datetime_picker.dart';
import 'package:shimmer/shimmer.dart';
import 'package:smooth_corner_updated/smooth_corner.dart';

import '../../Data/Models/comment/comment.dart';
import '../../Data/Models/sub_category.dart';
import '../../Logic/Helpers/date.dart';
import '../../Logic/Providers/Api/api_connection.dart';
import 'comment_product.dart';

class ProductScreen extends StatefulWidget {
  static String routeName = '/product';

  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  CarouselSliderController carouselSliderController =
      CarouselSliderController();
  int page = 0;
  late Product args;
  ProductInfo? info;
  List<Comment>? comments;

  Future getInfo() async {
  try{
    info = await getProductInfo(
      context: context,
      code: args.code!,
    );
    setState(() {});
    getComments();
  }
  catch(e) {
      print(e);
    }

  }

  Future getComments() async {
    try{
      comments = await getCommentOfProductList(
        context: context,
        code: args.code!,
        from: 0,
        to: 3,
      );
      setState(() {});
    }catch(e){
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    args = ModalRoute.of(context)!.settings.arguments as Product;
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
                      Text(
                        'اشتراک گذاری',
                      ),
                    ],
                  ),
                  onTap: () async {
                    showQrCode(context: context, link: 'https://bmi.ir');
                  },
                ),
                PopupMenuItem(
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Iconsax.info_circle_outline),
                      SizedBox(width: 8),
                      Text(
                        'گزارش کالا',
                      ),
                    ],
                  ),
                  onTap: () async {},
                ),
              ];
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      if (info != null)
                        if (info!.image?.length != null)
                          CarouselSlider(
                            carouselController: carouselSliderController,
                            options: CarouselOptions(
                              height: MediaQuery.of(context).size.width - 40,
                              autoPlay: false,
                              viewportFraction: 1,
                              enableInfiniteScroll: true,
                              onPageChanged: (index, reason) {
                                setState(() {
                                  page = index;
                                });
                              },
                            ),
                            items: [
                              if (info != null && info?.image != null)
                                for (var image in info!.image!)
                                  Container(
                                    margin: EdgeInsets.all(30),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(20),
                                      child: Image.network(
                                        '${Urls.baseUrl}${image.image}',
                                          errorBuilder: (BuildContext context,
                                          Object exception,
                                          StackTrace? stackTrace) {
                                    return Image.asset(
                                    'assets/icon/icon.png',
                                    fit: BoxFit.cover,
                                    );
                                    },
                                      ),
                                    ),
                                  ),
                            ],
                          )
                        else
                          SizedBox(
                            height: MediaQuery.of(context).size.width - 40,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Iconsax.gallery_slash_outline,
                                  size: 100,
                                  color: Colors.grey,
                                ),
                                const SizedBox(height: 20),
                                Text(
                                  'محصول فاقد تصویر است',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          )
                      else
                        Shimmer.fromColors(
                          baseColor: Colors.grey.shade300,
                          highlightColor: Colors.white,
                          period: const Duration(seconds: 2),
                          child: Container(
                            height: MediaQuery.of(context).size.width - 40,
                            width: MediaQuery.of(context).size.width - 40,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                      if (info?.image?.length != null)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () {
                                carouselSliderController.previousPage();
                              },
                              child: Container(
                                padding: EdgeInsets.all(3),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    width: 2,
                                    color: Theme.of(context).primaryColor,
                                  ),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Icon(
                                  Iconsax.arrow_right_3_outline,
                                  color: Theme.of(context).primaryColor,
                                  size: 20,
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                carouselSliderController.nextPage();
                              },
                              child: Container(
                                padding: EdgeInsets.all(3),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    width: 2,
                                    color: Theme.of(context).primaryColor,
                                  ),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Icon(
                                  Iconsax.arrow_left_2_outline,
                                  color: Theme.of(context).primaryColor,
                                  size: 20,
                                ),
                              ),
                            ),
                          ],
                        ),
                      if (info?.image?.length != null)
                        Positioned(
                          bottom: 5,
                          child: PageViewDotIndicator(
                            currentItem: page,
                            count: info?.image?.length ?? 0,
                            unselectedColor: Colors.black12,
                            selectedColor: Theme.of(context).primaryColor,
                            size: const Size(25, 5),
                            unselectedSize: const Size(5, 5),
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.symmetric(horizontal: 3),
                            padding: EdgeInsets.zero,
                            alignment: Alignment.center,
                            fadeEdges: false,
                            boxShape: BoxShape.rectangle, //defaults to circle
                            borderRadius: BorderRadius.circular(
                                20), //only for rectangle shape
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      info != null ? '${info!.name}' : '${args.name}',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Row(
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
                      SizedBox(width: 10),
                      Text(
                        '( ${info?.nComment ?? '...'} نظر )',
                        style: TextStyle(fontSize: 16, color: Colors.black87),
                      )
                    ],
                  ),
                  SizedBox(height: 10),
                  if (info?.subCategory != null)
                    Wrap(
                      alignment: WrapAlignment.center,
                      children: [
                        for (SubCategory subCategory in info!.subCategory!)
                          Container(
                            margin: EdgeInsets.all(5),
                            padding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 3),
                            height: 30,
                            decoration: ShapeDecoration(
                              shape: SmoothRectangleBorder(
                                side: BorderSide(
                                  width: 1,
                                  color: Theme.of(context).primaryColor,
                                ),
                                borderRadius: BorderRadius.circular(8),
                                smoothness: 1,
                              ),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  '${subCategory.name}',
                                  style: TextStyle(
                                    color: Theme.of(context).primaryColor,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                ],
              ),
            ),
            Divider(
              height: 40,
              thickness: 0.5,
              color: Colors.grey,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        'توضیحات کالا',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 3),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${info?.description ?? args.description}',
                          style: TextStyle(fontSize: 15),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  Row(
                    children: [
                      Text(
                        'به این کالا نظر دهید',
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
                              fontWeight: FontWeight.w500),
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
                              backgroundColor:
                                  Theme.of(context).colorScheme.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            onPressed: () {
                              Navigator.pushNamed(
                                context,
                                RateProductScreen.routeName,
                                arguments: args,
                              );
                            },
                            child: Text(
                              'ثبت نظر',
                              style: TextStyle(
                                fontSize: 16,
                              ),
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
                              CommentProductScreen.routeName,
                              arguments: info,
                            );
                            getComments();
                          },
                          icon: Icon(Iconsax.arrow_left_outline))
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Column(
                          children: [
                            Text(
                              '${(info != null ? info!.avgRating : args.avgRating)!.toDouble()}',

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
                                    color: info != null
                                        ? index <= info!.avgRating!
                                            ? Colors.amber
                                            : index <= info!.avgRating! + 1
                                                ? (info!.avgRating! -
                                                            info!.avgRating!
                                                                .toInt()) >
                                                        0
                                                    ? Colors.amber.withAlpha((255 *
                                                            (info!.avgRating! -
                                                                info!.avgRating!
                                                                    .toInt()))
                                                        .toInt())
                                                    : Colors.grey.shade200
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
                                            color: Colors.grey.shade800),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: LinearProgressIndicator(
                                      value: info != null
                                          ? (index == 1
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
                                                  : info!.nComment!)
                                          : 0,
                                      color:
                                          Theme.of(context).colorScheme.primary,
                                      backgroundColor: Colors.grey.shade300,
                                      minHeight: 8,
                                      borderRadius: BorderRadius.circular(20),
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
                              (comment.avg! - comment.avg!.toInt()).toDouble();

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 10,
                            children: [
                              Row(
                                children: [
                                  CircleAvatar(
                                    backgroundColor:
                                        Theme.of(context).primaryColor,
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
                                      for (int index = 1; index <= 5; index++)
                                        Icon(
                                          OctIcons.star_fill,
                                          size: 18,
                                          color: index <= comment.avg!
                                              ? Colors.amber
                                              : index <= comment.avg! + 1
                                                  ? remind > 0
                                                      ? Colors.amber.withAlpha(
                                                          (255 * remind)
                                                              .toInt())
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
                                  )
                                ],
                              ),
                              if(comment.content != null)
                                Text(
                                '${comment.content}',
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              if (comment.isReply ?? false)
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    GestureDetector(
                                        onTap: () async {
                                          int index =
                                              comments!.indexOf(comment);
                                          comments![index].isReply = null;

                                          comments![index].answers =
                                              await getCommentOfProductInfo(
                                            context: context,
                                            code: comment.code!,
                                          );
                                          print(comments![index].answers);
                                          setState(() {});
                                        },
                                        child: Text(
                                          'دیدن پاسخ ها',
                                          style: TextStyle(
                                            color:
                                                Theme.of(context).primaryColor,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ))
                                  ],
                                ),
                              if (comment.isReply == null &&
                                  comment.answers != null)
                                Padding(
                                  padding: const EdgeInsets.only(right: 50),
                                  child: Column(
                                    spacing: 10,
                                    children: [
                                      for (Answer answer in comment.answers!)
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                CircleAvatar(
                                                  backgroundColor:
                                                      Colors.grey.shade300,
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
                                                fontWeight: FontWeight.w500,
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
                                        int index = comments!.indexOf(comment);
                                        comments![index].like =
                                            comments![index].like! + 1;
                                        if (comments![index].youDo != null) {
                                          comments![index].disLike =
                                              comments![index].disLike! - 1;
                                        }
                                        comments![index].youDo = true;
                                        setState(() {});
                                        comments![index] =
                                            await likeCommentOfProduct(
                                                context: context,
                                                code: comment.code!);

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
                                    style: TextStyle(
                                      fontSize: 16,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  GestureDetector(
                                    onTap: () async {
                                      if (comment.youDo == null ||
                                          comment.youDo == true) {
                                        int index = comments!.indexOf(comment);
                                        comments![index].disLike =
                                            comments![index].disLike! + 1;
                                        if (comments![index].youDo != null) {
                                          comments![index].like =
                                              comments![index].like! - 1;
                                        }
                                        comments![index].youDo = false;
                                        setState(() {});
                                        comments![index] =
                                            await disLikeCommentOfProduct(
                                                context: context,
                                                code: comment.code!);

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
                                    style: TextStyle(
                                      fontSize: 16,
                                    ),
                                  ),
                                  Spacer(),
                                  GestureDetector(
                                    onTap: () {
                                      replyOfComment(
                                        context: context,
                                        code: comment.code!,
                                        name: comment.user!.name!,
                                        type: CommentType.product,
                                      );
                                    },
                                    child: Row(
                                      children: [
                                        Icon(
                                          Iconsax.path_outline,
                                          size: 20,
                                        ),
                                        SizedBox(width: 5),
                                        Text(''
                                            'ارسال پاسخ')
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 10,
                              )
                            ],
                          );
                        }).toList(),
                      )
                    else
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 50),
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
                  if ((info?.nComment ?? 0) > 3)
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
                              foregroundColor: Theme.of(context).primaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            onPressed: () async {
                              await Navigator.pushNamed(
                                context,
                                CommentProductScreen.routeName,
                                arguments: info,
                              );
                              getComments();
                            },
                            child: Text(
                              'دیدن تمام نظرات',
                              style: TextStyle(
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
            Divider(
              height: 40,
              thickness: 0.5,
              color: Colors.grey,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        'نماینده برند ارائه دهنده',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: GestureDetector(
                      onTap: () {},
                      child: Container(
                        color: Colors.transparent,
                        child: Row(
                          children: [
                            Container(
                              height: 80,
                              width: 80,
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
                                  '${Urls.baseUrl}${info?.representative?.logo}',
                                  errorBuilder: (BuildContext context,
                                      Object exception,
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
                                  '${info?.representative?.manager ?? '...'} ( ${info?.representative?.title ?? '...'} )',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Text(
                                      '${info?.brand?.name ?? '...'}',
                                      style: TextStyle(
                                        fontSize: 14,
                                      ),
                                    ),
                                    SizedBox(width: 3),
                                    Icon(
                                      Iconsax.verify_bold,
                                      color: Theme.of(context).primaryColor,
                                      size: 20,
                                    )
                                  ],
                                ),
                                Text.rich(
                                  textDirection: TextDirection.ltr,
                                  TextSpan(
                                    text: '4.4',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    children: [
                                      WidgetSpan(
                                        alignment: PlaceholderAlignment.middle,
                                        child: Icon(
                                          Iconsax.star_bulk,
                                          color: Colors.amber,
                                          size: 15,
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
                  SizedBox(height: 15),
                  Row(
                    children: [
                      Text(
                        'به این برند نظر دهید',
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
                              fontWeight: FontWeight.w500),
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
                              backgroundColor:
                                  Theme.of(context).colorScheme.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            onPressed: () {
                              // Navigator.pushNamed(
                              //     context, RateShopScreen.routeName);
                            },
                            child: Text(
                              'ثبت نظر',
                              style: TextStyle(
                                fontSize: 16,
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
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
