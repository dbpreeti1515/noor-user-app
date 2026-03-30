import 'dart:developer';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/data/notificationSection/notification_service.dart';
import 'package:seer_app/features/common/banner_section/controllers/banner_controller.dart';
import 'package:seer_app/features/common/common_controllers/connectivity_controller.dart';
import 'package:seer_app/features/common/common_controllers/current_user_controller.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/controllers/market_dashboard_controller.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/controllers/market_product_detail_controller.dart';
import 'package:seer_app/features/profile/controller/language_controller.dart';
import 'package:seer_app/l10n/arb/app_localizations.dart';
import 'package:seer_app/utils/components/internet_check/internet_check_wrapper.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/routes/app_routes.dart';
import 'package:seer_app/data/datasources/local/storage_utility.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  await GetStorage.init();
  await AppLocalStorage.init('seer_app');
  Get.put(LanguageController());
  Get.put(ConnectivityController(), permanent: true);
  Get.put(BannerController());
  Get.put(CurrentUserController());
  Get.put(MarketDashboardController());
  Get.put(MarketProductDetailController());

  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  // Initializing notifications
  final notificationService = NotificationService();
  await notificationService.initialize();
  await notificationService.requestPermission();
  notificationService.getToken();

  String? token = await FirebaseMessaging.instance.getToken();
  log("Firebase Token----------------$token");

  String? device_token = await UserPreferences().getAccessToken();
  log("Device Token----------------$device_token");

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final languageController = Get.put(LanguageController());

    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom],
    );

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    return Obx(
      () => MaterialApp.router(
        title: "Seer-app",
        debugShowCheckedModeBanner: false,
        routerConfig: AppRouter.router,
        builder: (context, child) {
          return InternetCheckWrapper(child: child ?? const SizedBox.shrink());
        },
        locale: languageController.appLocale.value,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en'), Locale('ar'), Locale('ur')],
        theme: ThemeData(
          scaffoldBackgroundColor: AppColor.primaryColor1,
          progressIndicatorTheme: ProgressIndicatorThemeData(
            color: AppColor.greenText,
          ),
          colorScheme: const ColorScheme.light(
            primary: AppColor.primaryColor1,
            onPrimary: Colors.white,
          ),
          textSelectionTheme: const TextSelectionThemeData(
            cursorColor: Colors.green,
            selectionColor: Color(0x5532CD32),
            selectionHandleColor: Colors.green,
          ),
        ),
      ),
    );
  }
}
