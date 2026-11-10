import 'package:custom_qr_generator_2/custom_qr_generator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:icons_plus/icons_plus.dart';

import 'custom_toast.dart';

Future showQrCode({required context, required String link}) async {
  await showDialog(
    barrierColor: const Color.fromARGB(97, 178, 216, 218),
    context: context,
    builder: (context) => StatefulBuilder(builder: (context, changeState) {
      return AlertDialog(
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(20.0))),
        title: Row(
          children: [
            const Icon(
              HeroIcons.qr_code,
              size: 35,
            ),
            const SizedBox(width: 10),
            const Text('رمـزیـنـــــه'),
            Expanded(child: Container()),
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(
                Iconsax.close_square_outline,
                size: 27,
              ),
            )
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                border: Border.all(width: 1, color: Colors.white),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'Bambo Shop',
                style:  TextStyle(fontSize: 16,fontWeight: FontWeight.w500),
                textAlign: TextAlign.center,
              ),
            ),
            Container(
              margin: const EdgeInsets.only(top: 10, bottom: 20),
              decoration: BoxDecoration(
                border: Border.all(width: 1, color: Colors.black),
                borderRadius: BorderRadius.circular(15),
              ),
              child: GestureDetector(
                onTap: () async {
                  await Clipboard.setData(
                    ClipboardData(text: link),
                  );
                  if (!context.mounted) return;
                  showCustomToast(
                    context: context,
                    text: 'رمـزیـنــه با موفقیت کپی شد',
                    backgroundColor: Colors.lightGreen,
                    icon: HeroIcons.qr_code,
                    iconSize: 30,
                  );

                  changeState(() {});
                },
                child: CustomPaint(
                  painter: QrPainter(
                    data: link,
                    options: const QrOptions(
                      shapes: QrShapes(
                        darkPixel: QrPixelShapeRoundCorners(
                          cornerFraction: 0.5,
                        ),
                        frame: QrFrameShapeRoundCorners(
                          cornerFraction: 0.25,
                        ),
                        ball: QrBallShapeRoundCorners(
                          cornerFraction: 0.25,
                        ),
                      ),
                      colors: QrColors(
                        dark: QrColorLinearGradient(colors: [
                          Colors.black,
                          Colors.black,
                        ], orientation: GradientOrientation.leftDiagonal),
                        background: QrColorSolid(Colors.transparent),
                      ),
                    ),
                  ),
                  size: const Size(250, 250),
                ),
              ),
            ),
            GestureDetector(
              onTap: () async {
                await Clipboard.setData(
                  ClipboardData(text: link),
                );
                if (!context.mounted) return;
                showCustomToast(
                  context: context,
                  text: 'رمـزیـنــه با موفقیت کپی شد',
                  backgroundColor: Colors.lightGreen,
                  icon: HeroIcons.qr_code,
                  iconSize: 30,
                );
                changeState(() {});
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                decoration: BoxDecoration(
                  border: Border.all(width: 1, color: Colors.white),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Iconsax.copy_outline),
                    SizedBox(width: 10),
                    Text(
                      'کپی کردن رمـزیـنــه',
                      style: TextStyle(fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }),
  );
}
