import 'package:delightful_toast/delight_toast.dart';
import 'package:delightful_toast/toast/components/toast_card.dart';
import 'package:delightful_toast/toast/utils/enums.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:persian_number_utility/persian_number_utility.dart';

void showCustomToast({
  required BuildContext context,
  required String text,
  Color backgroundColor = Colors.green,
  Color foregroundColor = Colors.white,
  IconData icon = Iconsax.tick_circle_bold,
  Duration duration = const Duration(milliseconds: 2500),
  DelightSnackbarPosition position = DelightSnackbarPosition.top,
  double fontSize = 16,
  double iconSize = 25,
  FontWeight fontWeight = FontWeight.w500,
}) {
  DelightToastBar(
    autoDismiss: true,
    position: position,
    snackbarDuration: duration,
    builder: (context) => ToastCard(
      color: backgroundColor,
      leading: Icon(
        icon,
        size: iconSize,
        color: foregroundColor,
      ),
      title: Text(
        text.toPersianDigit(),
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: foregroundColor,
        ),
      ),
    ),
  ).show(context);
}
