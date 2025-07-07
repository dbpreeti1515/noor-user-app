import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/features/splash/splashScreen/controllers/splash_screen_controller.dart';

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
    final width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: const Color.fromRGBO(0, 37, 56, 1),
      body: Center(
        child: SizedBox(
          width: width * 0.35,
          height: width * 0.35,
          child: Text(
            "seer-app",
            style: TextStyle(
              fontSize: width * 0.05,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
