import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:seer_app/features/common/splash/splashScreen/controllers/splash_screen_controller.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_json.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenViewState();
}

class _SplashScreenViewState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    final controller = Get.put(SplashScreenController());
    controller.startSplashTimer(context);
  }

  @override
  Widget build(BuildContext context) {
    // final width = MediaQuery.sizeOf(context).width;
    //-----------this line for an appbar colour----------------
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      body: Center(child: Lottie.asset(AppJson.seerAnimation)),
    );
  }
}




