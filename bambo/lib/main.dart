import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get_time_ago/get_time_ago.dart';
import 'package:provider/provider.dart';

import 'Logic/Helpers/time_ago.dart';
import 'Logic/Providers/Connection/connection.dart';
import 'Logic/Providers/Route/routeProvider.dart';
import 'Logic/Providers/Theme/theme_provider.dart';
import 'Presentation/Screens/account.dart';
import 'Presentation/Screens/brand.dart';
import 'Presentation/Screens/brands.dart';
import 'Presentation/Screens/comment_product.dart';
import 'Presentation/Screens/comment_shop.dart';
import 'Presentation/Screens/develop.dart';
import 'Presentation/Screens/edit_info.dart';
import 'Presentation/Screens/edit_phone.dart';
import 'Presentation/Screens/edit_phone_otp.dart';
import 'Presentation/Screens/faq.dart';
import 'Presentation/Screens/info.dart';
import 'Presentation/Screens/intro.dart';
import 'Presentation/Screens/invite.dart';
import 'Presentation/Screens/my_shop.dart';
import 'Presentation/Screens/navigation.dart';
import 'Presentation/Screens/notifications.dart';
import 'Presentation/Screens/product.dart';
import 'Presentation/Screens/rate_product.dart';
import 'Presentation/Screens/rate_shop.dart';
import 'Presentation/Screens/reply_comment_shop.dart';
import 'Presentation/Screens/shop.dart';
import 'Presentation/Screens/shops.dart';
import 'Presentation/Screens/splash.dart';
import 'Presentation/Theme/theme.dart';
import 'Presentation/Screens/auth.dart';
import 'Presentation/Screens/update.dart';
import 'Presentation/Screens/add_shop.dart';
import 'Presentation/Screens/edit_password.dart';
import 'Presentation/Screens/my_shops.dart';
import 'Presentation/Screens/policy.dart';
import 'Presentation/Screens/privacy.dart';
import 'Presentation/Screens/sessions.dart';

Future main() async {
  //

  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations(
    [DeviceOrientation.portraitUp],
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
        ChangeNotifierProvider(create: (context) => ConnectionProvider()),
        ChangeNotifierProvider(create: (context) => RouteProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    GetTimeAgo.setDefaultLocale('fa');
    GetTimeAgo.setCustomLocaleMessages(
      'fa',
      CustomMessages(),
    ); // Sets the default locale to French
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarDividerColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );
    return Consumer2<ThemeProvider, ConnectionProvider>(
        builder: (
      context,
      themeProvider,
      connectionProvider,
      child,
    ) {
      return MaterialApp(
        builder: (context, child) {
          final MediaQueryData data = MediaQuery.of(context);
          return MediaQuery(
            data: data.copyWith(
              textScaler: TextScaler.noScaling,
              alwaysUse24HourFormat: true,
              navigationMode: NavigationMode.directional,
            ),
            child: EasyLoading.init()(context, child),
          );
        },
        themeMode: ThemeMode.light,
        theme: MyThemes.lightTheme,
        darkTheme: MyThemes.darkTheme,
        debugShowCheckedModeBanner: false,
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('fa', 'IR'),
          Locale('en', 'US'),
        ],
        locale: Locale('fa', 'IR'),
        initialRoute: SplashScreen.routeName,
        routes: {
          SplashScreen.routeName: (context) => const SplashScreen(),
          IntroScreen.routeName: (context) => const IntroScreen(),
          AuthScreen.routeName: (context) => const AuthScreen(),
          NavigationScreen.routeName: (context) => const NavigationScreen(),
          ShopScreen.routeName: (context) => const ShopScreen(),
          RateShopScreen.routeName: (context) => const RateShopScreen(),
          CommentShopScreen.routeName: (context) => const CommentShopScreen(),
          NotificationsScreen.routeName: (context) =>
              const NotificationsScreen(),
          UpdateScreen.routeName: (context) => const UpdateScreen(),
          AccountScreen.routeName: (context) => const AccountScreen(),
          DevelopScreen.routeName: (context) => const DevelopScreen(),
          EditInfoScreen.routeName: (context) => const EditInfoScreen(),
          EditPhoneScreen.routeName: (context) => const EditPhoneScreen(),
          EditPhoneOtpScreen.routeName: (context) => const EditPhoneOtpScreen(),
          FAQScreen.routeName: (context) => const FAQScreen(),
          PolicyScreen.routeName: (context) => const PolicyScreen(),
          MyShopsScreen.routeName: (context) => const MyShopsScreen(),
          AddShopScreen.routeName: (context) => const AddShopScreen(),
          PrivacyScreen.routeName: (context) => const PrivacyScreen(),
          EditPasswordScreen.routeName: (context) => const EditPasswordScreen(),
          InviteScreen.routeName: (context) => const InviteScreen(),
          MyShopScreen.routeName: (context) => const MyShopScreen(),
          ReplyCommentShopScreen.routeName: (context) =>
              const ReplyCommentShopScreen(),
          SessionScreen.routeName: (context) => const SessionScreen(),
          ProductScreen.routeName: (context) => const ProductScreen(),
          //

          RateProductScreen.routeName: (context) => const RateProductScreen(),
          CommentProductScreen.routeName: (context) =>
              const CommentProductScreen(),
          ShopsScreen.routeName: (context) => const ShopsScreen(),
          BrandsScreen.routeName: (context) => const BrandsScreen(),
          BrandScreen.routeName: (context) => const BrandScreen(),
          InfoScreen.routeName: (context) => const InfoScreen(),
        },
      );
    });
  }
}
