import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:smart_auth/smart_auth.dart';
import '../../Logic/Providers/Api/api_connection.dart';
import 'navigation.dart';
import 'policy.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../Logic/Helpers/device_model.dart';
import '../Component/custom_toast.dart';

class AuthScreen extends StatefulWidget {
  static String routeName = '/auth';

  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => AuthScreenState();
}

class AuthScreenState extends State<AuthScreen> {
  final smartAuth = SmartAuth.instance;

  @override
  void initState() {
    super.initState();

    authSheet(authContext: context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      body: Column(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.35,
            child: Center(
              child: Image.asset(
                'assets/icon/logo_h_dark.png',
                height: 250,
                width: 250,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> authSheet({
    required BuildContext authContext,
    String? phoneNumber,
  }) async {
    bool isLoading = false;
    TextEditingController phoneController = TextEditingController(
      text: phoneNumber,
    );

    await Future.delayed(
      Duration(milliseconds: phoneNumber == null ? 50 : 1700),
    );
    showModalBottomSheet(
      isDismissible: false,
      enableDrag: false,
      barrierColor: Colors.transparent,
      context: authContext,
      isScrollControlled: true,
      sheetAnimationStyle: AnimationStyle(
        curve: Curves.easeInOut,
        duration: const Duration(milliseconds: 2500),
        reverseCurve: Curves.easeInOut,
        reverseDuration: const Duration(milliseconds: 1500),
      ),
      backgroundColor: const Color(0x00FFFFFF),
      builder: (authContext) {
        return PopScope(
          canPop: false,
          child: StatefulBuilder(
            builder: (authContext, changeState) {
              return Container(
                height: MediaQuery.of(context).size.height * 0.65,
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(50)),
                  color: Colors.white,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Column(
                    children: [
                      SizedBox(height: 40),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'ورود / ثبت نام',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(
                                'لطفا شماره موبایل خود را وارد کنید',
                                style: TextStyle(fontSize: 16),
                              ),
                              SizedBox(height: 20),
                              Text(
                                'شماره موبایل',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(height: 10),
                              TextFormField(
                                controller: phoneController,
                                inputFormatters: [
                                  FilteringTextInputFormatter.allow(
                                    RegExp('[0-9]'),
                                  ),
                                ],
                                keyboardType: TextInputType.phone,
                                maxLength: 9,
                                style: TextStyle(
                                  letterSpacing: 3,
                                  fontSize: 16,
                                ),
                                textDirection: TextDirection.ltr,
                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.symmetric(
                                    vertical: 15,
                                  ),
                                  hintText: 'xxxxxxxxx',
                                  hintStyle: TextStyle(color: Colors.black26),
                                  suffixIcon: Row(
                                    children: [
                                      SizedBox(width: 1),
                                      Text(
                                        '09',
                                        style: TextStyle(
                                          letterSpacing: 2,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ],
                                  ),
                                  helper: Text(
                                    'مثال : 09123456789',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.black54,
                                    ),
                                  ),
                                  suffixIconConstraints: BoxConstraints(
                                    minWidth: 35,
                                    maxWidth: 35,
                                  ),
                                  hintTextDirection: TextDirection.ltr,
                                  counterText: '',
                                ),
                                onChanged: (value) {
                                  if (value.length == 9) {
                                    FocusScopeNode currentFocus = FocusScope.of(
                                      authContext,
                                    );

                                    if (!currentFocus.hasPrimaryFocus) {
                                      currentFocus.unfocus();
                                    }
                                  }
                                  changeState(() {});
                                },
                              ),
                              SizedBox(height: 10),
                              Align(
                                alignment: Alignment.center,
                                child: GestureDetector(
                                  onTap: () async {
                                    Navigator.pop(context);

                                    await loginSheet(loginContext: context);
                                  },
                                  child: Text(
                                    ' ورود با نام کاربری و رمز عبور ',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Theme.of(context).primaryColor,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 20),
                              Row(
                                children: [
                                  Expanded(
                                    child: FilledButton(
                                      style: FilledButton.styleFrom(
                                        backgroundColor: Theme.of(
                                          context,
                                        ).colorScheme.primary,
                                      ),
                                      onPressed:
                                          phoneController.text.length == 9
                                          ? isLoading
                                                ? () {}
                                                : () async {
                                                    changeState(() {
                                                      isLoading = !isLoading;
                                                    });

                                                    bool
                                                    state = await sendVerifyCode(
                                                      context: authContext,
                                                      phone:
                                                          '09${phoneController.text}',
                                                    );

                                                    changeState(() {
                                                      isLoading = !isLoading;
                                                    });

                                                    if (state) {
                                                      Navigator.pop(context);

                                                      await otpSheet(
                                                        otpContext: context,
                                                        phoneNumber:
                                                            phoneController
                                                                .text,
                                                      );
                                                    } else {
                                                      showCustomToast(
                                                        context: context,
                                                        text: 'خطا در ارسال کد',
                                                        backgroundColor:
                                                            Colors.red,
                                                        iconSize: 30,
                                                        icon: Iconsax
                                                            .close_circle_bold,
                                                      );
                                                    }
                                                  }
                                          : null,
                                      child: isLoading
                                          ? LoadingAnimationWidget.staggeredDotsWave(
                                              color: Colors.white,
                                              size: 30,
                                            )
                                          : Text(
                                              'ادامه',
                                              style: TextStyle(fontSize: 16),
                                            ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10),
                              Text.rich(
                                style: TextStyle(fontSize: 13),
                                TextSpan(
                                  children: [
                                    TextSpan(text: 'ورود شما به معنای پذیرش'),
                                    WidgetSpan(
                                      alignment: PlaceholderAlignment.middle,
                                      child: GestureDetector(
                                        onTap: () {
                                          Navigator.pushNamed(
                                            context,
                                            PolicyScreen.routeName,
                                          );
                                        },
                                        child: Text(
                                          ' شرایط بامبو ',
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: Theme.of(
                                              context,
                                            ).primaryColor,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ),
                                    TextSpan(text: 'و'),
                                    WidgetSpan(
                                      alignment: PlaceholderAlignment.middle,
                                      child: GestureDetector(
                                        onTap: () {
                                          Navigator.pushNamed(
                                            context,
                                            PolicyScreen.routeName,
                                          );
                                        },
                                        child: Text(
                                          ' قوانین حریم خصوصی ',
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: Theme.of(
                                              context,
                                            ).primaryColor,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ),
                                    TextSpan(text: 'است.'),
                                  ],
                                ),
                              ),
                              SizedBox(height: 40),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Future<void> loginSheet({required BuildContext loginContext}) async {
    bool isLoading = false;
    TextEditingController usernameController = TextEditingController();
    TextEditingController passwordController = TextEditingController();
    bool isPasswordVisible = false;

    await Future.delayed(Duration(milliseconds: 50));

    showModalBottomSheet(
      isDismissible: false,
      enableDrag: false,
      barrierColor: Colors.transparent,
      context: loginContext,
      isScrollControlled: true,
      sheetAnimationStyle: AnimationStyle(
        curve: Curves.easeInOut,
        duration: const Duration(milliseconds: 2500),
        reverseCurve: Curves.easeInOut,
        reverseDuration: const Duration(milliseconds: 1500),
      ),
      backgroundColor: const Color(0x00FFFFFF),
      builder: (authContext) {
        return PopScope(
          canPop: false,
          child: StatefulBuilder(
            builder: (authContext, changeState) {
              return Container(
                height: MediaQuery.of(context).size.height * 0.65,
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(50)),
                  color: Colors.white,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Column(
                    children: [
                      SizedBox(height: 40),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'ورود به حساب کاربری',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(
                                'نام کاربری و رمز عبور خود را وارد کنید',
                                style: TextStyle(fontSize: 16),
                              ),
                              SizedBox(height: 20),
                              Text(
                                'نام کاربری',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(height: 10),
                              TextFormField(
                                controller: usernameController,
                                inputFormatters: [],
                                maxLength: 30,
                                keyboardType: TextInputType.text,
                                textDirection: TextDirection.ltr,
                                style: TextStyle(letterSpacing: 1.2),
                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.symmetric(
                                    vertical: 15,
                                    horizontal: 20,
                                  ),
                                  hintText: 'نام کاربری / ایمیل',
                                  hintStyle: TextStyle(
                                    color: Colors.black26,
                                    letterSpacing: 0,
                                  ),
                                  counterText: '',
                                ),
                                onChanged: (value) {
                                  changeState(() {});
                                },
                              ),
                              SizedBox(height: 10),
                              Text(
                                'رمز عبور',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(height: 10),
                              TextFormField(
                                controller: passwordController,
                                inputFormatters: [],
                                maxLength: 30,
                                keyboardType: TextInputType.text,
                                textDirection: TextDirection.ltr,
                                style: TextStyle(letterSpacing: 1.2),
                                obscureText: !isPasswordVisible,
                                obscuringCharacter: '●',
                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.symmetric(
                                    vertical: 15,
                                    horizontal: 20,
                                  ),
                                  hintText: 'رمز عبور',
                                  hintStyle: TextStyle(
                                    color: Colors.black26,
                                    letterSpacing: 0,
                                  ),
                                  suffixIcon: IconButton(
                                    onPressed: () {
                                      changeState(() {
                                        isPasswordVisible = !isPasswordVisible;
                                      });
                                    },
                                    icon: Icon(
                                      isPasswordVisible
                                          ? Iconsax.eye_slash_outline
                                          : Iconsax.eye_outline,
                                      color: Colors.black54,
                                    ),
                                  ),
                                  counterText: '',
                                ),
                                onChanged: (value) {
                                  changeState(() {});
                                },
                              ),
                              SizedBox(height: 20),
                              Align(
                                alignment: Alignment.center,
                                child: GestureDetector(
                                  onTap: () async {
                                    Navigator.pop(context);

                                    await authSheet(authContext: context);
                                  },
                                  child: Text(
                                    ' ورود با کد یکبار مصرف ',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Theme.of(context).primaryColor,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 20),
                              Row(
                                children: [
                                  Expanded(
                                    child: FilledButton(
                                      style: FilledButton.styleFrom(
                                        backgroundColor: Theme.of(
                                          context,
                                        ).colorScheme.primary,
                                      ),
                                      onPressed:
                                          (usernameController.text.length >=
                                                  5 &&
                                              passwordController.text.length >=
                                                  8)
                                          ? isLoading
                                                ? () {}
                                                : () async {
                                                    changeState(() {
                                                      isLoading = !isLoading;
                                                    });

                                                    String model =
                                                        await getDeviceModel();

                                                    bool? state = await login(
                                                      context: authContext,
                                                      phrase: usernameController
                                                          .text
                                                          .trim(),
                                                      password:
                                                          passwordController
                                                              .text
                                                              .trim(),
                                                      deviceModel: model,
                                                    );

                                                    changeState(() {
                                                      isLoading = !isLoading;
                                                    });

                                                    if (state == null) {
                                                      showCustomToast(
                                                        context: context,
                                                        text:
                                                            'رمز عبوری برای کاربر تعیین نشده است.\n با ورود یکبار مصرف تلاش نمائید',
                                                        backgroundColor:
                                                            Colors.orange,
                                                        iconSize: 30,
                                                        icon: Iconsax
                                                            .information_outline,
                                                      );
                                                    } else if (state) {
                                                      Navigator.pushNamedAndRemoveUntil(
                                                        context,
                                                        NavigationScreen
                                                            .routeName,
                                                        (route) => false,
                                                      );
                                                    } else {
                                                      showCustomToast(
                                                        context: context,
                                                        text:
                                                            'نلم کاربری و رمز عبور وارد شده معتبر نیست',
                                                        backgroundColor:
                                                            Colors.red,
                                                        iconSize: 30,
                                                        icon: Iconsax
                                                            .close_circle_outline,
                                                      );
                                                    }
                                                  }
                                          : null,
                                      child: isLoading
                                          ? LoadingAnimationWidget.staggeredDotsWave(
                                              color: Colors.white,
                                              size: 30,
                                            )
                                          : Text(
                                              'ادامه',
                                              style: TextStyle(fontSize: 16),
                                            ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10),
                              Text.rich(
                                style: TextStyle(fontSize: 13),
                                TextSpan(
                                  children: [
                                    TextSpan(text: 'ورود شما به معنای پذیرش'),
                                    WidgetSpan(
                                      alignment: PlaceholderAlignment.middle,
                                      child: GestureDetector(
                                        onTap: () {
                                          Navigator.pushNamed(
                                            context,
                                            PolicyScreen.routeName,
                                          );
                                        },
                                        child: Text(
                                          ' شرایط بامبو ',
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: Theme.of(
                                              context,
                                            ).primaryColor,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ),
                                    TextSpan(text: 'و'),
                                    WidgetSpan(
                                      alignment: PlaceholderAlignment.middle,
                                      child: GestureDetector(
                                        onTap: () {
                                          Navigator.pushNamed(
                                            context,
                                            PolicyScreen.routeName,
                                          );
                                        },
                                        child: Text(
                                          ' قوانین حریم خصوصی ',
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: Theme.of(
                                              context,
                                            ).primaryColor,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ),
                                    TextSpan(text: 'است.'),
                                  ],
                                ),
                              ),
                              SizedBox(height: 40),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Future<void> otpSheet({
    required BuildContext otpContext,
    required String phoneNumber,
  }) async {
    bool isLoading = false;
    TextEditingController pinController = TextEditingController();

    void getSmsWithUserConsentApi() async {
      final res = await smartAuth.getSmsWithUserConsentApi();
      if (res.hasData) {
        final code = res.requireData.code;
        /// The code can be null if the SMS was received but the code was not extracted from it
        if (code == null) return;
        pinController.text = code ;
      } else if (res.isCanceled) {
        // User canceled the dialog
      } else {
        // handle the error
      }
    }

    getSmsWithUserConsentApi();


    await Future.delayed(Duration(milliseconds: 1700));
    showModalBottomSheet(
      isDismissible: false,
      enableDrag: false,
      barrierColor: Colors.transparent,
      context: otpContext,
      isScrollControlled: true,
      sheetAnimationStyle: AnimationStyle(
        curve: Curves.easeInOut,
        duration: const Duration(milliseconds: 2500),
        reverseCurve: Curves.easeInOut,
        reverseDuration: const Duration(milliseconds: 1500),
      ),
      backgroundColor: const Color(0x00FFFFFF),
      builder: (otpContext) {
        return PopScope(
          canPop: false,
          child: StatefulBuilder(
            builder: (otpContext, changeState) {
              return Container(
                height: MediaQuery.of(context).size.height * 0.65,
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(50)),
                  color: Colors.white,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Column(
                    children: [
                      SizedBox(height: 40),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'کد تایید',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(
                                'لطفا کد ارسال شده به شماره  ${phoneNumber.substring(5)} ${phoneNumber.substring(2, 5)} 09${phoneNumber.substring(0, 2)}  را وارد کنید',
                                style: TextStyle(fontSize: 16),
                              ),
                              SizedBox(height: 10),
                              Directionality(
                                textDirection: TextDirection.ltr,
                                child: PinCodeTextField(
                                  controller: pinController,
                                  appContext: context,
                                  length: 6,
                                  keyboardType: TextInputType.number,
                                  textStyle: const TextStyle(fontSize: 25),
                                  inputFormatters: [
                                    FilteringTextInputFormatter.allow(
                                      RegExp('[0-9۰-۹]'),
                                    ),
                                  ],
                                  enableActiveFill: true,
                                  pinTheme: PinTheme(
                                    fieldHeight: 50,
                                    fieldWidth: 45,
                                    shape: PinCodeFieldShape.box,
                                    borderRadius: BorderRadius.circular(8),
                                    inactiveFillColor: Colors.transparent,
                                    activeFillColor: Colors.transparent,
                                    selectedFillColor: Colors.transparent,
                                    inactiveColor: Colors.black26,
                                    activeColor: Colors.black54,
                                    selectedColor: Colors.black,
                                    inactiveBorderWidth: 1,
                                    activeBorderWidth: 1,
                                    selectedBorderWidth: 1.5,
                                  ),
                                  cursorColor: Colors.black54,
                                  onChanged: (value) {
                                    changeState(() {});
                                  },
                                ),
                              ),
                              Align(
                                alignment: Alignment.center,
                                child: GestureDetector(
                                  onTap: () async {
                                    Navigator.pop(context);

                                    await authSheet(
                                      authContext: context,
                                      phoneNumber: phoneNumber,
                                    );
                                  },
                                  child: Text(
                                    ' ویرایش شماره موبایل ',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Theme.of(context).primaryColor,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 20),
                              Row(
                                children: [
                                  Expanded(
                                    child: FilledButton(
                                      style: FilledButton.styleFrom(
                                        backgroundColor: Theme.of(
                                          context,
                                        ).colorScheme.primary,
                                      ),
                                      onPressed: pinController.text.length == 6
                                          ? isLoading
                                                ? () {}
                                                : () async {
                                        changeState(() {
                                          isLoading = !isLoading;
                                        });

                                        String model =
                                        await getDeviceModel();

                                        bool? state =
                                        await checkVerifyCode(
                                          context: otpContext,
                                          phone:
                                          '09$phoneNumber',
                                          code: pinController
                                              .text,
                                          deviceModel: model,
                                        );

                                        changeState(() {
                                          isLoading = !isLoading;
                                        });

                                        if (state == null) {
                                          Navigator.pop(context);

                                          await signupSheet(
                                            signupContext: context,
                                            phoneNumber:
                                            '09$phoneNumber',
                                          );
                                        } else if (state) {
                                          Navigator.pushNamedAndRemoveUntil(
                                            context,
                                            NavigationScreen
                                                .routeName,
                                                (route) => false,
                                          );
                                        } else {
                                          showCustomToast(
                                            context: context,
                                            text:
                                            'کد وارد شده نامعتبر است',
                                            backgroundColor:
                                            Colors.red,
                                            iconSize: 30,
                                            icon: Iconsax
                                                .close_circle_bold,
                                          );
                                        }
                                                  }
                                          : null,
                                      child: isLoading
                                          ? LoadingAnimationWidget.staggeredDotsWave(
                                              color: Colors.white,
                                              size: 30,
                                            )
                                          : Text(
                                              'ادامه',
                                              style: TextStyle(fontSize: 16),
                                            ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Future<void> signupSheet({
    required BuildContext signupContext,
    required String phoneNumber,
  }) async {
    bool isLoading = false;

    List<Map> characters = [
      {'name': 'کاربر عادی', 'code': 917176},
      {'name': 'فروشنده', 'code': 915447},
    ];
    TextEditingController nameController = TextEditingController();
    TextEditingController familyController = TextEditingController();
    TextEditingController inviteController = TextEditingController();
    int characterCode = characters.first['code'];

    await Future.delayed(Duration(milliseconds: 1700));
    showModalBottomSheet(
      isDismissible: false,
      enableDrag: false,
      barrierColor: Colors.transparent,
      context: signupContext,
      isScrollControlled: true,
      sheetAnimationStyle: AnimationStyle(
        curve: Curves.easeInOut,
        duration: const Duration(milliseconds: 2500),
        reverseCurve: Curves.easeInOut,
        reverseDuration: const Duration(milliseconds: 1500),
      ),
      backgroundColor: const Color(0x00FFFFFF),
      builder: (signupContext) {
        return PopScope(
          canPop: false,
          child: StatefulBuilder(
            builder: (signupContext, changeState) {
              return Container(
                height: MediaQuery.of(context).size.height * 0.65,
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(50)),
                  color: Colors.white,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Column(
                    children: [
                      SizedBox(height: 40),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'ثبت اطلاعات',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(
                                'اطلاعات زیر را جهت ثبت نام و ورود به برنامه تکمیل نمایید',
                                style: TextStyle(fontSize: 16),
                              ),
                              SizedBox(height: 20),
                              Column(
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'نام',
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            SizedBox(height: 10),
                                            TextFormField(
                                              controller: nameController,
                                              maxLength: 30,
                                              inputFormatters: [],
                                              keyboardType: TextInputType.text,
                                              decoration: InputDecoration(
                                                contentPadding: EdgeInsets.all(
                                                  15,
                                                ),
                                                hintText: 'علی',
                                                hintStyle: TextStyle(
                                                  color: Colors.black26,
                                                ),
                                                counterText: '',
                                              ),
                                              onChanged: (value) {
                                                changeState(() {});
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: 20),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'نام خانوادگی',
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            SizedBox(height: 10),
                                            TextFormField(
                                              controller: familyController,
                                              maxLength: 30,
                                              inputFormatters: [],
                                              keyboardType: TextInputType.text,
                                              decoration: InputDecoration(
                                                contentPadding: EdgeInsets.all(
                                                  15,
                                                ),
                                                hintText: 'نجف زاده',
                                                hintStyle: TextStyle(
                                                  color: Colors.black26,
                                                ),
                                                counterText: '',
                                              ),
                                              onChanged: (value) {
                                                changeState(() {});
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 20),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'نوع کاربر',
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            SizedBox(height: 10),
                                            DropdownButtonFormField(
                                              initialValue: characterCode,
                                              items: characters.map((
                                                Map character,
                                              ) {
                                                return DropdownMenuItem(
                                                  value: character['code'],
                                                  child: Text(
                                                    character['name'],
                                                  ),
                                                );
                                              }).toList(),
                                              onChanged: (value) {
                                                characterCode = value as int;

                                                changeState(() {});
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: 20),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Text(
                                                  'کد معرف',
                                                  style: TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                Text(
                                                  ' ( اختیاری ) ',
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(height: 10),
                                            TextFormField(
                                              controller: inviteController,
                                              maxLength: 6,
                                              inputFormatters: [],
                                              textDirection: TextDirection.ltr,
                                              keyboardType: TextInputType.text,
                                              decoration: InputDecoration(
                                                contentPadding: EdgeInsets.all(
                                                  15,
                                                ),
                                                hintText: '2FA4RD',
                                                hintStyle: TextStyle(
                                                  color: Colors.black26,
                                                ),
                                                hintTextDirection:
                                                    TextDirection.ltr,
                                                counterText: '',
                                              ),
                                              onChanged: (value) {
                                                changeState(() {});
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 30),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: FilledButton(
                                          style: FilledButton.styleFrom(
                                            backgroundColor: Theme.of(
                                              context,
                                            ).colorScheme.primary,
                                          ),
                                          onPressed:
                                              (nameController.text
                                                          .trim()
                                                          .length >=
                                                      2 &&
                                                  familyController.text
                                                          .trim()
                                                          .length >=
                                                      2)
                                              ? isLoading
                                                    ? () {}
                                                    : () async {
                                                        changeState(() {
                                                          isLoading =
                                                              !isLoading;
                                                        });

                                                        String model =
                                                            await getDeviceModel();

                                                        bool
                                                        state = await signup(
                                                          context:
                                                              signupContext,
                                                          phone: phoneNumber,
                                                          name: nameController
                                                              .text
                                                              .trim(),
                                                          family:
                                                              familyController
                                                                  .text
                                                                  .trim(),
                                                          character:
                                                              characterCode,
                                                          deviceModel: model,
                                                          inviteBy:
                                                              inviteController
                                                                  .text,
                                                        );

                                                        changeState(() {
                                                          isLoading =
                                                              !isLoading;
                                                        });

                                                        if (state) {
                                                          Navigator.pushNamedAndRemoveUntil(
                                                            context,
                                                            NavigationScreen
                                                                .routeName,
                                                            (route) => false,
                                                          );
                                                        } else {
                                                          showCustomToast(
                                                            context: context,
                                                            text:
                                                                'خطایی در ثبت نام رخ داده است',
                                                            backgroundColor:
                                                                Colors.red,
                                                            iconSize: 30,
                                                            icon: Iconsax
                                                                .close_circle_bold,
                                                          );
                                                        }
                                                      }
                                              : null,
                                          child: isLoading
                                              ? LoadingAnimationWidget.staggeredDotsWave(
                                                  color: Colors.white,
                                                  size: 30,
                                                )
                                              : Text(
                                                  'ادامه',
                                                  style: TextStyle(
                                                    fontSize: 16,
                                                  ),
                                                ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 10),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  //
}
