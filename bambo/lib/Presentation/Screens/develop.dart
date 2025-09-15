import 'package:dotted_decoration/dotted_decoration.dart';
import 'package:flip_card/flip_card.dart';
import 'package:flutter/services.dart';
import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../Component/supporting.dart';

class DevelopScreen extends StatefulWidget {
  static String routeName = '/develop';
  const DevelopScreen({super.key});

  @override
  State<DevelopScreen> createState() => _DevelopScreenState();
}

class _DevelopScreenState extends State<DevelopScreen> {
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
          'توسعه دهندگان',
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
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: FlipCard(
                fill: Fill
                    .fillBack, // Fill the back side of the card to make in the same size as the front.
                direction: FlipDirection.HORIZONTAL, // default
                side: CardSide.FRONT, // The side to initially display.
                front: SizedBox(
                  height: 250,
                  width: 250,
                  child: Stack(
                    children: [
                      const Image(
                        image: AssetImage('assets/images/Sarv.png'),
                      ),
                      Shimmer.fromColors(
                        baseColor: Colors.transparent,
                        highlightColor: const Color.fromARGB(200, 251, 255, 0),
                        period: const Duration(milliseconds: 7000),
                        child: const Image(
                          image: AssetImage('assets/images/Sarv.png'),
                        ),
                      ),
                    ],
                  ),
                ),
                back: SizedBox(
                  height: 250,
                  width: 250,
                  child: Stack(
                    children: [
                      const Image(
                        image: AssetImage('assets/images/Sarv.png'),
                      ),
                      Shimmer.fromColors(
                        baseColor: Colors.transparent,
                        highlightColor: const Color.fromARGB(200, 251, 255, 0),
                        period: const Duration(milliseconds: 7000),
                        child: const Image(
                          image: AssetImage('assets/images/Sarv.png'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const Text(
              'شرکت سرو سبز ترشیز',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            const Text.rich(
              TextSpan(children: [
                TextSpan(text: 'خواسته‌هایتان داشته‌های شماست\nبرای اینکه'),
                TextSpan(
                  text: ' « شرکت سرو سبز ترشیز » ',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 17),
                ),
                TextSpan(text: 'در کنار شماست'),
              ]),
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            const Text('تماس با ما '),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(width: 10),
                GestureDetector(
                  child: Text(
                    '09154807916',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  onTap: () async {
                    await Clipboard.setData(
                        const ClipboardData(text: '09154807916'));
                    await launchUrl(Uri(scheme: 'tel', path: '09154807916'));
                  },
                ),
                const Text(' - '),
                GestureDetector(
                  child: Text(
                    '09030906268',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  onTap: () async {
                    await Clipboard.setData(
                        const ClipboardData(text: '09030906268'));
                    await launchUrl(Uri(scheme: 'tel', path: '09030906268'));
                  },
                ),
                Lottie.asset(
                  'assets/lottie/phone.json',
                  height: 50,
                  width: 50,
                ),
              ],
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(10, 20, 20, 20),
              child: Row(
                children: [
                  Icon(
                    Iconsax.people_outline,
                    size: 28,
                  ),
                  SizedBox(width: 5),
                  Text(
                    ' اعضای تیم توسعه دهنده  ',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                const SizedBox(width: 15),
                Neumorphic(
                  style: NeumorphicStyle(
                    color: Colors.white,
                    shadowDarkColor: Colors.black87,
                    depth: 6,
                    intensity: 0.8,
                    boxShape:
                        NeumorphicBoxShape.roundRect(BorderRadius.circular(40)),
                  ),
                  child: Container(
                    height: 70,
                    width: 70,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black, width: 2),
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(40),
                      child: Image.asset(
                        'assets/images/DevDjango.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'سید محمد موسوی',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'توسعه دهنده سمت سرور  ( Django - Python )',
                      style: TextStyle(fontSize: 12.5),
                    ),
                  ],
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: IconButton(
                    tooltip: 'Github',
                    icon: const Icon(
                      Bootstrap.github,
                      size: 30,
                    ),
                    onPressed: () async {
                      await launchUrl(
                          Uri.parse('https://github.com/Bestsenator'),
                          mode: LaunchMode.externalApplication);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const SizedBox(width: 15),
                Neumorphic(
                  style: NeumorphicStyle(
                    color: Colors.white,
                    shadowDarkColor: Colors.black87,
                    depth: 6,
                    intensity: 0.8,
                    boxShape:
                        NeumorphicBoxShape.roundRect(BorderRadius.circular(40)),
                  ),
                  child: Container(
                    height: 70,
                    width: 70,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black, width: 2),
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(40),
                      child: Image.asset(
                        'assets/images/DevFlutter.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'علی نجف زاده',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'توسعه دهنده نرم افزار ( Flutter - Dart )',
                      style: TextStyle(fontSize: 13),
                    ),
                  ],
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: IconButton(
                    tooltip: 'Github',
                    icon: const Icon(
                      Bootstrap.github,
                      size: 30,
                    ),
                    onPressed: () async {
                      await launchUrl(
                          Uri.parse('https://github.com/AliNajafzadeh7916'),
                          mode: LaunchMode.externalApplication);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const SizedBox(width: 15),
                Neumorphic(
                  style: NeumorphicStyle(
                    color: Colors.white,
                    shadowDarkColor: Colors.black87,
                    depth: 6,
                    intensity: 0.8,
                    boxShape:
                        NeumorphicBoxShape.roundRect(BorderRadius.circular(40)),
                  ),
                  child: Container(
                    height: 70,
                    width: 70,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black, width: 2),
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(40),
                      child: Image.asset(
                        'assets/images/DevTester.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'مصطفی اله‌پور',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'آزمایشگر نرم‌افزار ( Tester qa )',
                      style: TextStyle(fontSize: 13),
                    ),
                  ],
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: IconButton(
                    tooltip: 'Github',
                    icon: const Icon(
                      Bootstrap.github,
                      size: 30,
                    ),
                    onPressed: () async {
                      await launchUrl(
                          Uri.parse('https://github.com/mostafaallahpour'),
                          mode: LaunchMode.externalApplication);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const SizedBox(width: 15),
                Neumorphic(
                  style: NeumorphicStyle(
                    color: Colors.white,
                    shadowDarkColor: Colors.black87,
                    depth: 6,
                    intensity: 0.8,
                    boxShape:
                        NeumorphicBoxShape.roundRect(BorderRadius.circular(40)),
                  ),
                  child: Container(
                    height: 70,
                    width: 70,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black, width: 2),
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(40),
                      child: Image.asset(
                        'assets/images/DevUiUx.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'مهرداد نیکی',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'طراح رابط و تجربه کاربری ( Figma )',
                      style: TextStyle(fontSize: 13),
                    ),
                  ],
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: IconButton(
                    tooltip: 'Github',
                    icon: const Icon(
                      Bootstrap.github,
                      size: 30,
                    ),
                    onPressed: () async {
                      await launchUrl(Uri.parse('https://github.com'),
                          mode: LaunchMode.externalApplication);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              width: MediaQuery.of(context).size.width - 50,
              margin: const EdgeInsets.only(bottom: 20, top: 5),
              decoration: DottedDecoration(
                strokeWidth: 2,
                shape: Shape.line,
                linePosition: LinePosition.bottom,
                color: Colors.black,
              ),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(10, 0, 20, 10),
              child: Row(
                children: [
                  Icon(
                    Iconsax.device_message_outline,
                    size: 30,
                  ),
                  SizedBox(width: 5),
                  Text(
                    'چند کلامی از زبان توسعه دهندگان ',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                children: [
                  Text(
                    '● ما یه تیم دوستانه هستیم که بر اساس علاقه مشترک‌مون به توسعه نرم‌افزار و تجربه‌ای که در پروژه‌های مشابه داشتیم، تصمیم گرفتیم تا این برنامه رو پیاده سازی کنیم. از همون  اول هدف ما ارائه‌ی راه‌حلی بود که نه تنها مشکلات موجود رو برطرف کنه، بلکه امکانات و ویژگی‌های جدیدی رو به کاربران ارائه بده که تجربه کاربری بهتری هم داشته باشه.',
                    style: TextStyle(height: 1.7),
                  ),
                  Text(
                    '● ما به آینده‌ ی روشن و پربار برای این پروژه باور داریم و همچنان به تلاش برای بهبود و افزودن ویژگی‌های جدید ادامه میدیم. از اینکه به ما اعتماد کردین و از این برنامه استفاده می‌کنین، خیلی خیلی تشکر میکنیم و امیدواریم که بتونیم همچنان انتظارات شما رو برآورده کنیم.',
                    style: TextStyle(height: 1.7),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 50)
          ],
        ),
      ),
      bottomSheet: Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text.rich(
              textDirection: TextDirection.ltr,
              TextSpan(
                children: [
                  const TextSpan(
                    text: 'Made with ',
                  ),
                  WidgetSpan(
                    alignment: PlaceholderAlignment.middle,
                    child: Lottie.asset(
                      'assets/lottie/heart.json',
                      height: 25,
                      width: 25,
                    ),
                  ),
                  const TextSpan(
                    text: ' in ',
                  ),
                  const TextSpan(
                    text: 'Torshiz Green Cedar',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0XFFE32867),
                    ),
                  ),
                  WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 3),
                        child: Image(
                          image: AssetImage('assets/images/Sarv.png'),
                          height: 22,
                          width: 22,
                        ),
                      )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
