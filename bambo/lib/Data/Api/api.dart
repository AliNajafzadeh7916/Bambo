import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../Constant/keys.dart';
import '../../Constant/urls.dart';
import '../App/dynamic_data.dart';

Future<Options> apiHeaders({String? session}) async {
  PackageInfo appInfo = await PackageInfo.fromPlatform();
  return Options(
    headers: {
      'API-X-KEY': Keys.apiKey,
      'App-Version': appInfo.version,
      if (session != null) 'Session': session,
    },
  );
}

class Api {
  Dio request = Dio();

  Future getAddressFromLatLong({
    required double locationLAT,
    required double locationLNG,
  }) async {
    Response response = await request.get(
      'https://api.neshan.org/v5/reverse?lat=$locationLAT&lng=$locationLNG',
      options: Options(
        headers: {'Api-Key': 'service.c67daa80c99f452d9d3029ba079749f9'},
      ),
    );
    return response;
  }

  Future checkSession({required String session}) async {
    Response response = await request.post(
      Urls.checkSessionUrl,
      options: await apiHeaders(),
      data: {'Session': session},
    );
    return response;
  }

  Future sendVerifyCode({required String phone}) async {
    Response response = await request.post(
      Urls.sendVerifyCodeUrl,
      options: await apiHeaders(),
      data: {'Phone': phone},
    );
    return response;
  }

  Future checkVerifyCode({
    required String phone,
    required String code,
    required String deviceModel,
  }) async {
    Response response = await request.post(
      Urls.checkVerifyCodeUrl,
      options: await apiHeaders(),
      data: {'Phone': phone, 'Code': code, 'DeviceModel': deviceModel},
    );
    return response;
  }

  Future signup({
    required String phone,
    required String name,
    required String family,
    required int character,
    required String deviceModel,
    required String? inviteBy,
  }) async {
    Response response = await request.post(
      Urls.signupUrl,
      options: await apiHeaders(),
      data: {
        'Phone': phone,
        'Name': name,
        'Family': family,
        'Character': character,
        'DeviceModel': deviceModel,
        if (inviteBy != null) 'InviteBy': inviteBy,
      },
    );
    return response;
  }

  Future login({
    required String phrase,
    required String password,
    required String deviceModel,
  }) async {
    Response response = await request.post(
      Urls.loginUrl,
      options: await apiHeaders(),
      data: {
        'Phrase': phrase,
        'Password': password,
        'DeviceModel': deviceModel,
      },
    );
    return response;
  }

  Future sendForgotCode({required String phone}) async {
    Response response = await request.post(
      Urls.sendForgotCodeUrl,
      options: await apiHeaders(),
      data: {'Phone': phone},
    );
    return response;
  }

  Future checkForgotCode({required String phone, required String code}) async {
    Response response = await request.post(
      Urls.checkForgotCodeUrl,
      options: await apiHeaders(),
      data: {'Phone': phone, 'Code': code},
    );
    return response;
  }

  Future forgotPass({
    required String phone,
    required String password,
    required String retypePassword,
    required String deviceModel,
  }) async {
    Response response = await request.post(
      Urls.forgotPassUrl,
      options: await apiHeaders(),
      data: {
        'Phone': phone,
        'Password': password,
        'RetypePassword': retypePassword,
        'DeviceModel': deviceModel,
      },
    );
    return response;
  }

  Future getDevices() async {
    Response response = await request.get(
      Urls.getDevicesUrl,
      options: await apiHeaders(session: userData.session!.session!),
    );
    return response;
  }

  Future terminateDevice({required int code}) async {
    Response response = await request.post(
      Urls.terminateDeviceUrl,
      options: await apiHeaders(session: userData.session!.session!),
      data: {'Code': code},
    );
    return response;
  }

  Future editProfile({
    required String? name,
    required String? family,
    required String? username,
    required String? email,
    required XFile? profile,
  }) async {
    FormData formData = FormData.fromMap({
      if (name != null) 'Name': name,
      if (family != null) 'Family': family,
      if (username != null) 'Username': username,
      if (email != null) 'Email': email,
      if (profile != null)
        'Profile': await MultipartFile.fromFile(
          profile.path,
          filename: profile.path.split('/').last,
        ),
    });
    Response response = await request.post(
      Urls.editProfileUrl,
      options: await apiHeaders(session: userData.session!.session!),
      data: formData,
    );
    return response;
  }

  Future checkEmail({required String email}) async {
    Response response = await request.post(
      Urls.checkEmailUrl,
      options: await apiHeaders(session: userData.session!.session!),
      data: {'Email': email},
    );
    return response;
  }

