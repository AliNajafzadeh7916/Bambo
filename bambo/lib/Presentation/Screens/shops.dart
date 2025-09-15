import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../Data/Models/shop/shop.dart';
import 'shop.dart';
import 'package:smooth_corner_updated/smooth_corner.dart';

import '../../Constant/urls.dart';
import '../../Logic/Providers/Api/api_connection.dart';

class ShopsScreen extends StatefulWidget {
  static String routeName = '/shops';

  const ShopsScreen({super.key});

  @override
  State<ShopsScreen> createState() => _ShopsScreenState();
}

class _ShopsScreenState extends State<ShopsScreen> {
  List<Shop>? shops;

  Future getShops() async {
    shops = await getShopList(
      context: context,
      phrase: null,
      province: null,
      city: null,
      user: null,
    );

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
    return Container(
      child: shops != null
          ? shops!.isNotEmpty
              ? SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 20,
                  ),
                  child: Column(
                    spacing: 20,
                    children: [
                      if (shops != null)
                        for (Shop shop in shops!)
                          GestureDetector(
                            onTap: () async {
                              Navigator.pushNamed(
                                context,
                                ShopScreen.routeName,
                                arguments: shop,
                              );
                            },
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
                                    ),
                                    child: SmoothClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      smoothness: 1,
                                      child: Image.network(
                                        '${Urls.baseUrl}${shop.image?.image!}',
                                        errorBuilder: (BuildContext context,
                                            Object exception,
                                            StackTrace? stackTrace) {
                                          return Icon(
                                            Iconsax.gallery_slash_outline,
                                            size: 70,
                                            color: Colors.grey,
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
                                               shop.name! ,
                                                overflow: TextOverflow
                                                    .ellipsis,
                                                style: TextStyle(
                                                  fontSize: 15,
                                                  fontWeight:
                                                  FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                            SizedBox(width: 3),
                                            if( shop.blueTick?? false)
                                              Icon(
                                                Iconsax.verify_bold,
                                                size: 20,
                                                color: Colors.blueAccent,
                                              ),
                                          ],
                                        ),
                                        Text(
                                          shop.subCategory?.first.name ?? 'بدون دسته بندی',
                                          style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w500,
                                              color: shop.subCategory != null
                                                  ? Colors.black
                                                  : Colors.black38),
                                        ),
                                        Text.rich(
                                            textDirection: TextDirection.ltr,
                                            TextSpan(
                                              text: '${shop.avgRating}',
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                              ),
                                              children: [
                                                WidgetSpan(
                                                  alignment:
                                                      PlaceholderAlignment.middle,
                                                  child: Icon(
                                                    Iconsax.star_bulk,
                                                    color: Colors.amber,
                                                    size: 15,
                                                  ),
                                                ),
                                              ],
                                            )),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                    ],
                  ),
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Iconsax.box_1_outline,
                      size: 60,
                      color: Colors.black54,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'لیست فروشگاه ها خالی است',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                )
          : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 50),
                  child: Column(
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
              ],
            ),
    );
  }
}
