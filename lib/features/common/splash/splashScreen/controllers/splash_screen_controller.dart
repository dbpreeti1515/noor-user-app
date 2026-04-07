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
      final String? selectedRole = await _userPreferences.getSelectedRole();

      if (!context.mounted) {
        return;
      }

      if (isFirstTime) {
        await _userPreferences.setIsFirstTime(false);
        if (context.mounted) {
          context.pushReplacementNamed(RouteConstants.animationOnboarding);
        }
      } else if (userId != null && userId.isNotEmpty) {
        if (selectedRole == 'customer') {
          context.pushReplacement(RouteConstants.customerhomescreen);
        } else if (selectedRole == 'company_driver') {
          context.pushReplacement(AppRoutes.driverBookingScreen);
        } else if (selectedRole == 'single_driver') {
          context.pushReplacement(AppRoutes.sdHomeScreen);
        } else {
          context.pushReplacementNamed(RouteConstants.animationOnboarding);
        }
      } else {
        context.pushReplacementNamed(RouteConstants.animationOnboarding);
      }
      //  else {
      //   if (selectedRole == 'customer') {
      //     context.pushReplacement(RouteConstants.customerLogin);
      //   } else if (selectedRole == 'company_driver') {
      //     context.pushReplacement(RouteConstants.driverLogin);
      //   } else if (selectedRole == 'single_driver') {
      //     context.pushReplacement(RouteConstants.sdLogin);
      //   } else {
      //     context.pushReplacement(RouteConstants.roleSelection);
      //   }
      // }
    });
  }
}
