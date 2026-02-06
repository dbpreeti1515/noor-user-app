import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:seer_app/data/datasources/local/user_prefrence.dart';
import 'package:seer_app/features/profile/controller/language_controller.dart';
import 'package:seer_app/l10n/arb/app_localizations.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/routes/app_routes.dart';
import 'package:seer_app/data/datasources/local/storage_utility.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  await AppLocalStorage.init('seer_app');
  Get.put(LanguageController());

  // Print Bearer Token
  final userPreferences = UserPreferences();
  final token = await userPreferences.getAccessToken();
  log("Bearer Token: $token");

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

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final languageController = Get.find<LanguageController>();
    return Obx(
      () => MaterialApp.router(
        title: "Seer-app",
        debugShowCheckedModeBanner: false,
        routerConfig: AppRouter.router,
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
          colorScheme: const ColorScheme.light(
            primary: AppColor.primaryColor1,
            onPrimary: Colors.white,
          ),
          textSelectionTheme: const TextSelectionThemeData(
            cursorColor: Colors.green, // blinking line
            selectionColor: Color(0x5532CD32), // highlight bg
            selectionHandleColor: Colors.green, // drag handles
          ),
        ),
        // theme: ThemeData(
        //   scaffoldBackgroundColor: AppColor.primaryColor1,
        //   colorScheme: const ColorScheme.light(
        //     primary: AppColor.primaryColor1,
        //     onPrimary: Colors.white,
        //   ),
        //   bottomSheetTheme: const BottomSheetThemeData(
        //     dragHandleColor: Colors.black,
        //   ),
        // ),
      ),
    );
  }
}
