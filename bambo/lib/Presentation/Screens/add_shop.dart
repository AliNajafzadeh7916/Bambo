import 'dart:io';
import 'dart:ui' as ui;

import 'package:dio/dio.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:easy_stepper/easy_stepper.dart'
    show EasyStep, EasyStepper, LineStyle, LineType;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:image_picker/image_picker.dart';
import 'package:latlong2/latlong.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:location/location.dart';
import '../../Data/Models/shop_data/shop_data.dart';
import '../../Data/Models/sub_category.dart';
import '../../Data/Models/shop_data_info/phone.dart';
import '../../Data/Models/shop_data_info/shop_data_info.dart';
import 'package:path_provider/path_provider.dart';
import 'package:smooth_corner_updated/smooth_corner.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../Constant/urls.dart';
import '../../Data/Models/city.dart';
import '../../Data/Models/province.dart';
import '../../Logic/Providers/Api/api_connection.dart';
import '../Component/custom_toast.dart';
import '../Component/supporting.dart';

class AddShopScreen extends StatefulWidget {
  const AddShopScreen({super.key});

  static String routeName = '/addShopScreen';

  @override
  State<AddShopScreen> createState() => _AddShopScreenState();
}

class _AddShopScreenState extends State<AddShopScreen> {
  ShopData? args;
  ShopDataInfo? info;
  bool init = true;

  int activeStep = 0;
  bool isActiveSendForm = false;
  List<SubCategory> subCategories = [];
  List<Province>? provinces;
  List<City>? cities;
  List<Phone> phones = [];
  int? provinceCode;
  int? cityCode;
  TextEditingController nameController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController zipCodeController = TextEditingController();
  TextEditingController titleController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  List<SubCategory> subCategoriesList = [];
  Key cityDropdownKey = UniqueKey();
  XFile? mainPhoto;
  List<XFile> photos = [];
  double fileSize = 0;
  Size photoSize = Size(0, 0);
  String mapApiKey =
      'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6IjE5Nzg2MWRmNjlmNjE4NDllMDEwYWVhMGUxOTMwZmRjMzEwOTZlNjU2MTZjMjQzODE2NjY5ZjA1NzQ1OTI3OTUzM2Q5NjJkNjRjMzc1MTJhIn0.eyJhdWQiOiIzMTQ5OSIsImp0aSI6IjE5Nzg2MWRmNjlmNjE4NDllMDEwYWVhMGUxOTMwZmRjMzEwOTZlNjU2MTZjMjQzODE2NjY5ZjA1NzQ1OTI3OTUzM2Q5NjJkNjRjMzc1MTJhIiwiaWF0IjoxNzQxNzYyNTUzLCJuYmYiOjE3NDE3NjI1NTMsImV4cCI6MTc0NDI2ODE1Mywic3ViIjoiIiwic2NvcGVzIjpbImJhc2ljIl19.oe8AP-rAFrH37H-rrFC1PwczuGcSMsPcVW22-jiCaR_a5C7wj04gutPc6zcsMmchzV00GKuTg7KaSb4vMn7haJIxNJWf9N9Eam54C_0t5G5knOFLDL_iNGOaUkRbnwowmkJjrmdl7ZgvNuMCVMkwwEKLFBBIp7nyg7qqfcRg2tMP8dE689UhQvQcNFkOjd9brrEF_4W2HoEduIQFFTUuFjZQKrUfUvXbezCXXjDdYDyPGScXAskRflYHwhBDkD7HmRdp96Zrq5SkUC1wB1MpFI1PfwiC7kUjefjl6QBycZP-1yuyxeudG79fZhavzrVrb3KyshAJhmLCDsC6EmtLpg';
  MapController mapController = MapController();
  bool locationIsLoading = false;

  Future getSubCat() async {
    subCategories = await getAllSubCat(context: context);
    setState(() {});
  }

  Future getProvinceList() async {
    provinces = await getProvince(context: context);
    setState(() {});
  }

  Future setData() async {
    // await Future.delayed(Duration(seconds: 2));
    nameController.text = info?.name ?? '';

    subCategoriesList = info?.subCategory != null ? info!.subCategory! : [];

    descriptionController.text = info?.description ?? '';

    if (provinces == null) {
      await getProvinceList();
    }
    provinceCode = info?.province?.code;
    cities ??= await getCity(context: context, code: provinceCode!);
    cityCode = info?.city?.code;

    addressController.text = info?.address ?? '';
    zipCodeController.text = info?.zipCode ?? '';

    phones = info?.phone ?? [];

    for (int index = 0; index < (info?.image ?? []).length; index++) {
      try {
        final dir = await getApplicationDocumentsDirectory();

        final filePath =
            '${dir.path}/${info?.image?[index].image.toString().split('/').last}';
        final file = File(filePath);
        await Dio().download(
          '${Urls.baseUrl}${info?.image?[index].image}',
          filePath,
        );
        XFile photo = XFile(file.path);

        if (index == 0) {
          mainPhoto = photo;
        } else {
          photos.add(photo);
        }
        // file.delete();
      } catch (e) {}
    }
  }

  Future getInfo() async {
    info = await getFullShopInfo(context: context, code: args!.code!);

    setData();

    setState(() {});
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getSubCat();
    getProvinceList();
  }

