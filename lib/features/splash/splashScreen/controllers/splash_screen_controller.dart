import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/data/datasources/local/user_prefrence.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class SplashScreenController extends GetxController {
  final UserPreferences _userPreferences = UserPreferences();

  void startSplashTimer(BuildContext context) {
    Timer(const Duration(milliseconds: 3500), () async {
      final bool isFirstTime = await _userPreferences.getIsFirstTime();
      final String? driverId = await _userPreferences.getDriverId();

      if (!context.mounted) {
        return;
      }

      if (isFirstTime) {
        await _userPreferences.setIsFirstTime(false);

        context.pushReplacementNamed(RouteConstants.animationOnboarding);
        debugPrint("isFirstTime is -----------111111111111------$isFirstTime");
      } else if (driverId != null && driverId.isNotEmpty) {
        context.pushReplacementNamed(RouteConstants.homescreen);
        debugPrint("driverId is ----------22222222222222222-------$driverId");
      } else {
        context.pushReplacementNamed(RouteConstants.signup);
        debugPrint(
          "driverId is -------333333333333333333333----------$driverId",
        );
      }
    });
  }
}
