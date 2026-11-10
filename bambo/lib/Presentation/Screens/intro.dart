import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'auth.dart';
import 'package:page_view_dot_indicator/page_view_dot_indicator.dart';

class IntroScreen extends StatefulWidget {
  static const String routeName = '/intro';
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  //
  CarouselSliderController carouselController = CarouselSliderController();
  int currentIndex = 0;
  List introList = [
    {
      'image': 'assets/images/intro1.png',
      'title': 'نظرات شما مهم است!',
      'description':
          'با به اشتراک‌گذاری تجربیات و دیدگاه‌های خود، به دیگران کمک کنید تا با اطمینان بیشتر و آگاهی کامل‌تر بهترین انتخاب‌ها را داشته باشند.',
    },
    {
      'image': 'assets/images/intro2.png',
      'title': 'محصولات جدید را کشف کنید',
      'description':
          'محصولات متنوع را کاوش کنید و با مشاهده نظرات و تجربیات دیگران، تصمیمات هوشمندانه‌تری بگیرید.',
    },
    {
      'image': 'assets/icon/logo_h_light.png',
      'imageCaption':
          'تجربه خرید یا فروش خود را بهبود دهید. در "بامبو"، همه چیز به شفافیت و تعامل بستگی دارد!',
      'title': 'شروع به اشتراک‌گذاری کنید!',
      'description':
          'حالا که آماده‌اید، وارد حساب کاربری خود به عنوان فروشنده یا خریدار شوید یا ثبت‌نام کنید و تجربه‌های خود را به اشتراک بگذارید.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          fit: StackFit.expand,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CarouselSlider(
                  carouselController: carouselController,
                  options: CarouselOptions(
                    height: MediaQuery.of(context).size.height * 0.7,
                    viewportFraction: 1,
                    initialPage: currentIndex,
                    enableInfiniteScroll: false,
                    scrollDirection: Axis.horizontal,
                    onPageChanged: (index, reason) {
                      setState(() {
                        currentIndex = index;
                      });
                    },
                  ),
                  items: introList.map((data) {
                    return Builder(
                      builder: (BuildContext context) {
                        return Column(
                          children: [
                            introList.indexOf(data) == 2
                                ? SizedBox(
                                    height: MediaQuery.of(context).size.width *
                                        0.95,
                                    width: MediaQuery.of(context).size.width *
                                        0.60,
                                    child: Column(
                                      children: [
                                        Spacer(),
                                        Image.asset(
                                          data['image'],
                                        ),
                                        SizedBox(height: 10),
                                        Text(
                                          data['imageCaption'],
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: 20,
                                          ),
                                        ),
                                        Spacer(flex: 2),
                                      ],
                                    ),
                                  )
                                : Image.asset(
                                    data['image'],
                                    height: MediaQuery.of(context).size.width *
                                        0.95,
                                    width: MediaQuery.of(context).size.width *
                                        0.95,
                                  ),
                            SizedBox(height: 20),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 50),
                              child: Text(
                                data['title'],
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            SizedBox(height: 10),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 60),
                              child: Text(
                                data['description'],
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Color(0xFF454746),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  }).toList(),
                ),
                SizedBox(height: 80),
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                PageViewDotIndicator(
                  currentItem: currentIndex,
                  count: 3,
                  unselectedColor: Colors.black12,
                  selectedColor: Theme.of(context).primaryColor,
                  size: const Size(30, 10),
                  unselectedSize: const Size(10, 10),
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  padding: EdgeInsets.zero,
                  alignment: Alignment.center,
                  fadeEdges: false,
                  boxShape: BoxShape.rectangle, //defaults to circle
                  borderRadius:
                      BorderRadius.circular(20), //only for rectangle shape
                ),
                SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.fromLTRB(30, 0, 30, 15),
                  child: Row(
                    children: [
                      Expanded(
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor:
                                Theme.of(context).colorScheme.primary,
                          ),
                          onPressed: currentIndex == 2
                              ? () {
                                  Navigator.pushReplacementNamed(
                                      context, AuthScreen.routeName);
                                }
                              : () {
                                  carouselController.nextPage();
                                },
                          child: Text(
                            currentIndex == 2 ? 'ورود به برنامه' : 'ادامه',
                            style: TextStyle(
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(30, 0, 30, 30),
                  child: Row(
                    children: [
                      Expanded(
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor:
                                Theme.of(context).colorScheme.primary.withAlpha(50),
                            foregroundColor:
                                Theme.of(context).colorScheme.primary,
                          ),
                          onPressed: currentIndex != 0
                              ? () {
                                  carouselController.previousPage();
                                }
                              : () {
                                  carouselController.animateToPage(
                                    2,
                                  );
                                },
                          child: Text(
                            currentIndex != 0 ? 'برگشت به قبلی' : 'رد شدن',
                            style: TextStyle(
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
