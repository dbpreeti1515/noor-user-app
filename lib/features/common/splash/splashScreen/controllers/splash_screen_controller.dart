import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/utils/constants/enum.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class SplashScreenController extends GetxController {
  final UserPreferences _userPreferences = UserPreferences();

  void startSplashTimer(BuildContext context) {
    Timer(const Duration(milliseconds: 3500), () async {
      final bool isFirstTime = await _userPreferences.getIsFirstTime();
      final String? userId =
          await _userPreferences.getUserId() ??
          await _userPreferences.getDriverId();
      final String? role = _userPreferences.getRoleSync();

      if (!context.mounted) {
        return;
      }

      if (isFirstTime) {
        await _userPreferences.setIsFirstTime(false);
        if (context.mounted) {
          context.pushReplacementNamed(RouteConstants.animationOnboarding);
        }
      } else if (userId != null && userId.isNotEmpty) {
        if (role == UserType.customer.name) {
          context.goNamed(RouteConstants.customerhomescreen);
        } else if (role == UserType.driver.name) {
          context.goNamed(RouteConstants.driverbottomBar);
        } else if (role == UserType.company.name) {
          context.goNamed(RouteConstants.companybottomBar);
        } else {
          context.goNamed(RouteConstants.animationOnboarding);
        }
      } else {
        context.goNamed(RouteConstants.animationOnboarding);
      }
    });
  }
}
