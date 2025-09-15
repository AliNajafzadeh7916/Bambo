import 'package:expandable/expandable.dart';
import 'package:flutter/services.dart';
import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../Data/App/dynamic_data.dart';

import 'package:persian_datetime_picker/persian_datetime_picker.dart';
import 'package:share_plus/share_plus.dart';

import '../../Data/Models/invite.dart';
import '../../Logic/Helpers/date.dart';
import '../../Logic/Providers/Api/api_connection.dart';
import '../Component/custom_toast.dart';
import '../Component/supporting.dart';

class InviteScreen extends StatefulWidget {
  static String routeName = '/profile';
  const InviteScreen({super.key});

  @override
  State<InviteScreen> createState() => _InviteScreenState();
}

class _InviteScreenState extends State<InviteScreen> {
  List<Invite>? inviteList;
  DraggableScrollableController draggableScrollableController =
      DraggableScrollableController();

  Future getInvite() async {
    inviteList = await getInviteList(context: context);
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    getInvite();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      body: Stack(
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: Column(
              children: [
                AppBar(
                  backgroundColor: Theme.of(context).primaryColor,
                  surfaceTintColor: Theme.of(context).primaryColor,
                  leading: IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(
                      Iconsax.arrow_right_1_outline,
                      size: 30,
                      color: Colors.white,
                    ),
                  ),
                  title: const Text(
                    'دعوت از دوستان',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                  centerTitle: true,
                  actions: [
                    IconButton(
                      onPressed: () {
                        supporting(context);
                      },
                      icon: Icon(
                        Bootstrap.question_circle_fill,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Image.asset(
                  'assets/images/gift.png',
                  height: 150,
                ),
                SizedBox(height: 20),
                Text(
                  'هر دعوت موفق یک شانس!',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 5),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.white,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'با دعوت از دوستان خود شانس شرکت در قرعه کشی مارو داشته باش.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
          DraggableScrollableSheet(
            controller: draggableScrollableController,
            initialChildSize: 0.55,
            minChildSize: 0.55,
            builder: (BuildContext context, ScrollController scrollController) {
              return Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(25),
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                        margin: const EdgeInsets.symmetric(vertical: 15),
                        height: 6,
                        width: 55,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(10),
                        )),
                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        controller: scrollController,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: 10),
                                  height: 50,
                                  decoration: BoxDecoration(
                                    color: Color(0XFFF0F3F8),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Center(
                                    child: Row(
                                      children: [
                                        Text(
                                          'کد دعوت شما',
                                          style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.black54,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        Spacer(),
                                        Text(
                                          '${userData.referralCode}',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        IconButton(
                                            onPressed: () async {
                                              await Clipboard.setData(
                                                ClipboardData(
                                                    text:
                                                        '${userData.referralCode}'),
                                              );

                                              showCustomToast(
                                                context: context,
                                                text:
                                                    'کد دعوت با موفقیت کپی شد',
                                                backgroundColor:
                                                    Colors.lightGreen,
                                                iconSize: 30,
                                                icon: Iconsax.gift_outline,
                                              );
                                            },
                                            icon: Icon(
                                                Iconsax.document_copy_outline))
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                child: FilledButton(
                                  style: FilledButton.styleFrom(
                                    backgroundColor:
                                        Theme.of(context).primaryColor,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  onPressed: () {
                                    SharePlus.instance.share(
                                      ShareParams(
                                        text: '''
                                        بامبو رو نصب کن و نظر بده و جایزه ببر
                                        توی بامبو میتونی فروشگاه و خدمات  شهرت رو امتیاز دهی کنی و در راستای بهبود کسب و کار ها و کیفیت اونا اثر بزاری
                                        
                                        ${userData.referralCode}کد دعوت من یادت نره : 
                                        
                                        ''',
                                      ),
                                    );
                                  },
                                  child: Text(
                                    'ارسال دعوت نامه',
                                    style: TextStyle(
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          ExpandablePanel(
                            theme: const ExpandableThemeData(hasIcon: false),
                            header: Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    height: 50,
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.grey),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Center(
                                      child: inviteList != null
                                          ? Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  Iconsax.gift_outline,
                                                  color: Colors.black54,
                                                ),
                                                SizedBox(width: 5),
                                                Text(
                                                  inviteList!.isNotEmpty
                                                      ? '${inviteList!.length} دعوت موفق تاکنون'
                                                      : 'تا کنون دعوتی انجام نشده',
                                                  style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.black54,
                                                  ),
                                                ),
                                              ],
                                            )
                                          : Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                LoadingAnimationWidget
                                                    .staggeredDotsWave(
                                                  color: Theme.of(context)
                                                      .primaryColor,
                                                  size: 25,
                                                ),
                                                const SizedBox(width: 10),
                                                Text(
                                                  'در حال بارگذاری',
                                                  style: TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w500,
                                                    color: Theme.of(context)
                                                        .primaryColor,
                                                  ),
                                                ),
                                              ],
                                            ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            collapsed: Row(),
                            expanded: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 10),
                              child: Column(
                                spacing: 10,
                                children: [
                                  if ((inviteList ?? []).isNotEmpty)
                                    for (Invite invite in inviteList ?? [])
                                      Row(
                                        children: [
                                          CircleAvatar(
                                            backgroundColor:
                                                Theme.of(context).primaryColor,
                                            radius: 22,
                                            child: Center(
                                              child: Icon(
                                                Iconsax.frame_bold,
                                                size: 25,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 10),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                '${invite.name} ${invite.family}',
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                              Text(
                                                strToJalaliDate(
                                                        invite.registerTime!)
                                                    .formatShortDate()
                                                    .replaceAll(' ,', ''),
                                                style: TextStyle(
                                                  fontSize: 13,
                                                ),
                                              )
                                            ],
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
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
