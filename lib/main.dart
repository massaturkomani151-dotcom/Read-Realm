import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_system/core/constants/app_assets.dart';
import 'package:library_system/core/providers/theme_provider.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_theme.dart';
import 'package:library_system/firebase_options.dart';
import 'package:library_system/pages/splash_page.dart';
import 'package:library_system/providers/auth_provider.dart';
import 'package:library_system/providers/profile_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
late SharedPreferences storage;
void main() async {
 WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  storage = await SharedPreferences.getInstance();
//  final pushNotificationService = PushNotificationService();
//   await pushNotificationService.initialize();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: AppAssets.languagePath,
      fallbackLocale: const Locale('en'),
      saveLocale: true,
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => ThemeProvider()..loadTheme(),
        ),

        ChangeNotifierProvider(
          create: (context) {
            return ProfileProvider();
          },
        ),
         ChangeNotifierProvider(
          create: (context) => AuthProvider(),
        ),
      ],
      child: ScreenUtilInit(
        designSize: AppSizes.deviceSize,
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          final themeProvider = context.watch<ThemeProvider>();
          return MaterialApp(
            navigatorKey: navigatorKey,
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeProvider.isDarkTheme
                ? ThemeMode.dark
                : ThemeMode.light,
            home: SplashPage(),
          );
        },
      ),
    );
  }
}
