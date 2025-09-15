import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../Data/Models/brand_info.dart';
import 'brand.dart';
import 'package:smooth_corner_updated/smooth_corner.dart';

import '../../Constant/urls.dart';
import '../../Logic/Providers/Api/api_connection.dart';

class BrandsScreen extends StatefulWidget {
  static String routeName = '/brands';

  const BrandsScreen({super.key});

  @override
  State<BrandsScreen> createState() => _BrandsScreenState();
}

class _BrandsScreenState extends State<BrandsScreen> {
  List<BrandInfo>? brands;

  Future getBrands() async {
    brands = await getBrandList(context: context);

    setState(() {});
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getBrands();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: brands != null
          ? brands!.isNotEmpty
              ? SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  child: Wrap(
                    children: [
                      for (BrandInfo brand in brands!)
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              BrandScreen.routeName,
                              arguments: brand,
                            );
                          },
                          child: Container(
                            margin: EdgeInsets.symmetric(
                                horizontal: 5, vertical: 5),
                            padding: EdgeInsets.symmetric(
                                vertical: 15, horizontal: 10),
                            height: 100,
                            width:
                                (MediaQuery.of(context).size.width - 50) * 0.5,
                            decoration: ShapeDecoration(
                              color: Theme.of(context).colorScheme.secondary,
                              shape: SmoothRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                                smoothness: 1,
                              ),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Text(
                                    brand.name!,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: SmoothClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    smoothness: 1,
                                    child: Image.network(
                                      '${Urls.baseUrl}${brand.logo}',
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
                              ],
                            ),
                          ),
                        )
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
                      'لیست برند ها خالی است',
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
