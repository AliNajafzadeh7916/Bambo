import 'dart:async';
import 'dart:io';

import 'dart:ui' as ui;

import 'package:delightful_toast/delight_toast.dart';
import 'package:delightful_toast/toast/components/toast_card.dart';
import 'package:delightful_toast/toast/utils/enums.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:image_picker/image_picker.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../Data/App/dynamic_data.dart';
import '../../Logic/Providers/Api/api_connection.dart';
import 'package:smooth_corner_updated/smooth_corner.dart';

import '../Component/supporting.dart';

class EditInfoScreen extends StatefulWidget {
  static String routeName = '/edit_name';
  const EditInfoScreen({super.key});

  @override
  State<EditInfoScreen> createState() => _EditInfoScreenState();
}

class _EditInfoScreenState extends State<EditInfoScreen> {
  TextEditingController nameController =
      TextEditingController(text: userData.name);
  TextEditingController familyController =
      TextEditingController(text: userData.family);
  TextEditingController usernameController =
      TextEditingController(text: userData.username);
  TextEditingController emailController =
      TextEditingController(text: userData.email);
  bool isLoading = false;
  XFile? profilePhoto;
  double fileSize = 0;
  Size photoSize = Size(0, 0);
  Timer? debounceTimerUsername;
  Timer? debounceTimerEmail;
  bool loadingCheckUsername = false;
  bool? isUsernameValid = true;
  bool loadingCheckEmail = false;
  bool? isEmailValid = true;
  bool? isValidFormatEmail;
  String helperTextUsername = 'نام کاربری باید حداقل 5 حرف باشد';

  Future checkUser({required String username}) async {
    if (debounceTimerUsername?.isActive ?? false) {
      debounceTimerUsername?.cancel();
    }
    debounceTimerUsername = Timer(const Duration(milliseconds: 500), () async {
      loadingCheckUsername = true;
      setState(() {});
      isUsernameValid =
          await checkUsername(context: context, username: username);
      if (usernameController.text.length > 4) {
        if (isUsernameValid == false) {
          helperTextUsername = 'نام کاربری، رزرو شده یا نامعتبر است';
        } else {
          helperTextUsername = 'نام کاربری باید حداقل 5 حرف باشد';
        }
      } else {
        isUsernameValid = null;
      }
      loadingCheckUsername = false;
      setState(() {});
    });
  }

  bool validateMail(String value) {
    String pattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
    RegExp regex = RegExp(pattern);

    if (regex.hasMatch(value)) {
      return true;
    } else {
      return false;
    }
  }

  Future checkMail({required String email}) async {
    if (validateMail(email)) {
      if (debounceTimerEmail?.isActive ?? false) debounceTimerEmail?.cancel();
      debounceTimerEmail = Timer(const Duration(milliseconds: 500), () async {
        loadingCheckEmail = true;
        setState(() {});
        isEmailValid = await checkEmail(context: context, email: email);
        if (emailController.text.isEmpty) {
          isEmailValid = null;
        }
        loadingCheckEmail = false;
        setState(() {});
      });
    }
  }