  @override
  Widget build(BuildContext context) {
    args = ModalRoute.of(context)!.settings.arguments as ShopData?;

    if (args != null) {
      if (init) {
        getInfo();
        init = false;
      }
    }

    return SafeArea(
      child: Scaffold(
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
          title: Text(
            '${args == null ? 'ثبت' : 'ویرایش'} فروشگاه ${args == null ? 'جدید' : ''}',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
          ),
          centerTitle: true,
          actions: [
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
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 30),
                SizedBox(
                  height: 70,
                  child: EasyStepper(
                    activeStep: activeStep,
                    internalPadding: 15,
                    showLoadingAnimation: false,
                    stepRadius: 13,
                    showStepBorder: false,
                    lineStyle: LineStyle(
                      lineLength: 30,
                      lineType: LineType.normal,
                      finishedLineColor: Theme.of(context).primaryColor,
                      unreachedLineColor: Colors.grey,
                      activeLineColor: Colors.grey,
                    ),
                    steps: [
                      EasyStep(
                        customStep: CircleAvatar(
                          backgroundColor: activeStep >= 0
                              ? Theme.of(context).primaryColor
                              : Colors.grey.shade300,
                        ),
                      ),
                      EasyStep(
                        customStep: CircleAvatar(
                          backgroundColor: activeStep >= 1
                              ? Theme.of(context).primaryColor
                              : Colors.grey.shade300,
                        ),
                      ),
                      EasyStep(
                        customStep: CircleAvatar(
                          backgroundColor: activeStep >= 2
                              ? Theme.of(context).primaryColor
                              : Colors.grey.shade300,
                        ),
                      ),
                      EasyStep(
                        customStep: CircleAvatar(
                          backgroundColor: activeStep >= 3
                              ? Theme.of(context).primaryColor
                              : Colors.grey.shade300,
                        ),
                      ),
                      EasyStep(
                        customStep: CircleAvatar(
                          backgroundColor: activeStep >= 4
                              ? Theme.of(context).primaryColor
                              : Colors.grey.shade300,
                        ),
                      ),
                    ],
                    onStepReached: (index) {
                      setState(() {
                        activeStep = index;

                        isActiveSendForm =
                            nameController.text.length >= 2 &&
                                subCategoriesList.isNotEmpty &&
                                provinceCode != null &&
                                cityCode != null &&
                                addressController.text.length >= 5 &&
                                (zipCodeController.text.length == 10 || zipCodeController.text.isEmpty) &&
                                phones.isNotEmpty ;
                      });
                    },
                  ),
                ),
                if (activeStep == 0)
                  Column(
                    children: [
                      Row(
                        children: [
                          Text(
                            '۱. فرم اطلاعات اصلی فروشگاه:',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            'نام فروشگاه',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                              height: 2.5,
                            ),
                          ),
                          Text(
                            '*',
                            style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.w500,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                      TextFormField(
                        controller: nameController,
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(horizontal: 20),
                          filled: true,
                          fillColor: Color(0XFFF0F3F8),
                          hintText: 'نام فروشگاه',
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          hintStyle: TextStyle(
                            color: Colors.black54,
                            letterSpacing: 0,
                            fontSize: 15,
                          ),
                          counterText: '',
                        ),
                        onChanged: (value) {
                          setState(() {});
                        },
                      ),
                      SizedBox(height: 5),
                      Row(
                        children: [
                          Text(
                            'دسته بندی',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                              height: 2.5,
                            ),
                          ),
                          Text(
                            '*',
                            style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.w500,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 15,
                                vertical: 15,
                              ),
                              decoration: BoxDecoration(
                                color: Color(0XFFF0F3F8),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Wrap(
                                children: [
                                  Container(
                                    margin: EdgeInsets.symmetric(horizontal: 5),
                                    height: 50,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        DropdownButton(
                                          padding: EdgeInsets.zero,
                                          hint: subCategories.isNotEmpty
                                              ? Row(
                                                  children: [
                                                    Text(
                                                      'انتخاب دسته بندی',
                                                      style: TextStyle(
                                                        color: Colors
                                                            .grey
                                                            .shade400,
                                                      ),
                                                    ),
                                                    SizedBox(width: 5),
                                                    Icon(
                                                      Iconsax
                                                          .add_circle_outline,
                                                      size: 20,
                                                      color:
                                                          Colors.grey.shade400,
                                                    ),
                                                  ],
                                                )
                                              : Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Text(
                                                      'در حال بارگذاری',
                                                      style: TextStyle(
                                                        color: Colors
                                                            .grey
                                                            .shade400,
                                                      ),
                                                    ),
                                                    const SizedBox(width: 5),
                                                    LoadingAnimationWidget.staggeredDotsWave(
                                                      color:
                                                          Colors.grey.shade400,
                                                      size: 30,
                                                    ),
                                                  ],
                                                ),
                                          icon: Container(),
                                          underline: Container(),
                                          items: [
                                            for (SubCategory subCategory
                                                in subCategories)
                                              DropdownMenuItem(
                                                value: subCategories.indexOf(
                                                  subCategory,
                                                ),
                                                child: Text(
                                                  ' ${subCategory.name} ',
                                                ),
                                              ),
                                          ],
                                          onChanged: (value) {
                                            if (!(subCategoriesList.any(
                                              (element) =>
                                                  element.code ==
                                                  subCategories[value!].code,
                                            ))) {
                                              setState(() {
                                                subCategoriesList.add(
                                                  subCategories[value!],
                                                );
                                              });
                                            }
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                  for (SubCategory subCategory
                                      in subCategoriesList)
                                    Container(
                                      margin: EdgeInsets.symmetric(
                                        horizontal: 5,
                                        vertical: 5,
                                      ),
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 5,
                                      ),
                                      height: 35,
                                      decoration: ShapeDecoration(
                                        color: Theme.of(context).primaryColor,
                                        shape: SmoothRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          smoothness: 1,
                                        ),
                                      ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Text(
                                                '${subCategory.name}',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 15,
                                                ),
                                              ),
                                              SizedBox(width: 5),
                                              GestureDetector(
                                                onTap: () {
                                                  setState(() {
                                                    subCategoriesList.remove(
                                                      subCategory,
                                                    );
                                                  });
                                                },
                                                child: Icon(
                                                  Iconsax.close_circle_bold,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ],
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
                      if (subCategoriesList.length > 5)
                        Padding(
                          padding: const EdgeInsets.all(5),
                          child: Row(
                            children: [
                              Icon(
                                Iconsax.information_outline,
                                color: Colors.red,
                              ),
                              Text(
                                'حداکثر تعداد دسته بندی قابل انتخاب 5 دسته می‌باشد',
                                style: TextStyle(color: Colors.red),
                              ),
                            ],
                          ),
                        ),
                      SizedBox(height: 5),
                      Row(
                        children: [
                          Text(
                            'توضیحات',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                              height: 2.5,
                            ),
                          ),
                        ],
                      ),
                      TextFormField(
                        controller: descriptionController,
                        maxLength: 500,
                        minLines: 1,
                        maxLines: 3,
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                          hintText:
                              'توضیح مختصر درباره خدمات یا محصولات فروشگاه',
                          hintStyle: TextStyle(
                            color: Colors.black54,
                            letterSpacing: 0,
                            fontSize: 15,
                          ),
                        ),
                        onChanged: (value) {
                          setState(() {});
                        },
                      ),
                    ],
                  ),
                if (activeStep == 1)
                  Column(
                    children: [
                      Row(
                        children: [
                          Text(
                            '۲.اطلاعات تماس :',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 18,
                            ),
                          ),
                        ],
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
                          Text(
                            '*',
                            style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.w500,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                      PopupMenuButton(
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
                                    style: TextStyle(
                                      color: Colors.grey.shade400,
                                    ),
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
                                  setState(() {
                                    provinceCode = province.code;
                                    cityCode = null;
                                    cities = null;
                                  });
                                  cities = await getCity(
                                    context: context,
                                    code: provinceCode!,
                                  );
                                  setState(() {});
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
                          Text(
                            '*',
                            style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.w500,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                      PopupMenuButton(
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
                                    style: TextStyle(
                                      color: Colors.grey.shade400,
                                    ),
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
                                  setState(() {
                                    cityCode = city.code;
                                  });
                                },
                              ),
                          ];
                        },
                      ),
                      Row(
                        children: [
                          Text(
                            'آدرس دقیق فروشگاه',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                              height: 2.5,
                            ),
                          ),
                          Text(
                            '*',
                            style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.w500,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                      TextFormField(
                        controller: addressController,
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(horizontal: 20),
                          filled: true,
                          fillColor: Color(0XFFF0F3F8),
                          hintText: 'آدرس دقیق فروشگاه خود را وارد نمائید',
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          hintStyle: TextStyle(
                            color: Colors.black54,
                            fontSize: 15,
                          ),
                          counterText: '',
                        ),
                        onChanged: (value) {
                          setState(() {});
                        },
                      ),
                      Row(
                        children: [
                          Text(
                            'کد پستی',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                              height: 2.5,
                            ),
                          ),
                        ],
                      ),
                      TextFormField(
                        controller: zipCodeController,
                        maxLength: 10,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly],
                        keyboardType: TextInputType.number,
                        textDirection: TextDirection.ltr,
                        style: TextStyle(letterSpacing: 4, fontSize: 16),
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(horizontal: 20),
                          filled: true,
                          fillColor: Color(0XFFF0F3F8),
                          hintText: 'کد پستی',
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          hintStyle: TextStyle(
                            color: Colors.black54,
                            letterSpacing: 0,
                            fontSize: 15,
                          ),
                          counterText: '',
                        ),
                        onChanged: (value) {
                          setState(() {});
                        },
                      ),
                      Row(
                        children: [
                          Text(
                            'موقعیت مکانی',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                              height: 2.5,
                            ),
                          ),
                          Text(
                            '*',
                            style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.w500,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 250,
                        child: SmoothClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          smoothness: 1,
                          child: FlutterMap(
                            mapController: mapController,
                            options: MapOptions(
                              initialCenter: LatLng(
                                (double.tryParse(
                                      info?.locationOnMapLat ?? '',
                                    ) ??
                                    35.837898),
                                (double.tryParse(
                                      info?.locationOnMapLng ?? '',
                                    ) ??
                                    51.366281),
                              ),
                              initialZoom: info?.locationOnMapLat == null
                                  ? 8
                                  : 17,
                              onLongPress: (tapPosition, langLet) {
                              },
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
                                        setState(() {
                                          locationIsLoading = true;
                                        });
                                        Location location = Location();

                                        bool serviceEnabled;
                                        PermissionStatus permissionGranted;
                                        LocationData locationData;

                                        permissionGranted = await location
                                            .hasPermission();
                                        if (permissionGranted ==
                                            PermissionStatus.denied) {
                                          permissionGranted = await location
                                              .requestPermission();
                                          if (permissionGranted !=
                                              PermissionStatus.granted) {
                                            setState(() {
                                              locationIsLoading = false;
                                            });
                                            return;
                                          }
                                        }

                                        serviceEnabled = await location
                                            .serviceEnabled();
                                        if (!serviceEnabled) {
                                          setState(() {
                                            locationIsLoading = false;
                                          });
                                          return;
                                        }

                                        locationData = await location
                                            .getLocation();

                                        mapController.move(
                                          LatLng(
                                            locationData.latitude!,
                                            locationData.longitude!,
                                          ),
                                          17,
                                        );

                                        setState(() {
                                          locationIsLoading = false;
                                        });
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
                                    CircleAvatar(radius: 3),
                                    SizedBox(height: 36.5),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                if (activeStep == 2)
                  Column(
                    children: [
                      Row(
                        children: [
                          Text(
                            '۳. اطلاعات تماس :',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 18,
                            ),
                          ),
                          Text(
                            ' * ',
                            style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.w500,
                              fontSize: 20,
                            ),
                          ),
                        ],
                      ),
                      if (phones.isNotEmpty)
                        for (Phone phone in phones)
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
                                child: Text(
                                  '${phone.phone}',
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: Theme.of(context).primaryColor,
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  phones.remove(phone);
                                  setState(() {});
                                },
                                child: Icon(
                                  Iconsax.close_circle_bold,
                                  color: Colors.red,
                                ),
                              ),
                            ],
                          ),
                      SizedBox(height: 20),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'عنوان',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(height: 10),
                                TextFormField(
                                  controller: titleController,
                                  maxLength: 30,
                                  inputFormatters: [],
                                  keyboardType: TextInputType.text,
                                  decoration: InputDecoration(
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 20,
                                    ),
                                    filled: true,
                                    fillColor: Color(0XFFF0F3F8),
                                    hintText: 'فروشگاه',
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    hintStyle: TextStyle(
                                      color: Colors.black54,
                                      letterSpacing: 0,
                                      fontSize: 15,
                                    ),
                                    counterText: '',
                                  ),
                                  onChanged: (value) {
                                    if (titleController.text.length > 2 &&
                                        phoneController.text.length == 11 &&
                                        phoneController.text[0] == '0') {
                                      phones.add(
                                        Phone(
                                          code: (phones.length),
                                          title: titleController.text,
                                          phone: phoneController.text,
                                        ),
                                      );
                                      titleController.clear();
                                      phoneController.clear();
                                      FocusScope.of(context).unfocus();
                                    }
                                    setState(() {});
                                  },
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 20),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'شماره تماس',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(height: 10),
                                TextFormField(
                                  controller: phoneController,
                                  maxLength: 11,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly],
                                  keyboardType: TextInputType.phone,                                  textDirection: TextDirection.ltr,
                                  style: TextStyle(fontSize: 16),
                                  decoration: InputDecoration(
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 20,
                                    ),
                                    filled: true,
                                    fillColor: Color(0XFFF0F3F8),
                                    hintText: '09123456789',
                                    hintTextDirection: TextDirection.ltr,
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    hintStyle: TextStyle(
                                      color: Colors.black54,
                                      letterSpacing: 0,
                                      fontSize: 15,
                                    ),
                                    counterText: '',
                                  ),
                                  onChanged: (value) {
                                    if (titleController.text.length > 2 &&
                                        phoneController.text.length == 11 &&
                                        phoneController.text[0] == '0') {
                                      phones.add(
                                        Phone(
                                          code: (phones.length),
                                          title: titleController.text,
                                          phone: phoneController.text,
                                        ),
                                      );
                                      titleController.clear();
                                      phoneController.clear();
                                      FocusScope.of(context).unfocus();
                                    }
                                    setState(() {});
                                  },
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed:
                                (titleController.text.length > 2 &&
                                    phoneController.text.length == 11 &&
                                    phoneController.text[0] == '0')
                                ? () {
                                    phones.add(
                                      Phone(
                                        code: (phones.length),
                                        title: titleController.text,
                                        phone: phoneController.text,
                                      ),
                                    );
                                    titleController.clear();
                                    phoneController.clear();
                                    setState(() {});
                                  }
                                : null,
                            icon: Icon(Iconsax.add_circle_outline),
                          ),
                        ],
                      ),
                    ],
                  ),
                if (activeStep == 3)
                  Column(
                    children: [
                      Row(
                        children: [
                          Text(
                            '۴. تصاویر :',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            'عکس اصلی',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 15,
                              ),
                              height: 250,
                              decoration: ShapeDecoration(
                                color: Color(0XFFF0F3F8),
                                shape: SmoothRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  smoothness: 1,
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'بارگذاری عکس اصلی',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text(
                                    'فایل عکس اصلی خود را بارگذاری کنید',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12,
                                    ),
                                  ),
                                  SizedBox(height: 15),
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () async {
                                        ImagePicker picker = ImagePicker();
                                        mainPhoto = await picker.pickImage(
                                          source: ImageSource.gallery,
                                          requestFullMetadata: true,
                                        );
                                        if (mainPhoto != null) {
                                          Uint8List imageBytes =
                                              await mainPhoto!.readAsBytes();

                                          fileSize =
                                              (imageBytes.lengthInBytes /
                                              1024 /
                                              1024);

                                          ui.Codec codec = await ui
                                              .instantiateImageCodec(
                                                imageBytes,
                                              );
                                          ui.FrameInfo frame = await codec
                                              .getNextFrame();

                                          photoSize = Size(
                                            frame.image.width.toDouble(),
                                            frame.image.height.toDouble(),
                                          );
                                        }
                                        setState(() {});
                                      },
                                      child: DottedBorder(
                                        options: RoundedRectDottedBorderOptions(
                                          radius: const Radius.circular(15),
                                          dashPattern: const [7, 5],
                                          strokeWidth: 2,
                                          color: Colors.black12,
                                          padding: const EdgeInsets.all(20),
                                        ),
                                        child: Center(
                                          child: mainPhoto != null
                                              ? Builder(
                                                  builder: (context) {
                                                    return Row(
                                                      children: [
                                                        SizedBox(width: 5),
                                                        SmoothClipRRect(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                15,
                                                              ),
                                                          smoothness: 1,
                                                          child: Image.file(
                                                            File(
                                                              mainPhoto!.path,
                                                            ),
                                                            height: 110,
                                                            width: 110,
                                                            fit: BoxFit.cover,
                                                          ),
                                                        ),
                                                        SizedBox(width: 15),
                                                        Column(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .end,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text.rich(
                                                              style: TextStyle(
                                                                color: Colors
                                                                    .black54,
                                                              ),
                                                              TextSpan(
                                                                children: [
                                                                  TextSpan(
                                                                    text:
                                                                        'سایز :',
                                                                  ),
                                                                  TextSpan(
                                                                    text:
                                                                        ' ${fileSize.toStringAsFixed(2)} ',
                                                                    style: TextStyle(
                                                                      color: Colors
                                                                          .black,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                    ),
                                                                  ),
                                                                  TextSpan(
                                                                    text:
                                                                        'مگابایت',
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            Text.rich(
                                                              style: TextStyle(
                                                                color: Colors
                                                                    .black54,
                                                              ),
                                                              TextSpan(
                                                                children: [
                                                                  TextSpan(
                                                                    text:
                                                                        'حجم :',
                                                                  ),
                                                                  TextSpan(
                                                                    text:
                                                                        ' ${photoSize.width.floor()} ',
                                                                    style: TextStyle(
                                                                      color: Colors
                                                                          .black,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                    ),
                                                                  ),
                                                                  TextSpan(
                                                                    text: '×',
                                                                  ),
                                                                  TextSpan(
                                                                    text:
                                                                        ' ${photoSize.height.floor()} ',
                                                                    style: TextStyle(
                                                                      color: Colors
                                                                          .black,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              height: 20,
                                                            ),
                                                          ],
                                                        ),
                                                        Spacer(),
                                                        Align(
                                                          alignment:
                                                              Alignment.topLeft,
                                                          child: IconButton(
                                                            onPressed: () {
                                                              setState(() {
                                                                mainPhoto =
                                                                    null;
                                                              });
                                                            },
                                                            icon: Icon(
                                                              Iconsax
                                                                  .close_circle_outline,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    );
                                                  },
                                                )
                                              : Column(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Icon(
                                                      Iconsax.gallery_outline,
                                                    ),
                                                    Text.rich(
                                                      TextSpan(
                                                        children: [
                                                          TextSpan(
                                                            text:
                                                                'برای آپلود عکس اصلی',
                                                            style: TextStyle(
                                                              color: Colors
                                                                  .black54,
                                                            ),
                                                          ),
                                                          TextSpan(
                                                            text: ' کلیک کنید ',
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    Text.rich(
                                                      style: TextStyle(
                                                        color: Colors.black54,
                                                      ),
                                                      TextSpan(
                                                        children: [
                                                          TextSpan(
                                                            text: 'jpg یا png',
                                                          ),
                                                          TextSpan(
                                                            text:
                                                                ' ( حداکثر حجم 2 مگابایت و نسبت 1 × 1 ) ',
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 5),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            'عکس های جانبی',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 15,
                              ),
                              height: 300,
                              decoration: ShapeDecoration(
                                color: Color(0XFFF0F3F8),
                                shape: SmoothRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  smoothness: 1,
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'بارگذاری عکس های جانبی',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text(
                                    'فایل عکس جانبی خود را بارگذاری کنید',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12,
                                    ),
                                  ),
                                  SizedBox(height: 20),
                                  SizedBox(
                                    height: 200,
                                    child: ListView(
                                      scrollDirection: Axis.horizontal,
                                      children: [
                                        for (int i = 0; i < photos.length; i++)
                                          Stack(
                                            children: [
                                              Container(
                                                margin: EdgeInsets.only(
                                                  left: 10,
                                                ),
                                                height: double.infinity,
                                                width: 130,
                                                decoration: ShapeDecoration(
                                                  shape: SmoothRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          12,
                                                        ),
                                                    smoothness: 1,
                                                  ),
                                                  color: Colors.amber,
                                                ),
                                                child: SmoothClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  smoothness: 1,
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          15,
                                                        ),
                                                    child: Image.file(
                                                      File(photos[i].path),
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              Positioned(
                                                top: 0,
                                                left: 10,
                                                child: IconButton(
                                                  onPressed: () {
                                                    photos.removeAt(i);
                                                    setState(() {});
                                                  },
                                                  icon: Icon(
                                                    Iconsax
                                                        .close_circle_outline,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        SizedBox(
                                          width: 130,
                                          child: GestureDetector(
                                            onTap: () async {
                                              ImagePicker picker =
                                                  ImagePicker();
                                              XFile? file = await picker
                                                  .pickImage(
                                                    source: ImageSource.gallery,
                                                    requestFullMetadata: true,
                                                  );
                                              if (file != null) {
                                                photos.add(file);
                                                Uint8List imageBytes =
                                                    await file.readAsBytes();

                                                fileSize =
                                                    (imageBytes.lengthInBytes /
                                                    1024 /
                                                    1024);
                                              }
                                              setState(() {});
                                            },
                                            child: DottedBorder(
                                              options: RoundedRectDottedBorderOptions(
                                                radius: const Radius.circular(15),
                                                dashPattern: const [7, 5],
                                                strokeWidth: 2,
                                                color: Colors.black12,
                                                padding: const EdgeInsets.all(20),
                                              ),
                                              child: Center(
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Icon(
                                                      Iconsax
                                                          .add_circle_outline,
                                                    ),
                                                    Text.rich(
                                                      textAlign:
                                                          TextAlign.center,
                                                      TextSpan(
                                                        children: [
                                                          TextSpan(
                                                            text:
                                                                'افزودن عکس جانبی',
                                                            style: TextStyle(
                                                              color: Colors
                                                                  .black54,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    Text.rich(
                                                      textAlign:
                                                          TextAlign.center,
                                                      style: TextStyle(
                                                        color: Colors.black54,
                                                      ),
                                                      TextSpan(
                                                        children: [
                                                          TextSpan(
                                                            text: 'jpg یا png',
                                                          ),
                                                          TextSpan(
                                                            text:
                                                                ' ( نسبت 2 × 1 ) ',
                                                          ),
                                                        ],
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
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                    ],
                  ),
                if (activeStep == 4)
                  Column(
                    children: [
                      Row(
                        children: [
                          Text(
                            '۵. بررسی نهایی :',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Wrap(
                                  alignment: WrapAlignment.start,
                                  children: [
                                    Icon(
                                      nameController.text.length >= 2
                                          ? Iconsax.tick_circle_bold
                                          : Iconsax.close_circle_bold,
                                      color: nameController.text.length >= 2
                                          ? Theme.of(context).primaryColor
                                          : Colors.red,
                                      size: 20,
                                    ),
                                    SizedBox(width: 3),
                                    Text(
                                      'نام فروشگاه :',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(width: 3),
                                    Text(
                                      nameController.text.length >= 2 ? nameController.text : 'تکمیل نشده است',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: nameController.text.length >= 2
                                            ? null
                                            : Colors.red,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10),
                                Wrap(
                                  alignment: WrapAlignment.start,
                                  children: [
                                    Icon(
                                      subCategoriesList.isNotEmpty
                                          ? Iconsax.tick_circle_bold
                                          : Iconsax.close_circle_bold,
                                      color: subCategoriesList.isNotEmpty
                                          ? Theme.of(context).primaryColor
                                          : Colors.red,
                                      size: 20,
                                    ),
                                    SizedBox(width: 3),
                                    Text(
                                      'دسته بندی ها :',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(width: 3),
                                    Text(
                                      subCategoriesList.isNotEmpty ? subCategoriesList.map((subCat) => subCat.name).join(' ، ') : 'انتخاب نشده است',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: subCategoriesList.isNotEmpty
                                            ? null
                                            : Colors.red,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10),
                                Wrap(
                                  alignment: WrapAlignment.start,
                                  children: [
                                    Icon(
                                      Iconsax.tick_circle_bold,
                                      color: Theme.of(context).primaryColor,
                                      size: 20,
                                    ),
                                    SizedBox(width: 3),
                                    Text(
                                      'توضیحات فروشگاه :',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(width: 3),
                                    Text(
                                      descriptionController.text.isNotEmpty ? descriptionController.text : 'بدون توضیحات',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color:
                                            descriptionController
                                                .text
                                                .isNotEmpty
                                            ? null
                                            : Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10),
                                Wrap(
                                  alignment: WrapAlignment.start,
                                  children: [
                                    Icon(
                                      provinceCode != null
                                          ? Iconsax.tick_circle_bold
                                          : Iconsax.close_circle_bold,
                                      color: provinceCode != null
                                          ? Theme.of(context).primaryColor
                                          : Colors.red,
                                      size: 20,
                                    ),
                                    SizedBox(width: 3),
                                    Text(
                                      'استان :',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(width: 3),
                                    Text(
                                      '${provinceCode != null ? provinces!.firstWhere((province) => province.code == provinceCode).name : 'انتخاب نشده است'}',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: provinceCode != null
                                            ? null
                                            : Colors.red,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10),
                                Wrap(
                                  alignment: WrapAlignment.start,
                                  children: [
                                    Icon(
                                      cityCode != null
                                          ? Iconsax.tick_circle_bold
                                          : Iconsax.close_circle_bold,
                                      color: cityCode != null
                                          ? Theme.of(context).primaryColor
                                          : Colors.red,
                                      size: 20,
                                    ),
                                    SizedBox(width: 3),
                                    Text(
                                      'شهر :',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(width: 3),
                                    Text(
                                      '${cityCode != null ? cities!.firstWhere((city) => city.code == cityCode).name : 'انتخاب نشده است'}',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: cityCode != null
                                            ? null
                                            : Colors.red,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10),
                                Wrap(
                                  alignment: WrapAlignment.start,
                                  children: [
                                    Icon(
                                      addressController.text.length >= 5
                                          ? Iconsax.tick_circle_bold
                                          : Iconsax.close_circle_bold,
                                      color: addressController.text.length >= 5
                                          ? Theme.of(context).primaryColor
                                          : Colors.red,
                                      size: 20,
                                    ),
                                    SizedBox(width: 3),
                                    Text(
                                      'آدرس :',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(width: 3),
                                    Text(
                                      addressController.text.length >= 5 ? addressController.text : 'تکمیل نشده است',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color:
                                            addressController.text.length >= 5
                                            ? null
                                            : Colors.red,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10),
                                Wrap(
                                  alignment: WrapAlignment.start,
                                  children: [
                                    Icon(
                                      zipCodeController.text.length == 10 ||
                                              zipCodeController.text.isEmpty
                                          ? Iconsax.tick_circle_bold
                                          : Iconsax.close_circle_bold,
                                      color:
                                          zipCodeController.text.length == 10 ||
                                              zipCodeController.text.isEmpty
                                          ? Theme.of(context).primaryColor
                                          : Colors.red,
                                      size: 20,
                                    ),
                                    SizedBox(width: 3),
                                    Text(
                                      'کد پستی :',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(width: 3),
                                    Text(
                                      zipCodeController.text.length == 10
                                          ? zipCodeController.text
                                          : zipCodeController.text.isEmpty
                                          ? 'بدون کد پستی'
                                          : 'ناقص وارد شده است',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color:
                                            zipCodeController.text.length == 10
                                            ? null
                                            : zipCodeController.text.isEmpty
                                            ? Colors.grey
                                            : Colors.red,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10),
                                Wrap(
                                  alignment: WrapAlignment.start,
                                  children: [
                                    Icon(
                                      Iconsax.tick_circle_bold,
                                      color: Theme.of(context).primaryColor,
                                      size: 20,
                                    ),
                                    SizedBox(width: 3),
                                    Text(
                                      'موقعیت مکانی :',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(width: 3),
                                    GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          activeStep = 1;
                                        });
                                      },
                                      child: Text(
                                        ' مشاهده موقعیت ',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: Theme.of(context).primaryColor,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10),
                                Wrap(
                                  alignment: WrapAlignment.start,
                                  children: [
                                    Icon(
                                      phones.isNotEmpty
                                          ? Iconsax.tick_circle_bold
                                          : Iconsax.close_circle_bold,
                                      color: phones.isNotEmpty
                                          ? Theme.of(context).primaryColor
                                          : Colors.red,
                                      size: 20,
                                    ),
                                    SizedBox(width: 3),
                                    Text(
                                      'شماره تماس :',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(width: 3),
                                    Text(
                                      phones.isNotEmpty ? phones.map((phone) => '${phone.code! + 1}- ${phone.title} : ${phone.phone}').join('  *  ') : 'تکمیل نشده است',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: phones.isNotEmpty
                                            ? null
                                            : Colors.red,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10),
                                Wrap(
                                  alignment: WrapAlignment.start,
                                  children: [
                                    Icon(
                                      Iconsax.tick_circle_bold,
                                      color: Theme.of(context).primaryColor,
                                      size: 20,
                                    ),
                                    SizedBox(width: 3),
                                    Text(
                                      'عکس اصلی :',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(width: 3),
                                    Text(
                                      mainPhoto != null ? 'انتخاب شده' : 'بدون عکس',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: mainPhoto != null
                                            ? null
                                            : Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10),
                                Wrap(
                                  alignment: WrapAlignment.start,
                                  children: [
                                    Icon(
                                      Iconsax.tick_circle_bold,
                                      color: Theme.of(context).primaryColor,
                                      size: 20,
                                    ),
                                    SizedBox(width: 3),
                                    Text(
                                      'عکس جانبی :',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(width: 3),
                                    Text(
                                      photos.isNotEmpty ? ' شامل ${photos.length} مورد ' : 'بدون عکس',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: photos.isNotEmpty
                                            ? null
                                            : Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                SizedBox(height: 20),
                Row(
                  children: [
                    if (activeStep != 0)
                      GestureDetector(
                        onTap: () {
                          if (activeStep > 0) {
                            setState(() {
                              activeStep--;
                            });
                          }
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          height: 35,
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
                          child: Center(
                            child: Text(
                              'قبلی',
                              style: TextStyle(
                                color: Theme.of(context).primaryColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    Spacer(),
                    GestureDetector(
                      onTap: activeStep == 4
                          ? isActiveSendForm
                                ? args == null
                                      ? () async {
                                          List<XFile> images = [];
                                          if(mainPhoto !=null) {
                                            images.add(mainPhoto!);
                                          }
                                          if(phones.isNotEmpty) {
                                            images.addAll(photos);
                                          }

                                          List phoneList = [];
                                          for (Phone phone in phones) {
                                            phoneList.add(phone.toJson());
                                          }

                                          List<int> subCategoryCodes = [];
                                          for (SubCategory subCat
                                              in subCategoriesList) {
                                            subCategoryCodes.add(subCat.code!);
                                          }


                                          bool state = await addShop(
                                            context: context,
                                            name: nameController.text,
                                            province: provinceCode!,
                                            city: cityCode!,
                                            locationLAT: mapController
                                                .camera
                                                .center
                                                .latitude,
                                            locationLNG: mapController
                                                .camera
                                                .center
                                                .longitude,
                                            zipCode:zipCodeController.text ,
                                            description: descriptionController.text,
                                            address: addressController.text,
                                            phone: phoneList,
                                            images: images ,
                                            subCategory: subCategoryCodes,
                                          );

                                          if (state) {
                                            showCustomToast(
                                              context: context,
                                              text: 'فروشگاه با موفقیت ثبت شد',
                                              backgroundColor:
                                                  Colors.lightGreen,
                                              iconSize: 30,
                                            );
                                            Navigator.pop(context);
                                          } else {
                                            showCustomToast(
                                              context: context,
                                              text:
                                                  'خطا در ثبت فروشگاه رخ داده است',
                                              backgroundColor: Colors.red,
                                              iconSize: 30,
                                              icon: Iconsax.close_circle_bold,
                                            );
                                          }
                                          setState(() {});
                                        }
                                      : () async {
                                          List<XFile> images = [];
                                          if(mainPhoto !=null) {
                                            images.add(mainPhoto!);
                                          }
                                          if(phones.isNotEmpty) {
                                            images.addAll(photos);
                                          }

                                          List phoneList = [];
                                          for (Phone phone in phones) {
                                            phoneList.add(phone.toJson());
                                          }

                                          List<int> subCategoryCodes = [];
                                          for (SubCategory subCat
                                              in subCategoriesList) {
                                            subCategoryCodes.add(subCat.code!);
                                          }

                                          bool state = await editShop(
                                            context: context,
                                            code: args!.code!,
                                            name: nameController.text,
                                            province: provinceCode!,
                                            city: cityCode!,
                                            locationLAT: mapController
                                                .camera
                                                .center
                                                .latitude,
                                            locationLNG: mapController
                                                .camera
                                                .center
                                                .longitude,
                                            zipCode: zipCodeController.text,
                                            description:
                                                descriptionController.text,
                                            address: addressController.text,
                                            phone: phoneList,
                                            images: images,
                                            subCategory: subCategoryCodes,
                                          );

                                          if (state) {
                                            Navigator.pop(context);
                                            Navigator.pop(context);
                                            showCustomToast(
                                              context: context,
                                              text:
                                                  'فروشگاه با موفقیت ویرایش شد',
                                              backgroundColor:
                                                  Colors.lightGreen,
                                              iconSize: 30,
                                            );
                                          } else {
                                            showCustomToast(
                                              context: context,
                                              text:
                                                  'خطا در ویرایش فروشگاه رخ داده است',
                                              backgroundColor: Colors.red,
                                              iconSize: 30,
                                              icon: Iconsax.close_circle_bold,
                                            );
                                          }
                                          setState(() {});
                                        }
                                : null
                          : () {
                              setState(() {
                                activeStep++;
                                isActiveSendForm =
                                    nameController.text.length >= 2 &&
                                    subCategoriesList.isNotEmpty &&
                                    provinceCode != null &&
                                    cityCode != null &&
                                    addressController.text.length >= 5 &&
                                    (zipCodeController.text.length == 10 || zipCodeController.text.isEmpty) &&
                                    phones.isNotEmpty ;
                              });
                            },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        height: 35,
                        decoration: ShapeDecoration(
                          color: activeStep == 4 && !isActiveSendForm
                              ? Colors.grey.shade400
                              : Theme.of(context).primaryColor,
                          shape: SmoothRectangleBorder(
                            side: BorderSide(
                              width: 1,
                              color: activeStep == 4 && !isActiveSendForm
                                  ? Colors.grey.shade400
                                  : Theme.of(context).primaryColor,
                            ),
                            borderRadius: BorderRadius.circular(8),
                            smoothness: 1,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            activeStep == 4
                                ? args == null
                                      ? 'ثبت فروشگاه'
                                      : 'ویرایش فروشگاه'
                                : 'بعدی',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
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
      ),
    );
  }
}

// top: size.height * 0.058,
// left: size.width * 0.042,
