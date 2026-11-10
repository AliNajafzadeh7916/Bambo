import '../env/env.dart';

class Urls {
  static String siteUrl = 'https://bamboo24.ir';
  static String baseUrl = Env.domain;

  static String apiRoute = Env.apiRoute;
  static String genRoute = Env.generalApiRoute;

  static String headUrl = '$baseUrl/$apiRoute';
  static String genUrl = '$baseUrl/$genRoute';

  //****************************************************//
  //***************** General Api Urls *********************//
  //****************************************************//

  static String getSocialUrl = '$genUrl/getSocial/';
  static String getSliderUrl = '$genUrl/getSlider/';
  static String getCategoryUrl = '$genUrl/getCategory/';
  static String getSubCategoryUrl = '$genUrl/getSubCategory/';
  static String getIssueListUrl = '$genUrl/getIssueList/';
  static String getSocialMediaListUrl = '$genUrl/getSocialMediaList/';
  static String getPhoneOfProjectUrl = '$genUrl/getPhoneOfProject/';
  static String getHashtagListUrl = '$genUrl/getHashtagList/';
  static String getAllSubCatUrl = '$genUrl/getAllSubCat/';
  static String getMiniSliderUrl = '$genUrl/getMiniSlider/';
  static String getProvinceUrl = '$genUrl/getProvince/';
  static String getCityUrl = '$genUrl/getCity/';
  static String getInfoProjectUrl = '$genUrl/getInfoProject/';
  static String getFAQUrl = '$genUrl/getFAQ/';
  static String getBrandListUrl = '$genUrl/getBrandList/';
  static String checkInviteCodeUrl = '$genUrl/checkInviteCode/';
  static String getShopInfoUrl = '$genUrl/getShopInfo/';
  static String getShopListUrl = '$genUrl/getShopList/';

  static String searchInSPBUrl = '$genUrl/searchInSPB/';
  static String getProductListUrl = '$genUrl/getProductList/';
  static String getProductInfoUrl = '$genUrl/getProductInfo/';
  // static String getProductListUrl = '$genUrl/getProductList/';
  // static String getProductListUrl = '$genUrl/getProductList/';
  static String getSuggestSearchScreenUrl = '$genUrl/getSuggestSearchScreen/';

  static String checkVersionAppUrl = '$genUrl/checkVersionApp/';
  static String getAppInfoUrl = '$genUrl/getAppInfo/';

  //****************************************************//
  //***************** App Api Urls *********************//
  //****************************************************//

  static String checkSessionUrl = '$headUrl/checkSession/';

  static String sendVerifyCodeUrl = '$headUrl/sendVerifyCode/';
  static String checkVerifyCodeUrl = '$headUrl/checkVerifyCode/';

  static String signupUrl = '$headUrl/signup/';
  static String loginUrl = '$headUrl/login/';

  static String sendForgotCodeUrl = '$headUrl/sendForgotCode/';
  static String checkForgotCodeUrl = '$headUrl/checkForgotCode/';
  static String forgotPassUrl = '$headUrl/forgotPass/';

  //******************************************************

  static String getDevicesUrl = '$headUrl/getDevices/';
  static String terminateDeviceUrl = '$headUrl/terminateDevice/';

  static String editProfileUrl = '$headUrl/editProfile/';
  static String checkEmailUrl = '$headUrl/checkEmail/';
  static String checkUsernameUrl = '$headUrl/checkUsername/';
  static String changePasswordUrl = '$headUrl/changePassword/';
  static String logoutUrl = '$headUrl/logout/';
  static String getInviteListUrl = '$headUrl/getInviteList/';
  static String sendCodeForChangePhoneUrl = '$headUrl/sendCodeForChangePhone/';
  static String checkCodeForChangePhoneUrl = '$headUrl/checkCodeForChangePhone/';

  //******************************************************

  static String getInfoHomeUrl = '$headUrl/getInfoHome/';

  //******************************************************

  static String getShopUserListUrl = '$headUrl/getShopUserList/';
  static String getFullShopInfoUrl = '$headUrl/getShopInfo/';
  static String addShopUrl = '$headUrl/addShop/';
  static String editShopUrl = '$headUrl/editShop/';

  //******************************************************

  static String addCommentToShopUrl = '$headUrl/addCommentToShop/';
  static String getCommentOfShopListUrl = '$headUrl/getCommentOfShopList/';
  static String getCommentOfShopInfoUrl = '$headUrl/getCommentOfShopInfo/';
  static String replyCommentOfShopUrl = '$headUrl/replyCommentOfShop/';
  static String likeCommentOfShopUrl = '$headUrl/likeCommentOfShop/';
  static String disLikeCommentOfShopUrl = '$headUrl/disLikeCommentOfShop/';

  //******************************************************

  static String addCommentToProductUrl = '$headUrl/addCommentToProduct/';
  static String getCommentOfProductListUrl =
      '$headUrl/getCommentOfProductList/';
  static String getCommentOfProductInfoUrl =
      '$headUrl/getCommentOfProductInfo/';
  static String replyCommentOfProductUrl = '$headUrl/replyCommentOfProduct/';
  static String likeCommentOfProductUrl = '$headUrl/likeCommentOfProduct/';
  static String disLikeCommentOfProductUrl =
      '$headUrl/disLikeCommentOfProduct/';

  //******************************************************

  static String getNotifListUrl = '$headUrl/getNotifList/';
  static String setReadUnReadNotifUrl = '$headUrl/setReadUnReadNotif/';
  static String setReadAllNotifUrl = '$headUrl/setReadAllNotif/';

  //******************************************************
}
