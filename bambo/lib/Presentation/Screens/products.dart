import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../Data/Models/product/product.dart';
import 'product.dart';
import 'package:smooth_corner_updated/smooth_corner.dart';

import '../../Constant/urls.dart';
import '../../Logic/Providers/Api/api_connection.dart';

class ProductsScreen extends StatefulWidget {
  static String routeName = '/products';

  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  List<Product>? products;

  Future getProducts() async {
    products = await getProductList(
      context: context,
      from: 0,
      to: 100,
      phrase: null,
      representative: null,
      brandCode: null,
      subCategory: null,
    );

    setState(() {});
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: products != null
          ? products!.isNotEmpty
              ? SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 20,
                  ),
                  child: Column(
                    spacing: 20,
                    children: [
                      if (products != null)
                        for (Product product in products!)
                          GestureDetector(
                            onTap: () async {
                              Navigator.pushNamed(
                                context,
                                ProductScreen.routeName,
                                arguments: product,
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
                                        '${Urls.baseUrl}${product.image?.image!}',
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
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    spacing: 5,
                                    children: [
                                      Text(
                                        '${product.name}',
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      Text(
                                        '${product.subCategory?.first ?? 'بدون دسته بندی'}',
                                        style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w500,
                                            color: product.subCategory?.first !=
                                                    null
                                                ? Colors.black
                                                : Colors.black38),
                                      ),
                                      Text.rich(
                                          textDirection: TextDirection.ltr,
                                          TextSpan(
                                            text: '${product.avgRating}',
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
                      'لیست کالا ها خالی است',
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
