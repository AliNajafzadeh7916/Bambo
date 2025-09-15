import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../Data/App/dynamic_data.dart';
import '../../Logic/Providers/Api/api_connection.dart';

import '../Component/custom_toast.dart';
import '../Component/supporting.dart';
import 'edit_phone_otp.dart';

class EditPhoneScreen extends StatefulWidget {
  static String routeName = '/editPhone';

  const EditPhoneScreen({super.key});

  @override
  State<EditPhoneScreen> createState() => _EditPhoneScreenState();
}

class _EditPhoneScreenState extends State<EditPhoneScreen> {
  TextEditingController phoneController = TextEditingController();
  bool isLoading = false;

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
          'تغییر شماره تلفن همراه',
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
                          'شماره تلفن همراه جدید خود را وارد کنید',
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            height: 2.5,
                          ),
                        ),
                      ],
                    ),
                    TextField(
                      controller: phoneController,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      keyboardType: TextInputType.phone,
                      maxLength: 11,
                      style: TextStyle(letterSpacing: 4, fontSize: 16),
                      textDirection: TextDirection.ltr,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(horizontal: 20),
                        filled: true,
                        fillColor: Color(0XFFF0F3F8),
                        hintText: 'مانند : 6789 345 0912',
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        hintStyle: TextStyle(
                          color: Colors.black54,
                          letterSpacing: 0,
                          fontSize: 15,
                        ),
                        prefixIcon: Icon(
                          Iconsax.simcard_outline,
                          color: Colors.black54,
                        ),
                        counterText: '',
                      ),
                      onChanged: (value) {
                        setState(() {});
                      },
                    ),
                    SizedBox(height: 5),
                  ],
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'در ادامه کد تایید برای شما ارسال می شود',
                      style: TextStyle(fontSize: 16, color: Colors.black54),
                    ),
                    IconButton(
                      onPressed:
                          (phoneController.text.length == 11 &&
                              phoneController.text.substring(0, 2) == '09' &&
                              phoneController.text != userData.phone &&
                              !isLoading)
                          ? () async {
                              setState(() {
                                isLoading = true;
                              });
                              bool? state = await sendCodeForChangePhone(
                                context: context,
                                phone: phoneController.text,
                              );
                              if (state == null) {
                              } else if (state) {
                                Navigator.pushNamed(
                                  context,
                                  EditPhoneOtpScreen.routeName,
                                  arguments: phoneController.text,
                                );
                              } else {
                                showCustomToast(
                                  context: context,
                                  text: 'شماره وارد شده دارای حساب کاربری است',
                                  backgroundColor: Colors.red,
                                  iconSize: 30,
                                  icon: Iconsax.close_circle_bold,
                                );
                              }
                              setState(() {
                                isLoading = false;
                              });
                            }
                          : null,
                      icon: CircleAvatar(
                        radius: 30,
                        backgroundColor:
                            (phoneController.text.length == 11 &&
                                phoneController.text.substring(0, 2) == '09' &&
                                phoneController.text != userData.phone)
                            ? Theme.of(context).primaryColor
                            : Colors.black26,
                        child: Center(
                          child: isLoading
                              ? LoadingAnimationWidget.staggeredDotsWave(
                                  color: Colors.white,
                                  size: 30,
                                )
                              : Icon(
                                  Iconsax.arrow_left_outline,
                                  color: Colors.white,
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
