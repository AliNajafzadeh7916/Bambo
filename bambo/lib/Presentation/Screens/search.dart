import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../Logic/Providers/SharedPreferences/shared_preferences.dart';
import 'product.dart';
import 'shop.dart';
import 'package:provider/provider.dart';
import 'package:smooth_corner_updated/smooth_corner.dart';

import '../../Constant/urls.dart';
import '../../Data/App/dynamic_data.dart';
import '../../Data/Models/brand_info.dart';
import '../../Data/Models/product/product.dart';
import '../../Data/Models/shop/shop.dart';
import '../../Logic/Providers/Api/api_connection.dart';
import '../../Logic/Providers/Route/routeProvider.dart';
import 'brand.dart';

class SearchScreen extends StatefulWidget {
  static String routeName = '/search';
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  TextEditingController searchController = TextEditingController();
  List<dynamic>? data;
  List<String> lastSearchPhrases = [];
  List<ExpandableController> expandableControllers = List.generate(3, (index) {
    return ExpandableController(initialExpanded: true);
  });
  bool init = true;

  Future getSuggest() async {
    data = await getSuggestSearchScreen(context: context);

    setState(() {});
  }

  Future getSearch() async {
    lastSearchPhrases = await getLastSearch();

    setState(() {});
  }

  Future search({required String phrase}) async {
    await Future.delayed(Duration(milliseconds: 200));
    FocusScope.of(context).unfocus();

    if (!lastSearchPhrases.contains(phrase)) {
      lastSearchPhrases.add(phrase);
      await saveLastSearch(
        searchPhrases: lastSearchPhrases.length > 3
            ? lastSearchPhrases.sublist(lastSearchPhrases.length - 3)
            : lastSearchPhrases,
      );
    }

    data = null;

    setState(() {});

    for (var expandable in expandableControllers) {
      if (expandable.expanded) {
        expandable.toggle();
      }
    }

    data = await searchInSPB(context: context, phrase: phrase);

    setState(() {});
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getSearch();
  }

