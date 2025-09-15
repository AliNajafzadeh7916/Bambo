import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import '../../../Data/Models/banner_slide.dart';
import '../../../Data/Models/category.dart';
import '../../../Data/Models/comment/answer/answer.dart';
import '../../../Data/Models/comment/comment.dart';
import '../../../Data/Models/device.dart';
import '../../../Data/Models/faq.dart';
import '../../../Data/Models/product_info/product_info.dart';
import '../../../Data/Models/province.dart';
import '../../../Data/Models/shop_data/shop_data.dart';
import '../../../Data/Models/shop_data_info/shop_data_info.dart';
import '../../../Data/Models/shop_info/shop_info.dart';
import '../../../Data/Models/user/session.dart';
import '../SharedPreferences/shared_preferences.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../../../Data/Api/api.dart';
import '../../../Data/App/dynamic_data.dart';
import '../../../Data/Models/app.dart';
import '../../../Data/Models/brand_info.dart';
import '../../../Data/Models/city.dart';
import '../../../Data/Models/info_project.dart';
import '../../../Data/Models/invite.dart';
import '../../../Data/Models/notif.dart';
import '../../../Data/Models/product/product.dart';
import '../../../Data/Models/shop/shop.dart';
import '../../../Data/Models/sub_category.dart';
import '../../../Data/Models/shop_data_info/phone.dart';
import '../../../Data/Models/social_media/social_media.dart';
import '../../../Data/Models/user/user.dart';
import '../../../Presentation/Screens/update.dart';
import './status_handler.dart';

Future getAddressFromLatLong({
  required context,
  required double locationLAT,
  required double locationLNG,
}) async {
  try {
    Response response = await Api().getAddressFromLatLong(
      locationLAT: locationLAT,
      locationLNG: locationLNG,
    );

    await statusHandler(context, response);

    print(response);
    if (response.data['status'] == 'OK') {
      return {
        'Province': response.data['state'].toString().substring(6),
        'City': response.data['city'].toString(),
      };
    }
  } on DioException catch (e) {
    print(e);
  } catch (e) {
    print(e);
    return false;
  }
}