  Future checkUsername({required String username}) async {
    Response response = await request.post(
      Urls.checkUsernameUrl,
      options: await apiHeaders(session: userData.session!.session!),
      data: {'Username': username},
    );
    return response;
  }

  Future changePassword({
    required String? currentPassword,
    required String newPassword,
    required String retypeNewPassword,
  }) async {
    Response response = await request.post(
      Urls.changePasswordUrl,
      options: await apiHeaders(session: userData.session!.session!),
      data: {
        if (currentPassword != null) 'CurrentPassword': currentPassword,
        'NewPassword': newPassword,
        'RetypeNewPassword': retypeNewPassword,
      },
    );
    return response;
  }

  Future logout() async {
    Response response = await request.get(
      Urls.logoutUrl,
      options: await apiHeaders(session: userData.session!.session!),
    );
    return response;
  }

  Future getInviteList() async {
    Response response = await request.get(
      Urls.getInviteListUrl,
      options: await apiHeaders(session: userData.session!.session!),
    );
    return response;
  }

  Future getInfoHome({required int? city}) async {
    Response response = await request.post(
      Urls.getInfoHomeUrl,
      options: await apiHeaders(session: userData.session!.session!),
      data: {'City': city},
    );
    return response;
  }

  Future getShopUserList({required int? status}) async {
    Response response = await request.post(
      Urls.getShopUserListUrl,
      options: await apiHeaders(session: userData.session!.session!),
      data: {if (status != null) 'Status': status},
    );
    return response;
  }

  Future getFullShopInfo({required int code}) async {
    Response response = await request.post(
      Urls.getFullShopInfoUrl,
      options: await apiHeaders(session: userData.session!.session!),
      data: {'Code': code},
    );
    return response;
  }