  @override
  Widget build(BuildContext context) {
    RouteProvider routeProvider = Provider.of<RouteProvider>(context);

    if (init) {
      String? arg = routeProvider.argSearch;
      if (arg != null) {
        routeProvider.argSearch = null;

        searchController.text = arg;

        search(phrase: arg);
      } else if (searchController.text.isEmpty) {
        getSuggest();
      }
      init = false;
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        surfaceTintColor: Theme.of(context).scaffoldBackgroundColor,
        flexibleSpace: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      routeProvider.goToProfile();
                    },
                    child: Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        image: DecorationImage(
                          image: userData.profile == null
                              ? AssetImage('assets/images/avatar.png')
                              : NetworkImage(
                                  '${Urls.baseUrl}${userData.profile}'),
                          fit: BoxFit.cover,
                        ),
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(width: 15),
              Expanded(
                flex: 5,
                child: TextFormField(
                  controller: searchController,
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    prefixIcon: Icon(
                      Iconsax.search_normal_1_outline,
                      color: Colors.black54,
                    ),
                    hintText: 'جستجو در کالاها و فروشگاه‌ها...',
                    hintStyle: TextStyle(color: Colors.black54),
                    fillColor: Color(0XFFF0F3F8),
                    filled: true,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(50),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(50),
                      borderSide:
                          BorderSide(color: Theme.of(context).primaryColor),
                    ),
                  ),
                  onChanged: (value) {
                    if (value.isEmpty) {
                      getSuggest();
                    }
                  },
                  onEditingComplete: () {
                    if (searchController.text.trim().isNotEmpty) {
                      search(phrase: searchController.text.trim());
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (lastSearchPhrases.isNotEmpty)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 5, vertical: 10),
                      child: Text(
                        'آخرین جستجوهای شما',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    for (String searchPhrase in (lastSearchPhrases.length > 3
                        ? lastSearchPhrases
                            .sublist(lastSearchPhrases.length - 3)
                        : lastSearchPhrases))
                      ListTile(
                        onTap: () {
                          searchController.text = searchPhrase;
                          search(phrase: searchPhrase);
                        },
                        contentPadding: EdgeInsets.zero,
                        visualDensity: VisualDensity(vertical: -4),
                        leading: Icon(Iconsax.clock_outline),
                        title: Text(searchPhrase),
                        trailing: Icon(Iconsax.arrow_left_outline),
                      ),
                  ],
                ),
              ),
            if (lastSearchPhrases.isNotEmpty)
              Divider(
                height: 5,
                color: Colors.black38,
              ),
            if (data != null)
              Column(
                children: [
                  ExpandablePanel(
                    controller: expandableControllers[1],
                    theme: const ExpandableThemeData(
                      iconColor: Colors.grey,
                      iconSize: 30,
                    ),
                    header: Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      child: Row(
                        children: [
                          Icon(Iconsax.box_1_outline),
                          SizedBox(width: 5),
                          Text(
                            'کالا ها',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(width: 5),
                          Text(
                            '( ${data![1].isEmpty ? 'بدون' : data![1].length} نتیجه )',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    collapsed: Row(),
                    expanded: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      child: Column(
                        spacing: 20,
                        children: [
                          if (data![1].isNotEmpty)
                            for (Product product in data![1])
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
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            smoothness: 1,
                                          ),
                                        ),
                                        child: SmoothClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(12),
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
                                                color: product.subCategory
                                                            ?.first !=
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
                                                        PlaceholderAlignment
                                                            .middle,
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
                              )
                          else
                            Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Iconsax.box_1_outline,
                                    size: 50,
                                    color: Colors.black54,
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    'کالایی پیدا نشد',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  Divider(
                    height: 5,
                    color: Colors.black38,
                  ),
                  ExpandablePanel(
                    controller: expandableControllers[0],
                    theme: const ExpandableThemeData(
                      iconColor: Colors.grey,
                      iconSize: 30,
                    ),
                    header: Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      child: Row(
                        children: [
                          Icon(Iconsax.shop_outline),
                          SizedBox(width: 5),
                          Text(
                            'فروشگاه ها',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(width: 5),
                          Text(
                            '( ${data![0].isEmpty ? 'بدون' : data![0].length} نتیجه )',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    collapsed: Row(),
                    expanded: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      child: Column(
                        spacing: 20,
                        children: [
                          if (data![0].isNotEmpty)
                            for (Shop shop in data![0])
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
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            smoothness: 1,
                                          ),
                                        ),
                                        child: SmoothClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(12),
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
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        spacing: 5,
                                        children: [
                                          Text(
                                            '${shop.name}',
                                            style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          Text(
                                            shop.subCategory?.first.name ?? 'بدون دسته بندی',
                                            style: TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w500,
                                                color: shop.subCategory?.first.name != null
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
                                                        PlaceholderAlignment
                                                            .middle,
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
                              )
                          else
                            Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Iconsax.shop_outline,
                                    size: 50,
                                    color: Colors.black54,
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    'فروشگاهی پیدا نشد',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  Divider(
                    height: 5,
                    color: Colors.black38,
                  ),
                  ExpandablePanel(
                    controller: expandableControllers[2],
                    theme: const ExpandableThemeData(
                      iconColor: Colors.grey,
                      iconSize: 30,
                    ),
                    header: Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      child: Row(
                        children: [
                          Icon(Iconsax.star_1_outline),
                          SizedBox(width: 5),
                          Text(
                            'برند ها',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(width: 5),
                          Text(
                            '( ${data![2].isEmpty ? 'بدون' : data![2].length} نتیجه )',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    collapsed: Row(),
                    expanded: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      child: Column(
                        children: [
                          if (data![2].isNotEmpty)
                            Row(
                              children: [
                                Expanded(
                                  child: Wrap(
                                    children: [
                                      for (BrandInfo brand in data![2])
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
                                            width: (MediaQuery.of(context)
                                                        .size
                                                        .width -
                                                    60) *
                                                0.5,
                                            decoration: ShapeDecoration(
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .secondary,
                                              shape: SmoothRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                                smoothness: 1,
                                              ),
                                            ),
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Expanded(
                                                  flex: 3,
                                                  child: Text(
                                                    brand.name!,
                                                    style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 2,
                                                  child: SmoothClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12),
                                                    smoothness: 1,
                                                    child: Image.network(
                                                      '${Urls.baseUrl}${brand.logo}',
                                                      errorBuilder:
                                                          (BuildContext context,
                                                              Object exception,
                                                              StackTrace?
                                                                  stackTrace) {
                                                        return Icon(
                                                          Iconsax
                                                              .gallery_slash_outline,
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
                                ),
                              ],
                            )
                          else
                            Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Iconsax.star_1_outline,
                                    size: 50,
                                    color: Colors.black54,
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    'برندی پیدا نشد',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black54,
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
            if (data == null)
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 100),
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
