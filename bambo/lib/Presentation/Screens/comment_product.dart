import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:persian_datetime_picker/persian_datetime_picker.dart';
import 'package:smooth_corner_updated/smooth_corner.dart';

import '../../Constant/urls.dart';
import '../../Data/Models/comment/answer/answer.dart';
import '../../Data/Models/comment/comment.dart';
import '../../Data/Models/product_info/product_info.dart';
import '../../Logic/Helpers/date.dart';
import '../../Logic/Providers/Api/api_connection.dart';
import '../Component/reply_comment.dart';
import '../Component/supporting.dart';

class CommentProductScreen extends StatefulWidget {
  static String routeName = '/commentProduct';

  const CommentProductScreen({super.key});

  @override
  State<CommentProductScreen> createState() => _CommentProductScreenState();
}

class _CommentProductScreenState extends State<CommentProductScreen> {
  late ProductInfo info;
  List<Comment>? comments;

  Future getComments() async {
    comments = await getCommentOfProductList(
      context: context,
      code: info.code!,
      from: 0,
      to: 100,
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    info = ModalRoute.of(context)!.settings.arguments as ProductInfo;
    if (comments == null) {
      getComments();
    }
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          toolbarHeight: 75,
          flexibleSpace: Center(
            child: Row(
              children: [
                SizedBox(width: 5),
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(
                    Iconsax.arrow_right_1_outline,
                    size: 30,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
                Container(
                  height: 50,
                  width: 50,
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
                      '${Urls.baseUrl}${info.image?.first.image}',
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
                ),
                SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  spacing: 5,
                  children: [
                    Text(
                      '${info.name}',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'امتیاز و نظر در مورد این فروشگاه',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                Spacer(),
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
          ),
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 15),
              Text(
                'رتبه بندی ها و نظرات',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Column(
                      children: [
                        Text(
                          '${info.avgRating!}',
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
                                color: index <= info.avgRating!
                                    ? Colors.amber
                                    : index <= info.avgRating! + 1
                                        ? (info.avgRating! -
                                                    info.avgRating!.toInt()) >
                                                0
                                            ? Colors.amber.withAlpha((255 *
                                                    (info.avgRating! -
                                                        info.avgRating!
                                                            .toInt()))
                                                .toInt())
                                            : Colors.grey.shade200
                                        : Colors.grey.shade200,
                              ),
                          ],
                        ),
                        SizedBox(height: 5),
                        Text(
                          '${info.nComment} نظر',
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
                                    style:
                                        TextStyle(color: Colors.grey.shade800),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: LinearProgressIndicator(
                                  value: (index == 1
                                          ? info.rate1
                                          : index == 2
                                              ? info.rate2
                                              : index == 3
                                                  ? info.rate3
                                                  : index == 4
                                                      ? info.rate4
                                                      : index == 5
                                                          ? info.rate5
                                                          : 0)! /
                                      (info.nComment! == 0
                                          ? 1
                                          : info.nComment!),
                                  color: Theme.of(context).colorScheme.primary,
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
              Divider(
                thickness: 0.5,
                color: Colors.grey,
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
                                backgroundColor: Theme.of(context).primaryColor,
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
                                                      (255 * remind).toInt())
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
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                GestureDetector(
                                    onTap: () async {
                                      int index = comments!.indexOf(comment);
                                      comments![index].isReply = null;

                                      comments![index].answers =
                                          await getCommentOfProductInfo(
                                        context: context,
                                        code: comment.code!,
                                      );
                                      setState(() {});
                                    },
                                    child: Text(
                                      'دیدن پاسخ ها',
                                      style: TextStyle(
                                        color: Theme.of(context).primaryColor,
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
              // if (comments != null && comments!.length < 3)
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