Future checkSession({required context, required Session session}) async {
  try {
    Response response = await Api().checkSession(session: session.session!);

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {
      userData = User.fromMap(response.data['User']);
      return true;
    } else {
      return false;
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
    print(e);
  } catch (e) {
    print(e);
    return false;
  }
}

Future sendVerifyCode({required context, required String phone}) async {
  try {
    Response response = await Api().sendVerifyCode(phone: phone);

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {
      return true;
    } else if (response.data['Status'] == 402) {
      return true;
    } else {
      return false;
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {
    print(e);
    return false;
  }
}

Future checkVerifyCode({
  required context,
  required String phone,
  required String code,
  required String deviceModel,
}) async {
  try {
    Response response = await Api().checkVerifyCode(
      phone: phone,
      code: code,
      deviceModel: deviceModel,
    );

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {
      userData = User.fromMap(response.data['User']);
      saveSession(session: userData.session!);
      return true;
    } else if (response.data['Status'] == 201) {
      return null;
    } else {
      return false;
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future login({
  required context,
  required String phrase,
  required String password,
  required String deviceModel,
}) async {
  try {
    Response response = await Api().login(
      phrase: phrase,
      password: password,
      deviceModel: deviceModel,
    );

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {
      userData = User.fromMap(response.data['User']);
      await saveSession(session: userData.session!);
      return true;
    } else if (response.data['Status'] == 401) {
      return false;
    } else if (response.data['Status'] == 403) {
      return null;
    } else {
      return false;
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future signup({
  required context,
  required String phone,
  required String name,
  required String family,
  required int character,
  required String deviceModel,
  required String? inviteBy,
}) async {
  try {
    Response response = await Api().signup(
      phone: phone,
      name: name,
      family: family,
      character: character,
      deviceModel: deviceModel,
      inviteBy: inviteBy,
    );

    print(response);

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {
      userData = User.fromMap(response.data['User']);
      await saveSession(session: userData.session!);
      return true;
    } else {
      return false;
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future getSlider({required context}) async {
  try {
    Response response = await Api().getSlider();

    await statusHandler(context, response);

    List<BannerSlide> slides = [];

    print(response);

    if (response.data['Status'] == 200) {
      response.data['Slider'].forEach((slide) {
        slides.add(BannerSlide.fromMap(slide));
      });
    }

    return slides;
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future getMiniSlider({required context}) async {
  try {
    Response response = await Api().getMiniSlider();

    await statusHandler(context, response);

    List<BannerSlide> slides = [];

    print(response);

    if (response.data['Status'] == 200) {
      response.data['MiniSlider'].forEach((slide) {
        slides.add(BannerSlide.fromMap(slide));
      });
    }

    return slides;
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future checkVersionApp({required context, required String appVersion}) async {
  try {
    Response response = await Api().checkVersionApp(appVersion: appVersion);

    print(response);
    if (response.data['Status'] == 200) {
      currentAppData = AppData.fromMap(response.data['CurrentVersion']);
    }
    if (response.data['Status'] == 201 || response.data['Status'] == 401) {
      updateAppData = AppData.fromMap(response.data['App']);
      currentAppData = response.data['CurrentVersion'] != null
          ? AppData.fromMap(response.data['CurrentVersion'])
          : null;
      await updateSheet(
        context: context,
        updateData: updateAppData!,
        currentData: currentAppData,
      );
    } else {
      return null;
    }
  } on DioException catch (e) {
    print(e);
    await apiStatusHandler(context, e.response!);
  } catch (e) {
    print(e);
  }
}

Future getAppInfo({required context}) async {
  try {
    PackageInfo appInfo = await PackageInfo.fromPlatform();

    Response response = await Api().getAppInfo(appVersion: appInfo.version);

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {}
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future getDevices({required context}) async {
  try {
    Response response = await Api().getDevices();

    await statusHandler(context, response);

    print(response);

    List<Device> devices = [];

    if (response.data['Status'] == 200) {
      response.data['Devices'].forEach((device) {
        devices.add(Device.fromMap(device));
      });
    }
    return devices;
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future terminateDevice({required context, required int code}) async {
  try {
    Response response = await Api().terminateDevice(code: code);

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {
      return true;
    } else {
      return false;
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {
    return false;
  }
}

Future logout({required context}) async {
  try {
    Response response = await Api().logout();

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {
      return true;
    } else {
      return false;
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {
    return false;
  }
}

Future getCategory({required context}) async {
  try {
    Response response = await Api().getCategory();

    await statusHandler(context, response);

    List<Category> subCategories = [];

    print(response);

    if (response.data['Status'] == 200) {
      response.data['Category'].forEach((category) {
        subCategories.add(Category.fromMap(category));
      });
    }

    return subCategories;
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future getInfoHome({required context, required int? city}) async {
  try {
    Response response = await Api().getInfoHome(city: city);

    await statusHandler(context, response);

    List<Shop> topShops = [];
    List<Shop> suggestShop = [];

    print(response);

    if (response.data['Status'] == 200) {
      if (response.data['TopShops'] != null) {
        response.data['TopShops'].forEach((shop) {
          topShops.add(Shop.fromMap(shop));
        });
      }
      if (response.data['SuggestShop'] != null) {
        response.data['SuggestShop'].forEach((shop) {
          suggestShop.add(Shop.fromMap(shop));
        });
      }
    }

    return [topShops, suggestShop];
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {
    print(e);
  }
}

Future getProvince({required context}) async {
  try {
    Response response = await Api().getProvince();

    await statusHandler(context, response);

    print(response);

    List<Province> provinces = [];

    if (response.data['Status'] == 200) {
      response.data['Province'].forEach((province) {
        provinces.add(Province.fromMap(province));
      });
    }
    return provinces;
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future getCity({required context, required int code}) async {
  try {
    Response response = await Api().getCity(code: code);

    await statusHandler(context, response);

    print(response);

    List<City> cities = [];

    if (response.data['Status'] == 200) {
      response.data['City'].forEach((city) {
        cities.add(City.fromMap(city));
      });
    }
    return cities;
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future getShopInfo({required context, required int code}) async {
  try {
    Response response = await Api().getShopInfo(code: code);

    await statusHandler(context, response);

    print(response);

    ShopInfo shop;

    if (response.data['Status'] == 200) {
      shop = ShopInfo.fromMap(response.data['Shop']);
      shop.nComment = response.data['nComment'];
      shop.rate1 = response.data['Rate1'];
      shop.rate2 = response.data['Rate2'];
      shop.rate3 = response.data['Rate3'];
      shop.rate4 = response.data['Rate4'];
      shop.rate5 = response.data['Rate5'];

      return shop;
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {
    print(e);
  }
}

Future getShopList({
  required context,
  required String? phrase,
  required int? province,
  required int? city,
  required int? user,
}) async {
  try {
    Response response = await Api().getShopList(
      phrase: phrase,
      province: province,
      city: city,
      user: user,
    );

    await statusHandler(context, response);

    print(response);

    List<Shop> shops = [];

    if (response.data['Status'] == 200) {
      response.data['Shop'].forEach((shop) {
        shops.add(Shop.fromMap(shop));
      });

      return shops;
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future addCommentToShop({
  required context,
  required int code,
  required int param1,
  required int param2,
  required int param3,
  required int param4,
  required int param5,
  required String? content,
}) async {
  try {
    Response response = await Api().addCommentToShop(
      code: code,
      param1: param1,
      param2: param2,
      param3: param3,
      param4: param4,
      param5: param5,
      content: content,
    );

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {
      return true;
    } else {
      return false;
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
    return false;
  } catch (e) {
    return false;
  }
}

Future getCommentOfShopList({
  required context,
  required int code,
  required int from,
  required int to,
}) async {
  try {
    Response response = await Api().getCommentOfShopList(
      code: code,
      from: from,
      to: to,
    );

    await statusHandler(context, response);

    print(response);

    List<Comment> comments = [];

    if (response.data['Status'] == 200) {
      response.data['Comment'].forEach((comment) {
        comments.add(Comment.fromMap(comment));
      });
    }
    return comments;
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future getCommentOfShopInfo({required context, required int code}) async {
  try {
    Response response = await Api().getCommentOfShopInfo(code: code);

    await statusHandler(context, response);

    print(response);

    List<Answer> answers = [];

    if (response.data['Status'] == 200) {
      response.data['Comment']['Answer'].forEach((answer) {
        answers.add(Answer.fromMap(answer));
      });
    }

    return answers;
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future replyCommentOfShop({
  required context,
  required int code,
  required String content,
}) async {
  try {
    Response response = await Api().replyCommentOfShop(
      code: code,
      content: content,
    );

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {
      return true;
    } else {
      return false;
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future likeCommentOfShop({required context, required int code}) async {
  try {
    Response response = await Api().likeCommentOfShop(code: code);

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {
      return Comment.fromMap(response.data['Comment']);
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future disLikeCommentOfShop({required context, required int code}) async {
  try {
    Response response = await Api().disLikeCommentOfShop(code: code);

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {
      return Comment.fromMap(response.data['Comment']);
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future addCommentToProduct({
  required context,
  required int code,
  required int param1,
  required int param2,
  required int param3,
  required int param4,
  required int param5,
  required String content,
}) async {
  try {
    Response response = await Api().addCommentToProduct(
      code: code,
      param1: param1,
      param2: param2,
      param3: param3,
      param4: param4,
      param5: param5,
      content: content,
    );

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {
      return true;
    } else {
      return false;
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {
    return false;
  }
}

Future getCommentOfProductList({
  required context,
  required int code,
  required int from,
  required int to,
}) async {
  try {
    Response response = await Api().getCommentOfProductList(
      code: code,
      from: from,
      to: to,
    );

    await statusHandler(context, response);

    print(response);

    List<Comment> comments = [];

    if (response.data['Status'] == 200) {
      response.data['Comment'].forEach((comment) {
        comments.add(Comment.fromMap(comment));
      });
    }
    return comments;
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future getCommentOfProductInfo({required context, required int code}) async {
  try {
    Response response = await Api().getCommentOfProductInfo(code: code);

    await statusHandler(context, response);

    print(response);

    List<Answer> answers = [];

    if (response.data['Status'] == 200) {
      response.data['Comment']['Answer'].forEach((answer) {
        answers.add(Answer.fromMap(answer));
      });
    }

    return answers;
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future replyCommentOfProduct({
  required context,
  required int code,
  required String content,
}) async {
  try {
    Response response = await Api().replyCommentOfProduct(
      code: code,
      content: content,
    );

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {
      return true;
    } else {
      return false;
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future likeCommentOfProduct({required context, required int code}) async {
  try {
    Response response = await Api().likeCommentOfProduct(code: code);

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {
      return Comment.fromMap(response.data['Comment']);
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future disLikeCommentOfProduct({required context, required int code}) async {
  try {
    Response response = await Api().disLikeCommentOfProduct(code: code);

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {
      return Comment.fromMap(response.data['Comment']);
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future editProfile({
  required context,
  required String? name,
  required String? family,
  required String? email,
  required String? username,
  required XFile? profile,
}) async {
  try {
    Response response = await Api().editProfile(
      name: name,
      family: family,
      username: username,
      email: email,
      profile: profile,
    );

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {
      userData = User.fromMap(response.data['User']);
      if (userData.profile != null) {
        userData.profile = '${userData.profile}?${DateTime.now().millisecond}';
      }
      return true;
    } else {
      return false;
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {
    return false;
  }
}

Future checkEmail({required context, required String email}) async {
  try {
    Response response = await Api().checkEmail(email: email);

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {
      return true;
    } else {
      return false;
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {
    return false;
  }
}

Future checkUsername({required context, required String username}) async {
  try {
    Response response = await Api().checkUsername(username: username);

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {
      return true;
    } else {
      return false;
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {
    return false;
  }
}

Future getShopUserList({required context, required int? status}) async {
  try {
    Response response = await Api().getShopUserList(status: status);

    await statusHandler(context, response);

    print(response);

    List<ShopData> shops = [];

    if (response.data['Status'] == 200) {
      response.data['Shop'].forEach((shop) {
        shops.add(ShopData.fromMap(shop));
      });
    }

    return shops;
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future getFullShopInfo({required context, required int code}) async {
  try {
    Response response = await Api().getFullShopInfo(code: code);

    await statusHandler(context, response);

    print(response);

    ShopDataInfo shop;

    if (response.data['Status'] == 200) {
      shop = ShopDataInfo.fromMap(response.data['Shop']);
      shop.nComment = response.data['nComment'];
      shop.rate1 = response.data['Rate1'] as int?;
      shop.rate2 = response.data['Rate2'] as int?;
      shop.rate3 = response.data['Rate3'] as int?;
      shop.rate4 = response.data['Rate4'] as int?;
      shop.rate5 = response.data['Rate5'] as int?;

      return shop;
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {
    print(e);
  }
}

Future getAllSubCat({required context}) async {
  try {
    Response response = await Api().getAllSubCat();

    await statusHandler(context, response);

    print(response);

    List<SubCategory> subCategories = [];

    if (response.data['Status'] == 200) {
      response.data['SubCategory'].forEach((subCategory) {
        subCategories.add(SubCategory.fromMap(subCategory));
      });
    }
    return subCategories;
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future addShop({
  required context,
  required String name,
  required int province,
  required int city,
  required double locationLAT,
  required double locationLNG,
  required String? zipCode,
  required String? description,
  required String address,
  required List phone,
  required List<XFile>? images,
  required List<int> subCategory,
}) async {
  try {
    Response response = await Api().addShop(
      name: name,
      province: province,
      city: city,
      locationLAT: locationLAT,
      locationLNG: locationLNG,
      zipCode: zipCode,
      description: description,
      address: address,
      phone: phone,
      images: images,
      subCategory: subCategory,
    );

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {
      return true;
    } else {
      return false;
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future editShop({
  required context,
  required int code,
  required String? name,
  required int? province,
  required int? city,
  required double? locationLAT,
  required double? locationLNG,
  required String? zipCode,
  required String? description,
  required String? address,
  required List? phone,
  required List<XFile>? images,
  required List<int>? subCategory,
}) async {
  try {
    Response response = await Api().editShop(
      code: code,
      name: name,
      province: province,
      city: city,
      locationLAT: locationLAT,
      locationLNG: locationLNG,
      zipCode: zipCode,
      description: description,
      address: address,
      phone: phone,
      images: images,
      subCategory: subCategory,
    );

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {
      return true;
    } else {
      return false;
    }
  } on DioException catch (e) {
    print(e);
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future getProductList({
  required context,
  required int from,
  required int to,
  required String? phrase,
  required int? representative,
  required int? brandCode,
  required List<int>? subCategory,
}) async {
  try {
    Response response = await Api().getProductList(
      from: from,
      to: to,
      phrase: phrase,
      representative: representative,
      brandCode: brandCode,
      subCategory: subCategory,
    );

    await statusHandler(context, response);

    print(response);

    List<Product> products = [];

    if (response.data['Status'] == 200) {
      response.data['Product'].forEach((product) {
        products.add(Product.fromMap(product));
      });
    }
    return products;
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future getProductInfo({required context, required int code}) async {
  try {
    Response response = await Api().getProductInfo(code: code);

    await statusHandler(context, response);

    print(response);

    ProductInfo product;

    if (response.data['Status'] == 200) {
      product = ProductInfo.fromMap(response.data['Product']);
      product.nComment = response.data['nComment'];
      product.rate1 = response.data['Rate1'];
      product.rate2 = response.data['Rate2'];
      product.rate3 = response.data['Rate3'];
      product.rate4 = response.data['Rate4'];
      product.rate5 = response.data['Rate5'];

      return product;
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {
    print(e);
  }
}

Future getBrandList({required context}) async {
  try {
    Response response = await Api().getBrandList();

    await statusHandler(context, response);

    print(response);

    List<BrandInfo>? brands = [];

    if (response.data['Status'] == 200) {
      response.data['Brand'].forEach((brand) {
        brands.add(BrandInfo.fromMap(brand));
      });
    }
    return brands;
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {
    print(e);
  }
}

Future getSuggestSearchScreen({required context}) async {
  try {
    Response response = await Api().getSuggestSearchScreen();

    await statusHandler(context, response);

    print(response);

    List<Shop>? shops = [];
    List<Product>? products = [];
    List<BrandInfo>? brands = [];

    if (response.data['Status'] == 200) {
      (response.data['Shop'] ?? []).forEach((shop) {
        shops.add(Shop.fromMap(shop));
      });
      (response.data['Product'] ?? []).forEach((product) {
        products.add(Product.fromMap(product));
      });
      (response.data['Brand'] ?? []).forEach((brand) {
        brands.add(BrandInfo.fromMap(brand));
      });
    }
    return [shops, products, brands];
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {
    print(e);
  }
}

Future searchInSPB({required context, required String phrase}) async {
  try {
    Response response = await Api().searchInSPB(phrase: phrase);

    await statusHandler(context, response);

    print(response);

    List<Shop>? shops = [];
    List<Product>? products = [];
    List<BrandInfo>? brands = [];

    if (response.data['Status'] == 200) {
      (response.data['Shop'] ?? []).forEach((shop) {
        shops.add(Shop.fromMap(shop));
      });
      (response.data['Product'] ?? []).forEach((product) {
        products.add(Product.fromMap(product));
      });
      (response.data['Brand'] ?? []).forEach((brand) {
        brands.add(BrandInfo.fromMap(brand));
      });
    }
    return [shops, products, brands];
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {
    print(e);
  }
}

Future getInviteList({required context}) async {
  try {
    Response response = await Api().getInviteList();

    await statusHandler(context, response);

    List<Invite> inviteList = [];

    print(response);

    if (response.data['Status'] == 200) {
      (response.data['InviteList'] ?? []).forEach((invite) {
        inviteList.add(Invite.fromMap(invite));
      });
    }

    return inviteList;
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future getFAQ({required context}) async {
  try {
    Response response = await Api().getFAQ();

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {
      (response.data['FAQ'] ?? []).forEach((faq) {
        faqList.add(Faq.fromMap(faq));
      });
    }

    return faqList;
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future changePassword({
  required context,
  required String? currentPassword,
  required String newPassword,
  required String retypeNewPassword,
}) async {
  try {
    Response response = await Api().changePassword(
      currentPassword: currentPassword,
      newPassword: newPassword,
      retypeNewPassword: retypeNewPassword,
    );

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {
      userData = User.fromMap(response.data['User']);
      await saveSession(session: userData.session!);
      return true;
    } else {
      return false;
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future getInfoProject({required context}) async {
  try {
    Response response = await Api().getInfoProject();

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {
      infoProject = InfoProject.fromMap(response.data['InfoProject']);
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future getSocialMediaList({required context}) async {
  try {
    Response response = await Api().getSocialMediaList();

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {
      (response.data['SocialMedia'] ?? []).forEach((socialMedia) {
        socialMediaList.add(SocialMedia.fromMap(socialMedia));
      });
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future getPhoneOfProject({required context}) async {
  try {
    Response response = await Api().getPhoneOfProject();

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {
      (response.data['Phone'] ?? []).forEach((phone) {
        supportPhoneList.add(Phone.fromMap(phone));
      });
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future getNotifList({
  required context,
  required int from,
  required int to,
}) async {
  try {
    Response response = await Api().getNotifList(from: from, to: to);

    await statusHandler(context, response);

    List<Notif> notifList = [];

    print(response);

    if (response.data['Status'] == 200) {
      (response.data['Notification'] ?? []).forEach((notif) {
        notifList.add(Notif.fromMap(notif));
      });
    }

    return notifList;
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future setReadUnReadNotif({required context, required int code}) async {
  try {
    Response response = await Api().setReadUnReadNotif(code: code);

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {
      return true;
    } else {
      return false;
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future setReadAllNotif({required context}) async {
  try {
    Response response = await Api().setReadAllNotif();

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {
      return true;
    } else {
      return false;
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future sendCodeForChangePhone({required context, required String phone}) async {
  try {
    Response response = await Api().sendCodeForChangePhone(phone: phone);

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {
      return true;
    } else if (response.data['Status'] == 402) {
      return true;
    } else if (response.data['Status'] == 404) {
      return false;
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}

Future checkCodeForChangePhone({
  required context,
  required String phone,
  required String code,
}) async {
  try {
    Response response = await Api().checkCodeForChangePhone(
      phone: phone,
      code: code,
    );

    await statusHandler(context, response);

    print(response);

    if (response.data['Status'] == 200) {
      userData.phone = phone;
      return true;
    } else {
      return false;
    }
  } on DioException catch (e) {
    await apiStatusHandler(context, e.response!);
  } catch (e) {}
}
