import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import '../../Logic/Providers/Api/api_connection.dart';
import 'package:smooth_corner_updated/smooth_corner.dart';

import 'custom_toast.dart';

enum CommentType { shop, product, representative }

Future replyOfComment({
  required BuildContext context,
  required int code,
  required String name,
  required CommentType type,
}) async {
  TextEditingController contentController = TextEditingController();

  showModalBottomSheet(
    isScrollControlled: true,
    context: context,
    builder: (context) {
      return StatefulBuilder(builder: (context, changeState) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: SingleChildScrollView(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: ShapeDecoration(
                color: Colors.white,
                shape: SmoothRectangleBorder(
                  borderRadius: BorderRadius.circular(40),
                  smoothness: 0.6,
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 15),
                    width: 50,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  Row(
                    children: [
                      Spacer(),
                      Expanded(
                        flex: 4,
                        child: Center(
                          child: Text(
                            'پاسخ به نظر $name',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.w500),
                          ),
                        ),
                      ),
                      Expanded(
                        child: IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: Icon(Iconsax.close_circle_outline),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Divider(
                    height: 0,
                    color: Colors.grey.shade300,
                  ),
                  TextFormField(
                    controller: contentController,
                    maxLength: 500,
                    minLines: 1,
                    maxLines: 5,
                    decoration: InputDecoration(
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                        hintText: 'پاسخ خود را وارد نمائید',
                        helperText: 'پاسخ حداقل باید شامل 15 حرف باشد'),
                    onChanged: (value) {
                      changeState(() {});
                    },
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: Theme.of(context).primaryColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          onPressed: contentController.text.trim().length >= 15
                              ? () async {
                                  bool state = type == CommentType.product
                                      ? await replyCommentOfProduct(
                                          context: context,
                                          code: code,
                                          content:
                                              contentController.text.trim(),
                                        )
                                      : await replyCommentOfShop(
                                          context: context,
                                          code: code,
                                          content:
                                              contentController.text.trim(),
                                        );

                                  if (state) {
                                    showCustomToast(
                                      context: context,
                                      text:
                                          'پاسخ شما ثبت شد و پس از بازبینی منتشر خواهد شد',
                                      backgroundColor: Colors.lightGreen,
                                      iconSize: 30,
                                    );
                                  }

                                  Navigator.pop(context);
                                }
                              : null,
                          child: Text(
                            'ثبت نظر',
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        );
      });
    },
  );
}
