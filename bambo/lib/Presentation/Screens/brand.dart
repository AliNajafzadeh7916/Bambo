import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../Data/Models/brand_info.dart';
import '../../Logic/Providers/Api/api_connection.dart';
import 'product.dart';
import 'package:smooth_corner_updated/smooth_corner.dart';

import '../../Constant/urls.dart';
import '../../Data/Models/product/product.dart';

class BrandScreen extends StatefulWidget {
  static String routeName = '/brand';

  const BrandScreen({super.key});

  @override
  State<BrandScreen> createState() => _BrandScreenState();
}

class _BrandScreenState extends State<BrandScreen> {
  late BrandInfo args;
  List<Product>? products;

  Future getProducts() async {
    products = await getProductList(
      context: context,
      from: 0,
      to: 100,
      phrase: null,
      representative: null,
      brandCode: args.code,
      subCategory: null,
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
    args = ModalRoute.of(context)!.settings.arguments as BrandInfo;
    if (products == null) {
      getProducts();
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
                  onTap: () async {},
                ),
                PopupMenuItem(
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Iconsax.info_circle_outline),
                      SizedBox(width: 8),
                      Text(
                        'گزارش برند',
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        height: 95,
                        width: 95,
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
                            '${Urls.baseUrl}${args.logo}',
                            errorBuilder: (BuildContext context,
                                Object exception, StackTrace? stackTrace) {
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
                            '${args.name}',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
            Divider(
              height: 20,
              thickness: 0.5,
              color: Colors.grey,
            ),
            (products != null && products!.isNotEmpty)
                ? Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Wrap(
                      children: [
                        for (Product product in products!)
                          GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                ProductScreen.routeName,
                                arguments: product,
                              );
                            },
                            child: Container(
                              margin: EdgeInsets.symmetric(
                                  horizontal: 5, vertical: 5),
                              height: (MediaQuery.of(context).size.width - 10) *
                                  0.3,
                              width: (MediaQuery.of(context).size.width - 10) *
                                  0.3,
                              decoration: ShapeDecoration(
                                color: Theme.of(context).colorScheme.secondary,
                                shape: SmoothRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  smoothness: 1,
                                ),
                              ),
                              child: SmoothClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                smoothness: 1,
                                child: Image.network(
                                  '${Urls.baseUrl}${product.image?.image}',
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
                          )
                      ],
                    ),
                  )
                : Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 200),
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
                  ),
          ],
        ),
      ),
    );
  }
}
