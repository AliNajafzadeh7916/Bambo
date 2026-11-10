import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:bambo/Data/Models/sub_category.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:latlong2/latlong.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:location/location.dart';
import '../../Data/Models/category.dart';
import '../../Data/Models/province.dart';
import '../../Logic/Providers/SharedPreferences/shared_preferences.dart';
import 'notifications.dart';
import 'shop.dart';
import 'package:provider/provider.dart';
import 'package:smooth_corner_updated/smooth_corner.dart';
import 'package:text_scroll/text_scroll.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../Constant/urls.dart';
import '../../Data/App/dynamic_data.dart';
import '../../Data/Models/banner_slide.dart';
import '../../Data/Models/city.dart';
import '../../Data/Models/shop/shop.dart';
import '../../Logic/Providers/Api/api_connection.dart';
import '../../Logic/Providers/Route/routeProvider.dart';
import 'brands.dart';
import 'products.dart';

class HomeScreen extends StatefulWidget {
  static String routeName = '/home';

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  final appLinks = AppLinks();
  StreamSubscription<Uri>? _linkSubscription;
  List<BannerSlide> slides = [BannerSlide()];
  List<Category> categories = [];
  List<SubCategory> subCategories = [];
  List<List<Shop>> homeData = [[], []];

  Future choiceLocation() async {
    List<Province>? provinces;
    List<City>? cities;
    int? provinceCode;
    int? cityCode;
    bool typeOfChoice = false;
    String mapApiKey =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6IjE5Nzg2MWRmNjlmNjE4NDllMDEwYWVhMGUxOTMwZmRjMzEwOTZlNjU2MTZjMjQzODE2NjY5ZjA1NzQ1OTI3OTUzM2Q5NjJkNjRjMzc1MTJhIn0.eyJhdWQiOiIzMTQ5OSIsImp0aSI6IjE5Nzg2MWRmNjlmNjE4NDllMDEwYWVhMGUxOTMwZmRjMzEwOTZlNjU2MTZjMjQzODE2NjY5ZjA1NzQ1OTI3OTUzM2Q5NjJkNjRjMzc1MTJhIiwiaWF0IjoxNzQxNzYyNTUzLCJuYmYiOjE3NDE3NjI1NTMsImV4cCI6MTc0NDI2ODE1Mywic3ViIjoiIiwic2NvcGVzIjpbImJhc2ljIl19.oe8AP-rAFrH37H-rrFC1PwczuGcSMsPcVW22-jiCaR_a5C7wj04gutPc6zcsMmchzV00GKuTg7KaSb4vMn7haJIxNJWf9N9Eam54C_0t5G5knOFLDL_iNGOaUkRbnwowmkJjrmdl7ZgvNuMCVMkwwEKLFBBIp7nyg7qqfcRg2tMP8dE689UhQvQcNFkOjd9brrEF_4W2HoEduIQFFTUuFjZQKrUfUvXbezCXXjDdYDyPGScXAskRflYHwhBDkD7HmRdp96Zrq5SkUC1wB1MpFI1PfwiC7kUjefjl6QBycZP-1yuyxeudG79fZhavzrVrb3KyshAJhmLCDsC6EmtLpg';
    MapController mapController = MapController();
    bool locationIsLoading = false;

    List<String>? location = await getLocation();

    Map? addressData;

    await showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, changeState) {
            getMyLocation() async {
              changeState(() {
                locationIsLoading = true;
              });
              Location location = Location();

              bool serviceEnabled;
              PermissionStatus permissionGranted;
              LocationData locationData;

              permissionGranted = await location.hasPermission();
              if (permissionGranted == PermissionStatus.denied) {
                permissionGranted = await location.requestPermission();
                if (permissionGranted != PermissionStatus.granted) {
                  changeState(() {
                    locationIsLoading = false;
                  });
                  return;
                }
              }

              serviceEnabled = await location.serviceEnabled();
              if (!serviceEnabled) {
                changeState(() {
                  locationIsLoading = false;
                });
                return;
              }

              locationData = await location.getLocation();

              mapController.move(
                LatLng(locationData.latitude!, locationData.longitude!),
                12,
              );

              addressData = await getAddressFromLatLong(
                context: context,
                locationLAT: locationData.latitude!,
                locationLNG: locationData.longitude!,
              );

              provinceCode = provinces!
                  .firstWhere(
                    (element) => element.name == addressData!['Province'],
                  )
                  .code;
              cityCode = null;
              cities = null;
              cities = await getCity(context: context, code: provinceCode!);
              cityCode = cities!
                  .firstWhere((element) => element.name == addressData!['City'])
                  .code;

              changeState(() {
                locationIsLoading = false;
              });
            }

            getProvinceList() async {
              provinces = await getProvince(context: context);
              if (location != null) {
                provinceCode = int.parse(location.first);
                changeState(() {});
                cities = await getCity(context: context, code: provinceCode!);

                cityCode = int.parse(location.last);
              }
              changeState(() {});
            }

            if (provinces == null) {
              getProvinceList();
            }

            return PopScope(
              canPop: true,
              child: AlertDialog(
                shape: SmoothRectangleBorder(
                  borderRadius: BorderRadius.circular(35),
                  smoothness: 1,
                ),
                title: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Iconsax.close_circle_outline),
                      ),
                      SizedBox(width: 20),
                      const Text(
                        'شهر یا منطقه خود را وارد کنید',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Expanded(child: Container()),
                    ],
                  ),
                ),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'شما می‌توانید از نقشه یا وارد کردن دستی آدرس استفاده کنید.',
                      textAlign: TextAlign.center,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                changeState(() {
                                  typeOfChoice = false;
                                });
                              },
                              child: Container(
                                margin: EdgeInsets.symmetric(horizontal: 5),
                                padding: EdgeInsets.symmetric(horizontal: 10),
                                height: 45,
                                decoration: ShapeDecoration(
                                  color: !typeOfChoice
                                      ? Theme.of(context).primaryColor
                                      : Colors.transparent,

                                  shape: SmoothRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    smoothness: 1,
                                    side: BorderSide(
                                      color: Theme.of(context).primaryColor,
                                    ),
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    'وارد کردن دستی',
                                    style: TextStyle(
                                      color: !typeOfChoice
                                          ? Colors.white
                                          : Theme.of(context).primaryColor,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 5),
                          Expanded(
                            child: GestureDetector(
                              onTap: () async {
                                changeState(() {
                                  typeOfChoice = true;
                                });
                                await getMyLocation();
                              },
                              child: Container(
                                margin: EdgeInsets.symmetric(horizontal: 5),
                                padding: EdgeInsets.symmetric(horizontal: 10),
                                height: 45,
                                decoration: ShapeDecoration(
                                  color: typeOfChoice
                                      ? Theme.of(context).primaryColor
                                      : Colors.transparent,

                                  shape: SmoothRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    smoothness: 1,
                                    side: BorderSide(
                                      color: Theme.of(context).primaryColor,
                                    ),
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    'دریافت از نقشه',
                                    style: TextStyle(
                                      color: typeOfChoice
                                          ? Colors.white
                                          : Theme.of(context).primaryColor,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (typeOfChoice)
                      SizedBox(
                        height: 200,
                        width: 300,
                        child: SmoothClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          smoothness: 1,
                          child: FlutterMap(
                            mapController: mapController,
                            options: MapOptions(
                              initialCenter: LatLng(35.837898, 51.366281),
                              initialZoom: 8,
                              onLongPress: (tapPosition, langLet) {},
                            ),
                            children: [
                              TileLayer(
                                urlTemplate:
                                    "https://map.ir/shiveh/xyz/1.0.0/Shiveh:Shiveh@EPSG:3857@png/{z}/{x}/{y}.png"
                                    "?x-api-key=$mapApiKey",
                              ),
                              Align(
                                alignment: Alignment.bottomRight,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      onPressed: () async {
                                        mapController.rotate(0);
                                      },
                                      icon: CircleAvatar(
                                        backgroundColor: Theme.of(
                                          context,
                                        ).primaryColor,
                                        child: Icon(
                                          Iconsax.direct_up_outline,
                                          size: 20,
                                        ),
                                      ),
                                    ),
                                    IconButton(
                                      onPressed: () async {
                                        await getMyLocation();
                                      },
                                      icon: CircleAvatar(
                                        backgroundColor: Theme.of(
                                          context,
                                        ).primaryColor,
                                        child: locationIsLoading
                                            ? LoadingAnimationWidget.threeArchedCircle(
                                                color: Colors.white,
                                                size: 20,
                                              )
                                            : Icon(Iconsax.gps_outline),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Align(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Iconsax.location_bold,
                                      size: 35,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                    SizedBox(height: 1.5),
                                    Container(
                                      height: 15,
                                      width: 15,
                                      decoration: BoxDecoration(
                                        color: Colors.blue,
                                        border: Border.all(color: Colors.white),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                    ),
                                    SizedBox(height: 36.5),
                                  ],
                                ),
                              ),
                              Align(
                                alignment: Alignment.bottomLeft,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      onPressed: () async {
                                        changeState(() {
                                          locationIsLoading = true;
                                        });

                                        addressData =
                                            await getAddressFromLatLong(
                                              context: context,
                                              locationLAT: mapController
                                                  .camera
                                                  .center
                                                  .latitude,
                                              locationLNG: mapController
                                                  .camera
                                                  .center
                                                  .longitude,
                                            );

                                        provinceCode = provinces!
                                            .firstWhere(
                                              (element) =>
                                                  element.name ==
                                                  addressData!['Province'],
                                            )
                                            .code;
                                        cityCode = null;
                                        cities = null;
                                        cities = await getCity(
                                          context: context,
                                          code: provinceCode!,
                                        );
                                        if (addressData!['City'].isNotEmpty) {
                                          cityCode = cities!
                                              .firstWhere(
                                                (element) =>
                                                    element.name ==
                                                    addressData!['City'],
                                              )
                                              .code;
                                        }

                                        changeState(() {
                                          locationIsLoading = false;
                                        });
                                      },
                                      icon: CircleAvatar(
                                        backgroundColor: Theme.of(
                                          context,
                                        ).primaryColor,
                                        child: Icon(
                                          Iconsax.tick_circle_bold,
                                          size: 30,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    Row(
                      children: [
                        Text(
                          'استان',
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            height: 2.5,
                          ),
                        ),
                      ],
                    ),
                    PopupMenuButton(
                      enabled: !typeOfChoice,
                      padding: EdgeInsets.zero,
                      elevation: 1,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      constraints: BoxConstraints(
                        maxHeight: 250,
                        minWidth: 150,
                      ),
                      icon: Container(
                        height: 50,
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        decoration: ShapeDecoration(
                          color: Color(0XFFF0F3F8),
                          shape: SmoothRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            smoothness: 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            if (provinces != null)
                              if (provinceCode != null)
                                Text(
                                  '${provinces!.firstWhere((element) => element.code == provinceCode).name}',
                                  style: TextStyle(fontSize: 16),
                                )
                              else
                                Text(
                                  'انتخاب استان',
                                  style: TextStyle(color: Colors.grey.shade400),
                                )
                            else
                              Row(
                                children: [
                                  Text(
                                    'در حال بارگذاری',
                                    style: TextStyle(
                                      color: Colors.grey.shade400,
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  LoadingAnimationWidget.staggeredDotsWave(
                                    color: Colors.grey.shade400,
                                    size: 40,
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                      itemBuilder: (BuildContext context) {
                        return [
                          for (Province province in provinces!)
                            PopupMenuItem(
                              child: Text(
                                '${province.name}',
                                style: TextStyle(fontSize: 16),
                              ),
                              onTap: () async {
                                changeState(() {
                                  provinceCode = province.code;
                                  cityCode = null;
                                  cities = null;
                                });
                                cities = await getCity(
                                  context: context,
                                  code: provinceCode!,
                                );
                                changeState(() {});
                              },
                            ),
                        ];
                      },
                    ),
                    Row(
                      children: [
                        Text(
                          'شهر',
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            height: 2.5,
                          ),
                        ),
                      ],
                    ),
                    PopupMenuButton(
                      enabled: !typeOfChoice,

                      padding: EdgeInsets.zero,
                      elevation: 1,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      constraints: BoxConstraints(
                        maxHeight: 250,
                        minWidth: 150,
                      ),
                      icon: Container(
                        height: 50,
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        decoration: ShapeDecoration(
                          color: Color(0XFFF0F3F8),
                          shape: SmoothRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            smoothness: 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            if (cities != null)
                              if (cityCode != null)
                                Text(
                                  '${cities!.firstWhere((element) => element.code == cityCode).name}',
                                  style: TextStyle(fontSize: 16),
                                )
                              else
                                Text(
                                  'انتخاب شهر',
                                  style: TextStyle(color: Colors.grey.shade400),
                                )
                            else if (provinceCode == null)
                              Text(
                                'استان را انتخاب کنید',
                                style: TextStyle(color: Colors.grey.shade400),
                              )
                            else
                              Row(
                                children: [
                                  Text(
                                    'در حال بارگذاری',
                                    style: TextStyle(
                                      color: Colors.grey.shade400,
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  LoadingAnimationWidget.staggeredDotsWave(
                                    color: Colors.grey.shade400,
                                    size: 40,
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                      itemBuilder: (BuildContext context) {
                        return [
                          for (City city in cities!)
                            PopupMenuItem(
                              child: Text(
                                '${city.name}',
                                style: TextStyle(fontSize: 16),
                              ),
                              onTap: () {
                                changeState(() {
                                  cityCode = city.code;
                                });
                              },
                            ),
                        ];
                      },
                    ),
                  ],
                ),
                actions: [
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () async {
                            await saveLocation(
                              province: provinces!.firstWhere(
                                (element) => element.code == provinceCode,
                              ),
                              city: cities!.firstWhere(
                                (element) => element.code == cityCode,
                              ),
                            );
                            activeCity = cities!
                                .firstWhere(
                                  (element) => element.code == cityCode,
                                )
                                .name;
                            getDataHome();
                            Navigator.pop(context);
                          },
                          child: Container(
                            margin: EdgeInsets.symmetric(horizontal: 5),
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            height: 50,
                            decoration: ShapeDecoration(
                              color: cityCode != null
                                  ? Theme.of(context).primaryColor
                                  : Colors.black26,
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
                                    Iconsax.location_outline,
                                    color: Colors.white,
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    'ثبت شهر',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 17,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Future getSliders() async {
    slides = await getSlider(context: context);
    setState(() {});
  }

  Future getCategories() async {
    categories = await getCategory(context: context);
    setState(() {});
  }

  Future getSubCategories() async {
    subCategories = await getAllSubCat(context: context);
    setState(() {});
  }

  Future getDataHome() async {
    List<String>? location = await getLocation();

    homeData = await getInfoHome(
      context: context,
      city: int.tryParse(location?.last ?? ''),
    );

    setState(() {});
  }

  Future initAppLinks() async {
    final initial = await appLinks.getInitialLink();
    if (initial != null) {
    } else {
      debugPrint('🟢 App opened normally (no app link)');
    }
    _linkSubscription = appLinks.uriLinkStream.listen((uri) {
      debugPrint('📩 Received new link while running: $uri');
      handleDeepLink(uri);
    });
  }

  Future handleDeepLink(Uri uri) async {
    if (uri.host == 'bamboo24.ir' && uri.path.contains('shop')) {
      Navigator.pushNamed(
        context,
        ShopScreen.routeName,
        arguments: Shop(code: int.parse(uri.query.split('=').last)),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    tabController = TabController(initialIndex: 0, length: 4, vsync: this);
    getSliders();
    getCategories();
    getSubCategories();
    getDataHome();
    initAppLinks();
  }

  @override
  Widget build(BuildContext context) {
    RouteProvider routeProvider = Provider.of<RouteProvider>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        surfaceTintColor: Theme.of(context).scaffoldBackgroundColor,
        flexibleSpace: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: 2,
                child: Row(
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
                                    '${Urls.baseUrl}${userData.profile}',
                                  ),
                            fit: BoxFit.cover,
                          ),
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ),
                    SizedBox(width: 5),
                    IconButton(
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          NotificationsScreen.routeName,
                        );
                      },
                      icon: Icon(
                        Iconsax.notification_bing_outline,
                        size: 28,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
              Flexible(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Flexible(
                      child: GestureDetector(
                        onTap: () {
                          choiceLocation();
                        },
                        child: Row(
                          children: [
                            Flexible(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).colorScheme.primary,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Iconsax.location_outline,
                                      color: Colors.white,
                                      size: 18,
                                    ),
                                    const SizedBox(width: 2),
                                    Flexible(
                                      child: TextScroll(
                                        activeCity ?? 'شهر خود را انتخاب کنید',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 14,
                                        ),
                                        textAlign: TextAlign.center,
                                        mode: TextScrollMode.endless,
                                        velocity: const Velocity(
                                          pixelsPerSecond: Offset(20, 0),
                                        ),
                                        pauseBetween: const Duration(
                                          seconds: 1,
                                        ),
                                        textDirection: TextDirection.rtl,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        bottom: TabBar(
          controller: tabController,
          isScrollable: true,
          tabAlignment: TabAlignment.center,
          dividerHeight: 0,
          indicatorWeight: 4,
          indicatorPadding: EdgeInsets.only(top: 45),
          indicator: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Theme.of(context).colorScheme.primary,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          labelStyle: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            fontFamily: 'Kalameh',
          ),
          unselectedLabelStyle: TextStyle(
            fontWeight: FontWeight.w500,
            fontFamily: 'Kalameh',
          ),
          tabs: [
            Tab(text: 'برای شما'),
            Tab(text: 'دسته‌بندی ها'),
            Tab(text: 'برند ها'),
            Tab(text: 'کالا ها'),
          ],
        ),
      ),
      body: TabBarView(
        controller: tabController,
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CarouselSlider(
                  options: CarouselOptions(
                    autoPlay: slides.length > 1 ? true : false,
                    aspectRatio: 4 / 3,
                    viewportFraction: 1,
                    enableInfiniteScroll: true,
                  ),
                  items: [
                    for (BannerSlide slide in slides)
                      GestureDetector(
                        onTap: () async {
                          await launchUrl(
                            Uri.parse(slide.link!),
                            mode: LaunchMode.externalApplication,
                          );
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 25,
                          ),
                          decoration: ShapeDecoration(
                            shape: SmoothRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                              smoothness: 1,
                            ),
                            image: slide.image != null
                                ? DecorationImage(
                                    image: NetworkImage(
                                      '${Urls.baseUrl}${slide.image}',
                                    ),
                                    fit: BoxFit.cover,
                                  )
                                : null,
                            color: Colors.amber,
                          ),
                        ),
                      ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (homeData.first.isNotEmpty)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'فروشگاه های برتر',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 20),
                            CarouselSlider(
                              options: CarouselOptions(
                                padEnds: false,
                                viewportFraction: 0.7,
                                enableInfiniteScroll: false,
                              ),
                              items: [
                                for (
                                  int i = 0;
                                  i < homeData.first.length;
                                  i += 2
                                )
                                  Column(
                                    spacing: 20,
                                    children: [
                                      for (int j = i; j <= i + 1; j++)
                                        if (j < homeData.first.length)
                                          GestureDetector(
                                            onTap: () async {
                                              Navigator.pushNamed(
                                                context,
                                                ShopScreen.routeName,
                                                arguments: homeData.first[j],
                                              );
                                            },
                                            child: Container(
                                              margin: EdgeInsets.only(left: 15),
                                              color: Colors.transparent,
                                              child: Row(
                                                children: [
                                                  Container(
                                                    height: 80,
                                                    width: 80,
                                                    decoration: ShapeDecoration(
                                                      shape: SmoothRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              12,
                                                            ),
                                                        smoothness: 1,
                                                      ),
                                                    ),
                                                    child: SmoothClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            12,
                                                          ),
                                                      smoothness: 1,
                                                      child: Image.network(
                                                        '${Urls.baseUrl}${homeData.first[j].image?.image!}',
                                                        errorBuilder:
                                                            (
                                                              BuildContext
                                                              context,
                                                              Object exception,
                                                              StackTrace?
                                                              stackTrace,
                                                            ) {
                                                              return Icon(
                                                                Iconsax
                                                                    .gallery_slash_outline,
                                                                size: 70,
                                                                color:
                                                                    Colors.grey,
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
                                                          CrossAxisAlignment
                                                              .start,
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      spacing: 5,
                                                      children: [
                                                        Row(
                                                          children: [
                                                            Flexible(
                                                              child: Text(
                                                                homeData
                                                                    .first[j]
                                                                    .name!,
                                                                overflow:
                                                                    TextOverflow
                                                                        .ellipsis,
                                                                style: TextStyle(
                                                                  fontSize: 15,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                ),
                                                              ),
                                                            ),
                                                            SizedBox(width: 3),
                                                            if (homeData
                                                                    .first[j]
                                                                    .blueTick ??
                                                                false)
                                                              Icon(
                                                                Iconsax
                                                                    .verify_bold,
                                                                size: 20,
                                                                color: Colors
                                                                    .blueAccent,
                                                              ),
                                                          ],
                                                        ),
                                                        Text(
                                                          homeData
                                                                  .first[j]
                                                                  .subCategory
                                                                  ?.first
                                                                  .name ??
                                                              'بدون دسته بندی',
                                                          style: TextStyle(
                                                            fontSize: 13,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            color:
                                                                homeData
                                                                        .first[j]
                                                                        .subCategory !=
                                                                    null
                                                                ? Colors.black
                                                                : Colors
                                                                      .black38,
                                                          ),
                                                        ),
                                                        Text.rich(
                                                          textDirection:
                                                              TextDirection.ltr,
                                                          TextSpan(
                                                            text:
                                                                '${homeData.first[j].avgRating!.toDouble()}',
                                                            style: TextStyle(
                                                              fontSize: 12,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                            ),
                                                            children: [
                                                              WidgetSpan(
                                                                alignment:
                                                                    PlaceholderAlignment
                                                                        .middle,
                                                                child: Icon(
                                                                  Iconsax
                                                                      .star_bulk,
                                                                  color: Colors
                                                                      .amber,
                                                                  size: 15,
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
                                          ),
                                    ],
                                  ),
                              ],
                            ),
                          ],
                        ),
                      if (homeData.last.isNotEmpty)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'فروشگاه های پیشنهادی',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 20),
                            CarouselSlider(
                              options: CarouselOptions(
                                padEnds: false,
                                viewportFraction: 0.7,
                                enableInfiniteScroll: false,
                              ),
                              items: [
                                for (
                                  int i = 0;
                                  i < homeData.last.length;
                                  i += 2
                                )
                                  Column(
                                    spacing: 20,
                                    children: [
                                      for (int j = i; j <= i + 1; j++)
                                        if (j < homeData.last.length)
                                          GestureDetector(
                                            onTap: () {
                                              Navigator.pushNamed(
                                                context,
                                                ShopScreen.routeName,
                                                arguments: homeData.last[j],
                                              );
                                            },
                                            child: Container(
                                              margin: EdgeInsets.only(left: 15),
                                              color: Colors.transparent,
                                              child: Row(
                                                children: [
                                                  Container(
                                                    height: 80,
                                                    width: 80,
                                                    decoration: ShapeDecoration(
                                                      shape: SmoothRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              12,
                                                            ),
                                                        smoothness: 1,
                                                      ),
                                                    ),
                                                    child: SmoothClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            12,
                                                          ),
                                                      smoothness: 1,
                                                      child: Image.network(
                                                        '${Urls.baseUrl}${homeData.last[j].image?.image!}',
                                                        errorBuilder:
                                                            (
                                                              BuildContext
                                                              context,
                                                              Object exception,
                                                              StackTrace?
                                                              stackTrace,
                                                            ) {
                                                              return Icon(
                                                                Iconsax
                                                                    .gallery_slash_outline,
                                                                size: 70,
                                                                color:
                                                                    Colors.grey,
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
                                                          CrossAxisAlignment
                                                              .start,
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      spacing: 5,
                                                      children: [
                                                        Row(
                                                          children: [
                                                            Flexible(
                                                              child: Text(
                                                                homeData
                                                                    .last[j]
                                                                    .name!,
                                                                overflow:
                                                                    TextOverflow
                                                                        .ellipsis,
                                                                style: TextStyle(
                                                                  fontSize: 15,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                ),
                                                              ),
                                                            ),
                                                            SizedBox(width: 3),
                                                            if (homeData
                                                                    .last[j]
                                                                    .blueTick ??
                                                                false)
                                                              Icon(
                                                                Iconsax
                                                                    .verify_bold,
                                                                size: 20,
                                                                color: Colors
                                                                    .blueAccent,
                                                              ),
                                                          ],
                                                        ),
                                                        Text(
                                                          '${homeData.last[j].subCategory?.last.name ?? 'بدون دسته بندی'}',
                                                          style: TextStyle(
                                                            fontSize: 13,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            color:
                                                                homeData
                                                                        .last[j]
                                                                        .subCategory !=
                                                                    null
                                                                ? Colors.black
                                                                : Colors
                                                                      .black38,
                                                          ),
                                                        ),
                                                        Text.rich(
                                                          textDirection:
                                                              TextDirection.ltr,
                                                          TextSpan(
                                                            text:
                                                                '${homeData.last[j].avgRating!.toDouble()}',
                                                            style: TextStyle(
                                                              fontSize: 12,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                            ),
                                                            children: [
                                                              WidgetSpan(
                                                                alignment:
                                                                    PlaceholderAlignment
                                                                        .middle,
                                                                child: Icon(
                                                                  Iconsax
                                                                      .star_bulk,
                                                                  color: Colors
                                                                      .amber,
                                                                  size: 15,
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
                                          ),
                                    ],
                                  ),
                              ],
                            ),
                          ],
                        ),
                      // Column(
                      //   crossAxisAlignment: CrossAxisAlignment.start,
                      //   children: [
                      //     Text(
                      //       'پیشنهاد شگفت انگیز',
                      //       style: TextStyle(
                      //         fontSize: 18,
                      //         fontWeight: FontWeight.w600,
                      //       ),
                      //     ),
                      //     SizedBox(height: 20),
                      //     CarouselSlider(
                      //       options: CarouselOptions(
                      //         padEnds: false,
                      //         viewportFraction: 0.7,
                      //         enableInfiniteScroll: false,
                      //       ),
                      //       items: [
                      //         for (int i = 0; i < 10; i++)
                      //           Column(
                      //             spacing: 20,
                      //             children: [
                      //               GestureDetector(
                      //                 onTap: () {
                      //                   Navigator.pushNamed(
                      //                     context,
                      //                     ProductScreen.routeName,
                      //                   );
                      //                 },
                      //                 child: Container(
                      //                   color: Colors.transparent,
                      //                   child: Row(
                      //                     children: [
                      //                       Container(
                      //                         height: 80,
                      //                         width: 80,
                      //                         decoration: ShapeDecoration(
                      //                           shape: SmoothRectangleBorder(
                      //                             borderRadius:
                      //                                 BorderRadius.circular(12),
                      //                             smoothness: 1,
                      //                           ),
                      //                           color: Colors.amber,
                      //                         ),
                      //                       ),
                      //                       SizedBox(width: 15),
                      //                       Column(
                      //                         crossAxisAlignment:
                      //                             CrossAxisAlignment.start,
                      //                         mainAxisSize: MainAxisSize.min,
                      //                         spacing: 5,
                      //                         children: [
                      //                           Text(
                      //                             'آیفون 15 پرومکس',
                      //                             style: TextStyle(
                      //                               fontSize: 15,
                      //                               fontWeight: FontWeight.w500,
                      //                             ),
                      //                           ),
                      //                           Text(
                      //                             'موبایل - کالای دیجیتال',
                      //                             style: TextStyle(
                      //                               fontSize: 13,
                      //                               fontWeight: FontWeight.w500,
                      //                             ),
                      //                           ),
                      //                           Text.rich(
                      //                               textDirection:
                      //                                   TextDirection.ltr,
                      //                               TextSpan(
                      //                                 text: '4.8',
                      //                                 style: TextStyle(
                      //                                   fontSize: 12,
                      //                                   fontWeight:
                      //                                       FontWeight.w500,
                      //                                 ),
                      //                                 children: [
                      //                                   WidgetSpan(
                      //                                     alignment:
                      //                                         PlaceholderAlignment
                      //                                             .middle,
                      //                                     child: Icon(
                      //                                       Iconsax.star_bulk,
                      //                                       color: Colors.amber,
                      //                                       size: 15,
                      //                                     ),
                      //                                   ),
                      //                                 ],
                      //                               )),
                      //                         ],
                      //                       )
                      //                     ],
                      //                   ),
                      //                 ),
                      //               ),
                      //               GestureDetector(
                      //                 onTap: () {
                      //                   Navigator.pushNamed(
                      //                       context, ProductScreen.routeName);
                      //                 },
                      //                 child: Container(
                      //                   color: Colors.transparent,
                      //                   child: Row(
                      //                     children: [
                      //                       Container(
                      //                         height: 80,
                      //                         width: 80,
                      //                         decoration: ShapeDecoration(
                      //                           shape: SmoothRectangleBorder(
                      //                             borderRadius:
                      //                                 BorderRadius.circular(12),
                      //                             smoothness: 1,
                      //                           ),
                      //                           color: Colors.amber,
                      //                         ),
                      //                       ),
                      //                       SizedBox(width: 15),
                      //                       Column(
                      //                         crossAxisAlignment:
                      //                             CrossAxisAlignment.start,
                      //                         mainAxisSize: MainAxisSize.min,
                      //                         spacing: 5,
                      //                         children: [
                      //                           Text(
                      //                             'آیفون 15 پرومکس',
                      //                             style: TextStyle(
                      //                               fontSize: 15,
                      //                               fontWeight: FontWeight.w500,
                      //                             ),
                      //                           ),
                      //                           Text(
                      //                             'موبایل - کالای دیجیتال',
                      //                             style: TextStyle(
                      //                               fontSize: 13,
                      //                               fontWeight: FontWeight.w500,
                      //                             ),
                      //                           ),
                      //                           Text.rich(
                      //                             textDirection:
                      //                                 TextDirection.ltr,
                      //                             TextSpan(
                      //                               text: '4.8',
                      //                               style: TextStyle(
                      //                                 fontSize: 12,
                      //                                 fontWeight:
                      //                                     FontWeight.w500,
                      //                               ),
                      //                               children: [
                      //                                 WidgetSpan(
                      //                                   alignment:
                      //                                       PlaceholderAlignment
                      //                                           .middle,
                      //                                   child: Icon(
                      //                                     Iconsax.star_bulk,
                      //                                     color: Colors.amber,
                      //                                     size: 15,
                      //                                   ),
                      //                                 ),
                      //                               ],
                      //                             ),
                      //                           ),
                      //                         ],
                      //                       )
                      //                     ],
                      //                   ),
                      //                 ),
                      //               ),
                      //             ],
                      //           ),
                      //       ],
                      //     ),
                      //   ],
                      // ),
                      // Column(
                      //   crossAxisAlignment: CrossAxisAlignment.start,
                      //   children: [
                      //     Text(
                      //       'پیشنهاد شده برای شما',
                      //       style: TextStyle(
                      //         fontSize: 18,
                      //         fontWeight: FontWeight.w600,
                      //       ),
                      //     ),
                      //     SizedBox(height: 20),
                      //     CarouselSlider(
                      //       options: CarouselOptions(
                      //         aspectRatio: 1.3,
                      //         padEnds: false,
                      //         viewportFraction: 0.7,
                      //         enableInfiniteScroll: false,
                      //       ),
                      //       items: [
                      //         for (int i = 0; i < 10; i++)
                      //           Padding(
                      //             padding: EdgeInsets.only(left: 15),
                      //             child: Column(
                      //               children: [
                      //                 Container(
                      //                   height: 150,
                      //                   decoration: ShapeDecoration(
                      //                     shape: SmoothRectangleBorder(
                      //                       borderRadius:
                      //                           BorderRadius.circular(12),
                      //                       smoothness: 1,
                      //                     ),
                      //                     color: Colors.amber,
                      //                   ),
                      //                 ),
                      //                 SizedBox(height: 20),
                      //                 Row(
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
                      //                           'آیفون 15 پرومکس',
                      //                           style: TextStyle(
                      //                             fontSize: 15,
                      //                             fontWeight: FontWeight.w500,
                      //                           ),
                      //                         ),
                      //                         Text(
                      //                           'موبایل - کالای دیجیتال',
                      //                           style: TextStyle(
                      //                             fontSize: 13,
                      //                             fontWeight: FontWeight.w500,
                      //                           ),
                      //                         ),
                      //                         Text.rich(
                      //                             textDirection:
                      //                                 TextDirection.ltr,
                      //                             TextSpan(
                      //                               text: '4.8',
                      //                               style: TextStyle(
                      //                                 fontSize: 12,
                      //                                 fontWeight:
                      //                                     FontWeight.w500,
                      //                               ),
                      //                               children: [
                      //                                 WidgetSpan(
                      //                                   alignment:
                      //                                       PlaceholderAlignment
                      //                                           .middle,
                      //                                   child: Icon(
                      //                                     Iconsax.star_bulk,
                      //                                     color: Colors.amber,
                      //                                     size: 15,
                      //                                   ),
                      //                                 ),
                      //                               ],
                      //                             )),
                      //                       ],
                      //                     )
                      //                   ],
                      //                 ),
                      //               ],
                      //             ),
                      //           ),
                      //       ],
                      //     ),
                      //   ],
                      // ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: Column(
              children: [
                for (Category category in categories)
                  GestureDetector(
                    onTap: () {
                      routeProvider.goToSearch(arg: category.name!);
                    },
                    child: ExpandablePanel(
                      theme: const ExpandableThemeData(
                        iconColor: Colors.grey,
                        iconSize: 30,
                        headerAlignment: ExpandablePanelHeaderAlignment.center,
                      ),
                      header: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 0,
                          vertical: 10,
                        ),
                        child: Row(
                          children: [
                            SmoothClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              smoothness: 1,
                              child: Image.network(
                                '${Urls.baseUrl}${category.image!}',
                                height: 70,
                                width: 70,
                                errorBuilder:
                                    (
                                      BuildContext context,
                                      Object exception,
                                      StackTrace? stackTrace,
                                    ) {
                                      return Icon(
                                        Iconsax.gallery_slash_outline,
                                        size: 70,
                                        color: Colors.grey,
                                      );
                                    },
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(width: 15),
                            Expanded(
                              child: Text(
                                category.name!,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      collapsed: Row(),
                      expanded: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        child: Column(
                          spacing: 25,
                          children: [
                            for (SubCategory subCat in subCategories)
                              if (subCat.category!.code == category.code)
                                GestureDetector(
                                  onTap: () async {
                                    routeProvider.goToSearch(arg: subCat.name!);
                                  },
                                  child: Container(
                                    color: Colors.transparent,
                                    child: Row(
                                      children: [
                                        SizedBox(width: 15),
                                        Icon(
                                          Iconsax.component_bold,
                                          size: 20,
                                          color: Theme.of(
                                            context,
                                          ).colorScheme.primary,
                                        ),
                                        SizedBox(width: 10),
                                        Expanded(
                                          child: Text(
                                            '${subCat.name}',
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          BrandsScreen(),
          ProductsScreen(),
        ],
      ),
    );
  }
}
