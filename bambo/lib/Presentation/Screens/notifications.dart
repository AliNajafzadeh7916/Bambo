import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:get_time_ago/get_time_ago.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../Logic/Helpers/date.dart';
import '../../Logic/Providers/Api/api_connection.dart';
import 'package:persian_datetime_picker/persian_datetime_picker.dart';

import '../../Data/Models/notif.dart';
import '../Component/supporting.dart';

class NotificationsScreen extends StatefulWidget {
  static String routeName = '/notifications';

  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  List<Notif>? notifList;
  Future getNotifications() async {
    notifList = await getNotifList(context: context, from: 0, to: 100);
    setState(() {});
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getNotifications();
  }

  @override
  Widget build(BuildContext context) {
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
            'اعلان ها و پیام ها',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              onPressed: () async {
                bool state = await setReadAllNotif(context: context);

                if (state) {
                  getNotifications();
                }
              },
              tooltip: 'خوانده شدن همه',
              icon: Icon(
                Iconsax.close_circle_bold,
                color: Colors.black87,
              ),
            ),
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
        body: notifList != null
            ? notifList!.isNotEmpty
                ? ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: notifList?.length ?? 0,
                    itemBuilder: (context, index) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 18),
                                child: Badge(
                                  backgroundColor: notifList![index].isRead!
                                      ? Colors.black54
                                      : Theme.of(context).primaryColor,
                                  smallSize: 10,
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ExpandablePanel(
                                      theme: ExpandableThemeData(
                                        iconSize: 30,
                                        iconColor: notifList![index].isRead!
                                            ? Colors.black54
                                            : Theme.of(context).primaryColor,
                                      ),
                                      header: Row(
                                        children: [
                                          Expanded(
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 10),
                                              child: Text(
                                                '${notifList?[index].title}',
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                  color:
                                                      notifList![index].isRead!
                                                          ? Colors.black54
                                                          : Colors.black,
                                                ),
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                      collapsed: Column(
                                        children: [
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  '${notifList?[index].content}',
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w500,
                                                    color: notifList![index]
                                                            .isRead!
                                                        ? Colors.black54
                                                        : Colors.black,
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                          SizedBox(height: 10),
                                          Row(
                                            children: [
                                              DateTime.now()
                                                          .difference(strToJalaliDate(
                                                                  notifList![
                                                                          index]
                                                                      .registerTime!)
                                                              .toDateTime())
                                                          .inDays <
                                                      7
                                                  ? Text(
                                                      GetTimeAgo.parse(
                                                          strToJalaliDate(
                                                                  notifList![
                                                                          index]
                                                                      .registerTime!)
                                                              .toDateTime()),
                                                      style: TextStyle(
                                                        color: notifList![index]
                                                                .isRead!
                                                            ? Colors.black54
                                                            : Colors.black,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    )
                                                  : Text(Jalali.now()
                                                      .formatFullDate()),
                                            ],
                                          ),
                                        ],
                                      ),
                                      expanded: Column(
                                        children: [
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  '${notifList?[index].content}',
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w500,
                                                    color: notifList![index]
                                                            .isRead!
                                                        ? Colors.black54
                                                        : Colors.black,
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                          SizedBox(height: 10),
                                          Row(
                                            children: [
                                              DateTime.now()
                                                          .difference(strToJalaliDate(
                                                                  notifList![
                                                                          index]
                                                                      .registerTime!)
                                                              .toDateTime())
                                                          .inDays <
                                                      7
                                                  ? Text(
                                                      GetTimeAgo.parse(
                                                          strToJalaliDate(
                                                                  notifList![
                                                                          index]
                                                                      .registerTime!)
                                                              .toDateTime()),
                                                      style: TextStyle(
                                                        color: notifList![index]
                                                                .isRead!
                                                            ? Colors.black54
                                                            : Colors.black,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    )
                                                  : Text(Jalali.now()
                                                      .formatFullDate()),
                                              Spacer(),
                                              if (!notifList![index].isRead!)
                                                GestureDetector(
                                                  onTap: () async {
                                                    bool state =
                                                        await setReadUnReadNotif(
                                                      context: context,
                                                      code: notifList![index]
                                                          .code!,
                                                    );

                                                    if (state) {
                                                      getNotifications();
                                                    }
                                                  },
                                                  child: Row(
                                                    children: [
                                                      Icon(
                                                        Iconsax.eye_outline,
                                                        size: 20,
                                                        color: Theme.of(context)
                                                            .primaryColor,
                                                      ),
                                                      SizedBox(width: 2),
                                                      Text(
                                                        'خوانده شدن',
                                                        style: TextStyle(
                                                          color:
                                                              Theme.of(context)
                                                                  .primaryColor,
                                                        ),
                                                      ),
                                                    ],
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
                            ],
                          ),
                          Divider(
                            height: 25,
                            color: Colors.grey.shade400,
                          ),
                        ],
                      );
                    },
                  )
                : Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Iconsax.notification_outline,
                          size: 60,
                          color: Colors.black54,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'اعلانی برای نمایش وجود ندارد',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  )
            : Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 50),
                      child: Column(
                        children: [
                          LoadingAnimationWidget.staggeredDotsWave(
                            color: Theme.of(context).primaryColor,
                            size: 40,
                          ),
                          const SizedBox(height: 5),
                          Text(
                            'در حال بارگذاری',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color: Theme.of(context).primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
