import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:icons_plus/icons_plus.dart';
import '../../Logic/Providers/Api/api_connection.dart';
import '../Component/custom_toast.dart';
import 'package:smooth_corner_updated/smooth_corner.dart';

import '../../Constant/urls.dart';
import '../../Data/App/dynamic_data.dart';
import '../../Data/Models/product/product.dart';
import '../Component/supporting.dart';

class RateProductScreen extends StatefulWidget {
  static String routeName = '/rateProduct';

  const RateProductScreen({super.key});

  @override
  State<RateProductScreen> createState() => _RateProductScreenState();
}

class _RateProductScreenState extends State<RateProductScreen> {
  late Product args;
  int param1 = 1;
  int param2 = 1;
  int param3 = 1;
  int param4 = 1;
  int param5 = 1;
  TextEditingController contentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    args = ModalRoute.of(context)!.settings.arguments as Product;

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
                      '${Urls.baseUrl}${args.image?.image}',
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
                      '${args.name}',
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
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 10,
                children: [
                  SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 60,
                        width: 60,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          image: DecorationImage(
                            image: userData.profile == null
                                ? AssetImage('assets/images/avatar.png')
                                : NetworkImage(
                                    '${Urls.baseUrl}${userData.profile}'),
                            fit: BoxFit.cover,
                          ),
                          color: Colors.amber,
                        ),
                      ),
                      SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${userData.name} ${userData.family}',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                                'نظرات عمومی هستند و دیگران می‌توانند نظرات شما را مشاهده و امتیاز دهند.'),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'قیمت',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Column(
                            children: [
                              RatingBar(
                                initialRating: 1,
                                minRating: 1,
                                direction: Axis.horizontal,
                                itemCount: 5,
                                ratingWidget: RatingWidget(
                                  full: Icon(
                                    Iconsax.star_bulk,
                                    color: Theme.of(context).primaryColor,
                                  ),
                                  half: Icon(
                                    Iconsax.star_bulk,
                                    color: Theme.of(context).primaryColor,
                                  ),
                                  empty: Padding(
                                    padding: const EdgeInsets.all(5),
                                    child: Icon(
                                      Iconsax.star_outline,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                  ),
                                ),
                                onRatingUpdate: (rating) {
                                  setState(() {
                                    param1 = rating.toInt();
                                  });
                                },
                              ),
                              SizedBox(
                                width: 200,
                                child: Row(
                                  children: [
                                    for (int i = 1; i <= 5; i++)
                                      Expanded(
                                        child: Center(
                                          child: SizedBox(
                                            width: 10,
                                            child: Text('$i'),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Divider(
                        height: 15,
                        color: Colors.grey.shade200,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'کیفیت',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Column(
                            children: [
                              RatingBar(
                                initialRating: 1,
                                minRating: 1,
                                direction: Axis.horizontal,
                                itemCount: 5,
                                ratingWidget: RatingWidget(
                                  full: Icon(
                                    Iconsax.star_bulk,
                                    color: Theme.of(context).primaryColor,
                                  ),
                                  half: Icon(
                                    Iconsax.star_bulk,
                                    color: Theme.of(context).primaryColor,
                                  ),
                                  empty: Padding(
                                    padding: const EdgeInsets.all(5),
                                    child: Icon(
                                      Iconsax.star_outline,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                  ),
                                ),
                                onRatingUpdate: (rating) {
                                  setState(() {
                                    param2 = rating.toInt();
                                  });
                                },
                              ),
                              SizedBox(
                                width: 200,
                                child: Row(
                                  children: [
                                    for (int i = 1; i <= 5; i++)
                                      Expanded(
                                        child: Center(
                                          child: SizedBox(
                                            width: 10,
                                            child: Text('$i'),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Divider(
                        height: 15,
                        color: Colors.grey.shade200,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'تنوع',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Column(
                            children: [
                              RatingBar(
                                initialRating: 1,
                                minRating: 1,
                                direction: Axis.horizontal,
                                itemCount: 5,
                                ratingWidget: RatingWidget(
                                  full: Icon(
                                    Iconsax.star_bulk,
                                    color: Theme.of(context).primaryColor,
                                  ),
                                  half: Icon(
                                    Iconsax.star_bulk,
                                    color: Theme.of(context).primaryColor,
                                  ),
                                  empty: Padding(
                                    padding: const EdgeInsets.all(5),
                                    child: Icon(
                                      Iconsax.star_outline,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                  ),
                                ),
                                onRatingUpdate: (rating) {
                                  setState(() {
                                    param3 = rating.toInt();
                                  });
                                },
                              ),
                              SizedBox(
                                width: 200,
                                child: Row(
                                  children: [
                                    for (int i = 1; i <= 5; i++)
                                      Expanded(
                                        child: Center(
                                          child: SizedBox(
                                            width: 10,
                                            child: Text('$i'),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Divider(
                        height: 15,
                        color: Colors.grey.shade200,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'مشتری مداری',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Column(
                            children: [
                              RatingBar(
                                initialRating: 1,
                                minRating: 1,
                                direction: Axis.horizontal,
                                itemCount: 5,
                                ratingWidget: RatingWidget(
                                  full: Icon(
                                    Iconsax.star_bulk,
                                    color: Theme.of(context).primaryColor,
                                  ),
                                  half: Icon(
                                    Iconsax.star_bulk,
                                    color: Theme.of(context).primaryColor,
                                  ),
                                  empty: Padding(
                                    padding: const EdgeInsets.all(5),
                                    child: Icon(
                                      Iconsax.star_outline,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                  ),
                                ),
                                onRatingUpdate: (rating) {
                                  setState(() {
                                    param4 = rating.toInt();
                                  });
                                },
                              ),
                              SizedBox(
                                width: 200,
                                child: Row(
                                  children: [
                                    for (int i = 1; i <= 5; i++)
                                      Expanded(
                                        child: Center(
                                          child: SizedBox(
                                            width: 10,
                                            child: Text('$i'),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Divider(
                        height: 15,
                        color: Colors.grey.shade200,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'خدمات پس از فروش',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Column(
                            children: [
                              RatingBar(
                                initialRating: 1,
                                minRating: 1,
                                direction: Axis.horizontal,
                                itemCount: 5,
                                ratingWidget: RatingWidget(
                                  full: Icon(
                                    Iconsax.star_bulk,
                                    color: Theme.of(context).primaryColor,
                                  ),
                                  half: Icon(
                                    Iconsax.star_bulk,
                                    color: Theme.of(context).primaryColor,
                                  ),
                                  empty: Padding(
                                    padding: const EdgeInsets.all(5),
                                    child: Icon(
                                      Iconsax.star_outline,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                  ),
                                ),
                                onRatingUpdate: (rating) {
                                  setState(() {
                                    param5 = rating.toInt();
                                  });
                                },
                              ),
                              SizedBox(
                                width: 200,
                                child: Row(
                                  children: [
                                    for (int i = 1; i <= 5; i++)
                                      Expanded(
                                        child: Center(
                                          child: SizedBox(
                                            width: 10,
                                            child: Text('$i'),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  )
                ],
              ),
              SizedBox(height: 30),
              TextFormField(
                controller: contentController,
                maxLength: 500,
                minLines: 1,
                maxLines: 5,
                decoration: InputDecoration(
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                    hintText: 'تجربه خود را شرح دهید',
                 ),
                onChanged: (value) {
                  setState(() {});
                },
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed:  () async {
                              bool state = await addCommentToProduct(
                                context: context,
                                code: args.code!,
                                param1: param1,
                                param2: param2,
                                param3: param3,
                                param4: param4,
                                param5: param5,
                                content: contentController.text.trim(),
                              );

                              if (state) {
                                showCustomToast(
                                  context: context,
                                  text:
                                      'نظر شما ثبت شد و پس از بازبینی منتشر خواهد شد',
                                  backgroundColor: Colors.lightGreen,
                                  iconSize: 30,
                                );
                              }

                              Navigator.pop(context);
                            }
                         ,
                      child: Text(
                        'ثبت نظر',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
