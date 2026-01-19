import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class SplashScreenController extends GetxController {
  void startSplashTimer(BuildContext context) {
    Timer(Duration(milliseconds: 3500), () {
      context.pushReplacementNamed(RouteConstants.animationOnboarding);
    });
  }
}