  Future addShop({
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
    List<MultipartFile> parseImages = [];
    if (images != null) {
      for (XFile image in images) {
        parseImages.add(
          await MultipartFile.fromFile(
            image.path,
            filename: image.path.split('/').last,
          ),
        );
      }
    }
    FormData formData = FormData.fromMap({
      'Name': name,
      'Province': province,
      'City': city,
      'LocationOnMap_LAT': locationLAT,
      'LocationOnMap_LNG': locationLNG,
      if (zipCode != null) 'ZipCode': zipCode,
      if (description != null) 'Description': description,
      'Address': address,
      'Phone': phone,
      if (images != null) 'Image': parseImages,
      'SubCategory': subCategory,
    });
    Response response = await request.post(
      Urls.addShopUrl,
      options: await apiHeaders(session: userData.session!.session!),
      data: formData,
    );
    return response;
  }

  Future editShop({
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
    List<MultipartFile> parseImages = [];
    for (XFile image in images ?? []) {
      parseImages.add(
        await MultipartFile.fromFile(
          image.path,
          filename: image.path.split('/').last,
        ),
      );
    }
    FormData formData = FormData.fromMap({
      'Code': code,
      if (name != null) 'Name': name,
      if (province != null && city != null) 'Province': province,
      if (province != null && city != null) 'City': city,
      if (locationLAT != null && locationLNG != null)
        'LocationOnMap_LAT': locationLAT,
      if (locationLAT != null && locationLNG != null)
        'LocationOnMap_LNG': locationLNG,
      if (zipCode != null) 'ZipCode': zipCode,
      if (description != null) 'Description': description,
      if (address != null) 'Address': address,
      if (phone != null) 'Phone': phone,
      if (parseImages.isNotEmpty) 'Image': parseImages,
      if (subCategory != null) 'SubCategory': subCategory,
    });

    Response response = await request.post(
      Urls.editShopUrl,
      options: await apiHeaders(session: userData.session!.session!),
      data: formData,
    );
    return response;
  }

  Future addCommentToShop({
    required int code,
    required int param1,
    required int param2,
    required int param3,
    required int param4,
    required int param5,
    required String? content,
  }) async {
    Response response = await request.post(
      Urls.addCommentToShopUrl,
      options: await apiHeaders(session: userData.session!.session!),
      data: {
        'Shop': code,
        'Param1': param1,
        'Param2': param2,
        'Param3': param3,
        'Param4': param4,
        'Param5': param5,
        if (content != null) 'Content': content,
      },
    );
    return response;
  }

  Future getCommentOfShopList({
    required int code,
    required int from,
    required int to,
  }) async {
    Response response = await request.post(
      Urls.getCommentOfShopListUrl,
      options: await apiHeaders(session: userData.session!.session!),
      data: {'Code': code, 'From': from, 'To': to},
    );
    return response;
  }

  Future getCommentOfShopInfo({required int code}) async {
    Response response = await request.post(
      Urls.getCommentOfShopInfoUrl,
      options: await apiHeaders(session: userData.session!.session!),
      data: {'Code': code},
    );
    return response;
  }

  Future replyCommentOfShop({
    required int code,
    required String content,
  }) async {
    Response response = await request.post(
      Urls.replyCommentOfShopUrl,
      options: await apiHeaders(session: userData.session!.session!),
      data: {'Code': code, 'Content': content},
    );
    return response;
  }

  Future likeCommentOfShop({required int code}) async {
    Response response = await request.post(
      Urls.likeCommentOfShopUrl,
      options: await apiHeaders(session: userData.session!.session!),
      data: {'Code': code},
    );
    return response;
  }

  Future disLikeCommentOfShop({required int code}) async {
    Response response = await request.post(
      Urls.disLikeCommentOfShopUrl,
      options: await apiHeaders(session: userData.session!.session!),
      data: {'Code': code},
    );
    return response;
  }

  Future addCommentToProduct({
    required int code,
    required int param1,
    required int param2,
    required int param3,
    required int param4,
    required int param5,
    required String content,
  }) async {
    Response response = await request.post(
      Urls.addCommentToProductUrl,
      options: await apiHeaders(session: userData.session!.session!),
      data: {
        'Product': code,
        'Param1': param1,
        'Param2': param2,
        'Param3': param3,
        'Param4': param4,
        'Param5': param5,
        'Content': content,
      },
    );
    return response;
  }

  Future getCommentOfProductList({
    required int code,
    required int from,
    required int to,
  }) async {
    Response response = await request.post(
      Urls.getCommentOfProductListUrl,
      options: await apiHeaders(session: userData.session!.session!),
      data: {'Code': code, 'From': from, 'To': to},
    );
    return response;
  }

  Future getCommentOfProductInfo({required int code}) async {
    Response response = await request.post(
      Urls.getCommentOfProductInfoUrl,
      options: await apiHeaders(session: userData.session!.session!),
      data: {'Code': code},
    );
    return response;
  }

  Future replyCommentOfProduct({
    required int code,
    required String content,
  }) async {
    Response response = await request.post(
      Urls.replyCommentOfProductUrl,
      options: await apiHeaders(session: userData.session!.session!),
      data: {'Code': code, 'Content': content},
    );
    return response;
  }

  Future likeCommentOfProduct({required int code}) async {
    Response response = await request.post(
      Urls.likeCommentOfProductUrl,
      options: await apiHeaders(session: userData.session!.session!),
      data: {'Code': code},
    );
    return response;
  }

  Future disLikeCommentOfProduct({required int code}) async {
    Response response = await request.post(
      Urls.disLikeCommentOfProductUrl,
      options: await apiHeaders(session: userData.session!.session!),
      data: {'Code': code},
    );
    return response;
  }

  //***************** General API *****************//

  Future checkVersionApp({required String appVersion}) async {
    Response response = await request.post(
      Urls.checkVersionAppUrl,
      options: await apiHeaders(),
      data: {'App-Version': appVersion},
    );
    return response;
  }

  Future getAppInfo({required String appVersion}) async {
    Response response = await request.post(
      Urls.getAppInfoUrl,
      options: await apiHeaders(session: userData.session!.session!),
      data: {'App-Version': appVersion},
    );
    return response;
  }

  Future getSocial() async {
    Response response = await request.get(
      Urls.getSocialUrl,
      options: await apiHeaders(),
    );
    return response;
  }

  Future getSlider() async {
    Response response = await request.get(
      Urls.getSliderUrl,
      options: await apiHeaders(),
    );
    return response;
  }

  Future getCategory() async {
    Response response = await request.get(
      Urls.getCategoryUrl,
      options: await apiHeaders(),
    );
    return response;
  }

  Future getSubCategory({required int code}) async {
    Response response = await request.post(
      Urls.getSubCategoryUrl,
      options: await apiHeaders(),
      data: {'Code': code},
    );
    return response;
  }

  Future getIssueList() async {
    Response response = await request.get(
      Urls.getIssueListUrl,
      options: await apiHeaders(),
    );
    return response;
  }

  Future getSocialMediaList() async {
    Response response = await request.get(
      Urls.getSocialMediaListUrl,
      options: await apiHeaders(),
    );
    return response;
  }

  Future getPhoneOfProject() async {
    Response response = await request.get(
      Urls.getPhoneOfProjectUrl,
      options: await apiHeaders(),
    );
    return response;
  }

  Future getHashtagList() async {
    Response response = await request.get(
      Urls.getHashtagListUrl,
      options: await apiHeaders(),
    );
    return response;
  }

  Future getAllSubCat() async {
    Response response = await request.get(
      Urls.getAllSubCatUrl,
      options: await apiHeaders(),
    );
    return response;
  }

  Future getMiniSlider() async {
    Response response = await request.get(
      Urls.getMiniSliderUrl,
      options: await apiHeaders(),
    );
    return response;
  }

  Future getProvince() async {
    Response response = await request.get(
      Urls.getProvinceUrl,
      options: await apiHeaders(),
    );
    return response;
  }

  Future getCity({required int code}) async {
    Response response = await request.post(
      Urls.getCityUrl,
      options: await apiHeaders(),
      data: {'Code': code},
    );
    return response;
  }

  Future getInfoProject() async {
    Response response = await request.get(
      Urls.getInfoProjectUrl,
      options: await apiHeaders(),
    );
    return response;
  }

  Future getFAQ() async {
    Response response = await request.get(
      Urls.getFAQUrl,
      options: await apiHeaders(),
    );
    return response;
  }

  Future getBrandList() async {
    Response response = await request.get(
      Urls.getBrandListUrl,
      options: await apiHeaders(),
    );
    return response;
  }

  Future checkInviteCode({required String inviteCode}) async {
    Response response = await request.post(
      Urls.checkInviteCodeUrl,
      options: await apiHeaders(),
      data: {'Code': inviteCode},
    );
    return response;
  }

  Future getShopInfo({required int code}) async {
    Response response = await request.post(
      Urls.getShopInfoUrl,
      options: await apiHeaders(),
      data: {'Code': code},
    );
    return response;
  }

  Future getShopList({
    required String? phrase,
    required int? province,
    required int? city,
    required int? user,
  }) async {
    Response response = await request.post(
      Urls.getShopListUrl,
      options: await apiHeaders(),
      data: {
        if (phrase != null) 'Phrase': phrase,
        if (province != null) 'Province': province,
        if (city != null) 'City': city,
        if (user != null) 'User': user,
      },
    );
    return response;
  }

  Future searchInSPB({required String phrase}) async {
    Response response = await request.post(
      Urls.searchInSPBUrl,
      options: await apiHeaders(),
      data: {'Phrase': phrase},
    );
    return response;
  }

  Future getProductList({
    required int from,
    required int to,
    required String? phrase,
    required int? representative,
    required int? brandCode,
    required List<int>? subCategory,
  }) async {
    Response response = await request.post(
      Urls.getProductListUrl,
      options: await apiHeaders(),
      data: {
        'From': from,
        'To': to,
        if (phrase != null) 'Phrase': phrase,
        if (representative != null) 'Representative': representative,
        if (brandCode != null) 'Brand': brandCode,
        if (subCategory != null) 'SubCategory': subCategory,
      },
    );
    return response;
  }

  Future getProductInfo({required int code}) async {
    Response response = await request.post(
      Urls.getProductInfoUrl,
      options: await apiHeaders(),
      data: {'Code': code},
    );
    return response;
  }

  Future getSuggestSearchScreen() async {
    Response response = await request.get(
      Urls.getSuggestSearchScreenUrl,
      options: await apiHeaders(),
    );
    return response;
  }

  Future getNotifList({required int from, required int to}) async {
    Response response = await request.post(
      Urls.getNotifListUrl,
      options: await apiHeaders(session: userData.session!.session!),
      data: {'From': from, 'To': to},
    );
    return response;
  }

  Future setReadUnReadNotif({required int code}) async {
    Response response = await request.post(
      Urls.setReadUnReadNotifUrl,
      options: await apiHeaders(session: userData.session!.session!),
      data: {'Code': code},
    );
    return response;
  }

  Future setReadAllNotif() async {
    Response response = await request.get(
      Urls.setReadAllNotifUrl,
      options: await apiHeaders(session: userData.session!.session!),
    );
    return response;
  }

  Future sendCodeForChangePhone({required String phone}) async {
    Response response = await request.post(
      Urls.sendCodeForChangePhoneUrl,
      options: await apiHeaders(session: userData.session!.session!),
      data: {'Phone': phone},
    );
    return response;
  }

  Future checkCodeForChangePhone({
    required String phone,
    required String code,
  }) async {
    Response response = await request.post(
      Urls.checkCodeForChangePhoneUrl,
      options: await apiHeaders(session: userData.session!.session!),
      data: {'Phone': phone, 'Code': code},
    );
    return response;
  }

  //
}
