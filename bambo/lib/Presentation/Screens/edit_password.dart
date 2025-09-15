import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import '../../Data/App/dynamic_data.dart';
import '../../Logic/Providers/Api/api_connection.dart';

import '../Component/custom_toast.dart';
import '../Component/supporting.dart';

class EditPasswordScreen extends StatefulWidget {
  static String routeName = '/editPassword';
  const EditPasswordScreen({super.key});

  @override
  State<EditPasswordScreen> createState() => _EditPasswordScreenState();
}

class _EditPasswordScreenState extends State<EditPasswordScreen> {
  TextEditingController currentPasswordController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController retypeNewPasswordController = TextEditingController();
  bool isCurrentPasswordVisible = false;
  bool isNewPasswordVisible = false;
  bool isRetypeNewPasswordVisible = false;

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
          '${userData.setPass?? false ? 'تغییر' : 'تعیین'} رمز عبور ',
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
                    Row(
                      children: [
                        Text(
                          ' رمز عبور ${userData.setPass?? false ? 'فعلی و جدید' : ''} خود را وارد کنید ',
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            height: 2.5,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    if ((userData.setPass ?? false))
                      Column(
                        children: [
                          TextFormField(
                            controller: currentPasswordController,
                            style: TextStyle(
                              letterSpacing: 2,
                              fontSize: 16,
                            ),
                            textDirection: TextDirection.ltr,
                            obscureText: !isCurrentPasswordVisible,
                            obscuringCharacter: '●',
                            decoration: InputDecoration(
                              contentPadding:
                                  EdgeInsets.symmetric(horizontal: 20),
                              filled: true,
                              fillColor: Color(0XFFF0F3F8),
                              hintText: 'رمز عبور فعلی',
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide.none,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              hintStyle: TextStyle(
                                  color: Colors.black54,
                                  letterSpacing: 0,
                                  fontSize: 15),
                              prefixIcon: Icon(
                                Iconsax.key_outline,
                                color: Colors.black54,
                              ),
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    isCurrentPasswordVisible =
                                        !isCurrentPasswordVisible;
                                  });
                                },
                                icon: Icon(
                                  isCurrentPasswordVisible
                                      ? Iconsax.eye_slash_outline
                                      : Iconsax.eye_outline,
                                  color: Colors.black54,
                                ),
                              ),
                              counterText: '',
                            ),
                            onChanged: (value) {
                              setState(() {});
                            },
                          ),
                          SizedBox(height: 25),
                        ],
                      ),
                    TextFormField(
                      controller: newPasswordController,
                      style: TextStyle(
                        letterSpacing: 2,
                        fontSize: 16,
                      ),
                      textDirection: TextDirection.ltr,
                      obscureText: !isNewPasswordVisible,
                      obscuringCharacter: '●',
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(horizontal: 20),
                        filled: true,
                        fillColor: Color(0XFFF0F3F8),
                        hintText: 'رمز عبور جدید',
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        hintStyle: TextStyle(
                            color: Colors.black54,
                            letterSpacing: 0,
                            fontSize: 15),
                        prefixIcon: Icon(
                          Iconsax.key_outline,
                          color: Colors.black54,
                        ),
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              isNewPasswordVisible = !isNewPasswordVisible;
                            });
                          },
                          icon: Icon(
                            isNewPasswordVisible
                                ? Iconsax.eye_slash_outline
                                : Iconsax.eye_outline,
                            color: Colors.black54,
                          ),
                        ),
                        counterText: '',
                      ),
                      onChanged: (value) {
                        setState(() {});
                      },
                    ),
                    SizedBox(height: 15),
                    TextFormField(
                      controller: retypeNewPasswordController,
                      style: TextStyle(
                        letterSpacing: 2,
                        fontSize: 16,
                      ),
                      textDirection: TextDirection.ltr,
                      obscureText: !isRetypeNewPasswordVisible,
                      obscuringCharacter: '●',
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(horizontal: 20),
                        filled: true,
                        fillColor: Color(0XFFF0F3F8),
                        hintText: 'تکرار رمز عبور جدید',
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        hintStyle: TextStyle(
                            color: Colors.black54,
                            letterSpacing: 0,
                            fontSize: 15),
                        prefixIcon: Icon(
                          Iconsax.key_outline,
                          color: Colors.black54,
                        ),
                        errorText: !(newPasswordController.text
                                .contains(retypeNewPasswordController.text))
                            ? 'رمز عبور جدید و تکرار آن یکسان نیستند'
                            : null,
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              isRetypeNewPasswordVisible =
                                  !isRetypeNewPasswordVisible;
                            });
                          },
                          icon: Icon(
                            isRetypeNewPasswordVisible
                                ? Iconsax.eye_slash_outline
                                : Iconsax.eye_outline,
                            color: Colors.black54,
                          ),
                        ),
                        counterText: '',
                      ),
                      onChanged: (value) {
                        setState(() {});
                      },
                    ),
                    SizedBox(height: 15),
                    Row(
                      children: [
                        Icon(
                          (newPasswordController.text
                                      .contains(RegExp(r'[A-Z]')) &&
                                  newPasswordController.text
                                      .contains(RegExp(r'[a-z]')))
                              ? Iconsax.tick_circle_outline
                              : Iconsax.close_circle_outline,
                          size: 20,
                          color: (newPasswordController.text
                                      .contains(RegExp(r'[A-Z]')) &&
                                  newPasswordController.text
                                      .contains(RegExp(r'[a-z]')))
                              ? Theme.of(context).primaryColor
                              : Colors.grey.shade700,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          'استفاده از حروف بزرگ و کوچک ( A-Z  a-z )',
                          style: TextStyle(
                            color: (newPasswordController.text
                                        .contains(RegExp(r'[A-Z]')) &&
                                    newPasswordController.text
                                        .contains(RegExp(r'[a-z]')))
                                ? Theme.of(context).primaryColor
                                : Colors.grey.shade700,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5),
                    Row(
                      children: [
                        Icon(
                          newPasswordController.text.contains(RegExp(r'[0-9]'))
                              ? Iconsax.tick_circle_outline
                              : Iconsax.close_circle_outline,
                          size: 20,
                          color: newPasswordController.text
                                  .contains(RegExp(r'[0-9]'))
                              ? Theme.of(context).primaryColor
                              : Colors.grey.shade700,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          'استفاده از اعداد',
                          style: TextStyle(
                            color: newPasswordController.text
                                    .contains(RegExp(r'[0-9]'))
                                ? Theme.of(context).primaryColor
                                : Colors.grey.shade700,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5),
                    Row(
                      children: [
                        Icon(
                          newPasswordController.text.length > 7
                              ? Iconsax.tick_circle_outline
                              : Iconsax.close_circle_outline,
                          size: 20,
                          color: newPasswordController.text.length > 7
                              ? Theme.of(context).primaryColor
                              : Colors.grey.shade700,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          'حداقل 8 کاراکتر',
                          style: TextStyle(
                            color: newPasswordController.text.length > 7
                                ? Theme.of(context).primaryColor
                                : Colors.grey.shade700,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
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
                        onPressed: (((currentPasswordController
                                        .text.isNotEmpty) ||
                                    ((userData.setPass ?? false) == false)) &&
                                (newPasswordController.text
                                        .contains(RegExp(r'[A-Z]')) &&
                                    newPasswordController.text
                                        .contains(RegExp(r'[a-z]'))) &&
                                (newPasswordController.text
                                    .contains(RegExp(r'[0-9]'))) &&
                                (newPasswordController.text.length > 7) &&
                                (retypeNewPasswordController.text ==
                                    newPasswordController.text))
                            ? () async {
                                bool state = await changePassword(
                                  context: context,
                                  currentPassword: (userData.setPass ?? false)
                                      ? currentPasswordController.text.trim()
                                      : null,
                                  newPassword:
                                      newPasswordController.text.trim(),
                                  retypeNewPassword:
                                      retypeNewPasswordController.text.trim(),
                                );

                                if (state) {
                                  showCustomToast(
                                    context: context,
                                    text: 'تغییر رمز عبور با موفقیت انجام شد',
                                    backgroundColor: Colors.lightGreen,
                                    iconSize: 30,
                                  );
                                } else {
                                  showCustomToast(
                                    context: context,
                                    text: 'رمز عبور فعلی صحیح نیست',
                                    backgroundColor: Color(0XFFE5002B),
                                    iconSize: 30,
                                    icon: Iconsax.information_outline,
                                  );
                                }
                              }
                            : null,
                        child: Text(
                          'تایید و ذخیره',
                          style: TextStyle(
                            fontSize: 16,
                          ),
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
    );
  }
}
