import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class SplashScreenController extends GetxController {
  final UserPreferences _userPreferences = UserPreferences();

  void startSplashTimer(BuildContext context) {
    Timer(const Duration(milliseconds: 3500), () async {
      final bool isFirstTime = await _userPreferences.getIsFirstTime();
      final String? userId = await _userPreferences.getUserId();

      if (!context.mounted) {
        return;
      }

      if (isFirstTime) {
        await _userPreferences.setIsFirstTime(false);

        if (context.mounted) {
          context.pushReplacementNamed(RouteConstants.animationOnboarding);
          debugPrint(
            "isFirstTime is -----------111111111111------$isFirstTime",
          );
        }
      } else if (userId != null && userId.isNotEmpty) {
        context.pushReplacementNamed(RouteConstants.homescreen);
        debugPrint("userId is ----------22222222222222222-------$userId");
      } else {
        context.pushReplacementNamed(RouteConstants.signup);
        debugPrint("userId is -------333333333333333333333----------$userId");
      }
    });
  }
}
