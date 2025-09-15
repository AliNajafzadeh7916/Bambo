import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../Logic/Providers/Api/api_connection.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../Component/custom_toast.dart';
import '../Component/supporting.dart';

class EditPhoneOtpScreen extends StatefulWidget {
  static String routeName = '/editPhoneOtp';
  const EditPhoneOtpScreen({super.key});

  @override
  State<EditPhoneOtpScreen> createState() => _EditPhoneOtpScreenState();
}

class _EditPhoneOtpScreenState extends State<EditPhoneOtpScreen> {
  TextEditingController pinController = TextEditingController();
  // int expireTime = 120;
  // bool isExpired = false;
  // bool loadingResendCode = false;
  // bool loadingVerifyCode = false;
  // late StopWatchTimer stopWatchTimer;
  late String phone ;
  bool isLoading = false;
  // bool timeStart = false ;

  // Future setTimer({int timePassed = 0}) async {
  //   setState(() {
  //     isExpired = false;
  //   });
  //   stopWatchTimer = StopWatchTimer(
  //     mode: StopWatchMode.countDown,
  //     presetMillisecond:
  //         StopWatchTimer.getMilliSecFromSecond(expireTime - timePassed),
  //   );
  //   stopWatchTimer.onStartTimer();
  //
  //   stopWatchTimer.secondTime.listen((value) {
  //     if (value == 0) {
  //       isExpired = true;
  //     }
  //   });
  // }

  // Future resendCode({required String phone}) async {
  //
  //  await sendCodeForChangePhone(context: context, phone: phone);
  // }

  @override
  Widget build(BuildContext context) {
    phone = ModalRoute.of(context)!.settings.arguments as String;
    // if (!timeStart) {
    //    setTimer(timePassed: phone['TimePassed']) ;
    //    timeStart = true ;
    // }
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
                    SizedBox(height: 20),
                    Row(
                      children: [
                        Text.rich(
                          TextSpan(
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                            text: 'کد ارسال شده به شماره ',
                            children: [
                              TextSpan(
                                text: '${phone.substring(7)} ${phone.substring(4,7)} ${phone.substring(0,4)}',
                                style: TextStyle(
                                  letterSpacing: 1,
                                ),
                              ),
                              TextSpan(
                                text: ' را وارد کنید.',
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: PinCodeTextField(
                        controller: pinController,
                        appContext: context,
                        length: 6,
                        keyboardType: TextInputType.number,
                        textStyle: const TextStyle(fontSize: 25),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp('[0-9۰-۹]')),
                        ],
                        enableActiveFill: true,
                        pinTheme: PinTheme(
                            fieldHeight: 50,
                            fieldWidth: 45,
                            shape: PinCodeFieldShape.box,
                            borderRadius: BorderRadius.circular(8),
                            inactiveFillColor: Color(0XFFF0F3F8),
                            activeFillColor: Color(0XFFF0F3F8),
                            selectedFillColor: Color(0XFFF0F3F8),
                            inactiveColor: Colors.black26,
                            activeColor: Colors.black54,
                            selectedColor: Theme.of(context).primaryColor,
                            inactiveBorderWidth: 0,
                            activeBorderWidth: 0,
                            selectedBorderWidth: 1.5),
                        cursorColor: Theme.of(context).primaryColor,
                        onChanged: (value) {
                          setState(() {});
                        },
                      ),
                    ),
                    SizedBox(height: 5),
//                     Row(
//                       children: [
//                         StreamBuilder<int>(
//                           stream: stopWatchTimer.rawTime,
//                           initialData: 0,
//                           builder: (context, snap) {
//                             final value = snap.data ?? 0;
//
//                             final time = StopWatchTimer.getRawSecond(value);
//
//                             return Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 if (isExpired)
//                                   GestureDetector(
//                                     onTap: () async {
//                                       loadingResendCode = true;
//                                       setState(() {});
// await resendCode(phone:  args['Phone']);
//
//                                       loadingResendCode = false;
//                                       setState(() {});
//                                     },
//                                     child: loadingResendCode
//                                         ? LoadingAnimationWidget
//                                             .staggeredDotsWave(
//                                             color:
//                                                 Theme.of(context).primaryColor,
//                                             size: 30,
//                                           )
//                                         : Text(
//                                             'دریافت مجدد کد',
//                                             style: TextStyle(
//                                               color: Theme.of(context)
//                                                   .primaryColor,
//                                               fontSize: 14,
//                                               fontWeight: FontWeight.bold,
//                                             ),
//                                           ),
//                                   ),
//                                 if (!isExpired)
//                                   Row(
//                                     children: [
//                                       Icon(
//                                         Iconsax.clock_outline,
//                                         size: 20,
//                                         color: Colors.black54,
//                                       ),
//                                       SizedBox(width: 5),
//                                       Text(
//                                         '$time',
//                                         style: const TextStyle(
//                                           fontSize: 14,
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                       ),
//                                       Text(
//                                         ' ثانیه ',
//                                         style: TextStyle(
//                                           fontSize: 14,
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                       ),
//                                       Text(
//                                         'تا دریافت مجدد کد',
//                                         style: TextStyle(
//                                           fontSize: 14,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                               ],
//                             );
//                           },
//                         ),
//                       ],
//                     ),
                    SizedBox(height: 10),
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Row(
                        children: [
                          Icon(
                            Iconsax.edit_2_outline,
                            size: 20,
                            color: Theme.of(context).primaryColor,
                          ),
                          SizedBox(width: 3),
                          Text(
                            'ویرایش شماره موبایل',
                            style: TextStyle(
                                color: Theme.of(context).primaryColor,
                                fontSize: 14,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  textDirection: TextDirection.ltr,
                  children: [
                    IconButton(
                      onPressed: pinController.text.length == 6 && !isLoading ? () async {
                        setState(() {
                          isLoading = true;
                        });
                       bool state =await checkCodeForChangePhone(
                          context: context,
                          phone: phone,
                          code: pinController.text,
                        );
                        setState(() {
                          isLoading = false;
                        });
                        if(state){
                          Navigator.pop(context);
                          Navigator.pop(context);
                          showCustomToast(
                            context: context,
                            text:
                            'شماره شما با موفقیت ویرایش گردید',
                            backgroundColor: Colors.lightGreen,
                            iconSize: 30,
                          );
                        }
                        else{
                          showCustomToast(
                            context: context,
                            text: 'کد وارد شده اشتباه یا منقضی شده است',
                            backgroundColor: Colors.red,
                            iconSize: 30,
                            icon: Iconsax.close_circle_bold,
                          );
                        }
                      }
                          : null,
                      icon: CircleAvatar(
                        radius: 30,
                        backgroundColor: pinController.text.length == 6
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
                    )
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