  @override
  Widget build(BuildContext context) {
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
        title: Text(
          'تغییر اطلاعات کاربر',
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
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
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
                                  contentPadding:
                                      EdgeInsets.symmetric(horizontal: 20),
                                  filled: true,
                                  fillColor: Color(0XFFF0F3F8),
                                  hintText: 'نام',
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  hintStyle: TextStyle(
                                      color: Colors.black54,
                                      letterSpacing: 0,
                                      fontSize: 15),
                                  prefixIcon: Icon(
                                    Iconsax.user_edit_outline,
                                    color: Colors.black54,
                                  ),
                                  counterText: '',
                                ),
                                onChanged: (value) {
                                  setState(() {});
                                },
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 20),
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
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
                                  contentPadding:
                                      EdgeInsets.symmetric(horizontal: 20),
                                  filled: true,
                                  fillColor: Color(0XFFF0F3F8),
                                  hintText: 'نام خانوادگی',
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  hintStyle: TextStyle(
                                      color: Colors.black54,
                                      letterSpacing: 0,
                                      fontSize: 15),
                                  prefixIcon: Icon(
                                    Iconsax.user_edit_outline,
                                    color: Colors.black54,
                                  ),
                                  counterText: '',
                                ),
                                onChanged: (value) {
                                  setState(() {});
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          'نام کاربری',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: usernameController,
                      maxLength: 30,
                      inputFormatters: [],
                      keyboardType: TextInputType.text,
                      textDirection: TextDirection.ltr,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(horizontal: 20),
                        filled: true,
                        fillColor: Color(0XFFF0F3F8),
                        hintText: 'user_bambo',
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        prefixIcon: usernameController.text.isNotEmpty
                            ? isUsernameValid == null
                                ? loadingCheckUsername
                                    ? LoadingAnimationWidget.threeArchedCircle(
                                        color: Theme.of(context).primaryColor,
                                        size: 22,
                                      )
                                    : null
                                : isUsernameValid!
                                    ? const Icon(
                                        Iconsax.tick_circle_bold,
                                        color: Colors.green,
                                      )
                                    : const Icon(
                                        Iconsax.close_circle_bold,
                                        color: Colors.red,
                                      )
                            : null,
                        helperText: usernameController.text.isNotEmpty
                            ? usernameController.text.length < 5
                                ? helperTextUsername
                                : (isUsernameValid == false)
                                    ? helperTextUsername
                                    : null
                            : null,
                        helperStyle: TextStyle(
                          color: isUsernameValid == false ? Colors.red : null,
                        ),
                        hintTextDirection: TextDirection.ltr,
                        hintStyle: TextStyle(
                            color: Colors.black54,
                            letterSpacing: 0,
                            fontSize: 15),
                        suffixIcon: Icon(
                          Iconsax.user_octagon_outline,
                          color: Colors.black54,
                        ),
                        counterText: '',
                      ),
                      onChanged: (value) {
                        isUsernameValid = null;
                        if (value.isEmpty) {
                          isUsernameValid = true;
                        }
                        setState(() {});
                        if (usernameController.text == userData.username) {
                          isUsernameValid = true;
                          setState(() {});
                        } else {
                          if (value.length > 4) {
                            if (RegExp(r'^[a-zA-Z][a-zA-Z0-9_]{4,19}$')
                                .hasMatch(usernameController.text)) {
                              checkUser(username: value);
                            }
                          }
                        }
                      },
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          'ایمیل',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: emailController,
                      maxLength: 30,
                      inputFormatters: [],
                      keyboardType: TextInputType.text,
                      textDirection: TextDirection.ltr,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(horizontal: 20),
                        filled: true,
                        fillColor: Color(0XFFF0F3F8),
                        hintText: 'user@email.com',
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        prefixIcon: isEmailValid == null
                            ? loadingCheckEmail
                                ? LoadingAnimationWidget.threeArchedCircle(
                                    color: Theme.of(context).primaryColor,
                                    size: 22,
                                  )
                                : null
                            : emailController.text.isNotEmpty
                                ? isEmailValid!
                                    ? const Icon(
                                        Iconsax.tick_circle_bold,
                                        color: Colors.green,
                                      )
                                    : const Icon(
                                        Iconsax.close_circle_bold,
                                        color: Colors.red,
                                      )
                                : null,
                        helperText:
                            (isEmailValid != null && isEmailValid == false)
                                ? 'ایمیل وارد شده متعلق به حساب دیگری است'
                                : (isValidFormatEmail != null &&
                                        isValidFormatEmail == false &&
                                        emailController.text.isNotEmpty)
                                    ? 'فرمت ایمیل وارد شده نامعتبر است'
                                    : null,
                        hintTextDirection: TextDirection.ltr,
                        hintStyle: TextStyle(
                            color: Colors.black54,
                            letterSpacing: 0,
                            fontSize: 15),
                        suffixIcon: Icon(
                          Iconsax.sms_outline,
                          color: Colors.black54,
                        ),
                        counterText: '',
                      ),
                      onChanged: (value) {
                        isEmailValid = null;
                        isValidFormatEmail = validateMail(value);
                        if (value.isEmpty) {
                          isEmailValid = true;
                        }
                        setState(() {});
                        if (emailController.text == userData.email) {
                          isEmailValid = true;
                          setState(() {});
                        } else {
                          if (isValidFormatEmail!) {
                            checkMail(email: value);
                          }
                        }
                      },
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          'تغییر عکس پروفایل',
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            height: 2.5,
                          ),
                        ),
                      ],
                    ),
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
                                  'بارگذاری عکس پروفایل',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14,
                                  ),
                                ),
                                Text(
                                  'فایل عکس پروفایل خود را بارگذاری کنید',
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
                                      profilePhoto = await picker.pickImage(
                                        source: ImageSource.gallery,
                                        requestFullMetadata: true,
                                      );
                                      if (profilePhoto != null) {
                                        Uint8List imageBytes =
                                            await profilePhoto!.readAsBytes();

                                        fileSize = (imageBytes.lengthInBytes /
                                            1024 /
                                            1024);

                                        ui.Codec codec = await ui
                                            .instantiateImageCodec(imageBytes);
                                        ui.FrameInfo frame =
                                            await codec.getNextFrame();

                                        photoSize = Size(
                                            frame.image.width.toDouble(),
                                            frame.image.height.toDouble());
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
                                        child: profilePhoto != null
                                            ? Builder(builder: (context) {
                                                return Row(
                                                  children: [
                                                    SizedBox(width: 5),
                                                    ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              15),
                                                      child: Image.file(
                                                        File(
                                                            profilePhoto!.path),
                                                        height: 110,
                                                        width: 110,
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                    SizedBox(width: 15),
                                                    Column(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment.end,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text.rich(
                                                          style: TextStyle(
                                                            color:
                                                                Colors.black54,
                                                          ),
                                                          TextSpan(
                                                            children: [
                                                              TextSpan(
                                                                text: 'سایز :',
                                                              ),
                                                              TextSpan(
                                                                text:
                                                                    ' ${fileSize.toStringAsFixed(2)} ',
                                                                style:
                                                                    TextStyle(
                                                                  color: Colors
                                                                      .black,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                ),
                                                              ),
                                                              TextSpan(
                                                                text: 'مگابایت',
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        Text.rich(
                                                          style: TextStyle(
                                                            color:
                                                                Colors.black54,
                                                          ),
                                                          TextSpan(
                                                            children: [
                                                              TextSpan(
                                                                text: 'حجم :',
                                                              ),
                                                              TextSpan(
                                                                text:
                                                                    ' ${photoSize.width.floor()} ',
                                                                style:
                                                                    TextStyle(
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
                                                                style:
                                                                    TextStyle(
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
                                                        SizedBox(height: 20),
                                                      ],
                                                    ),
                                                    Spacer(),
                                                    Align(
                                                      alignment:
                                                          Alignment.topLeft,
                                                      child: IconButton(
                                                          onPressed: () {
                                                            setState(() {
                                                              profilePhoto =
                                                                  null;
                                                            });
                                                          },
                                                          icon: Icon(Iconsax
                                                              .close_circle_outline)),
                                                    )
                                                  ],
                                                );
                                              })
                                            : Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Icon(Iconsax.gallery_outline),
                                                  Text.rich(
                                                    TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text:
                                                              'برای آپلود عکس پروفایل',
                                                          style: TextStyle(
                                                            color:
                                                                Colors.black54,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                            text:
                                                                ' کلیک کنید '),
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
                                                                ' ( حداکثر 2 مگابایت ) '),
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
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Row(
          children: [
            Expanded(
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: Theme.of(context).primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: ((nameController.text.trim() != userData.name) ||
                            (familyController.text.trim() != userData.family) ||
                            (usernameController.text.trim() !=
                                (userData.username ?? '')) ||
                            (emailController.text.trim() !=
                                (userData.email ?? '')) ||
                            (profilePhoto != null)) &&
                        (isUsernameValid == true) &&
                        (isEmailValid == true)
                    ? isLoading
                        ? () {}
                        : () async {
                            setState(() {
                              isLoading = !isLoading;
                            });

                            bool state = await editProfile(
                              context: context,
                              name: nameController.text.trim() != userData.name
                                  ? nameController.text.trim()
                                  : null,
                              family: familyController.text.trim() !=
                                      userData.family
                                  ? familyController.text.trim()
                                  : null,
                              username:
                                  usernameController.text != userData.username
                                      ? usernameController.text
                                      : null,
                              email: emailController.text != userData.email
                                  ? emailController.text
                                  : null,
                              profile: profilePhoto,
                            );

                            setState(() {
                              isLoading = !isLoading;
                            });

                            if (state) {
                              DelightToastBar(
                                position: DelightSnackbarPosition.top,
                                autoDismiss: true,
                                snackbarDuration: const Duration(seconds: 3),
                                builder: (context) => const ToastCard(
                                  color: Colors.green,
                                  leading: Icon(
                                    Iconsax.tick_circle_bold,
                                    size: 28,
                                    color: Colors.white,
                                  ),
                                  title: Text(
                                    'اطلاعات کاربری با موفقیت ویرایش شد',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ).show(context);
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
      ),
    );
  }
}
