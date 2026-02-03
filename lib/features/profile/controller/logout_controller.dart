import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/data/datasources/local/user_prefrence.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class LogoutController extends GetxController {
  final UserPreferences _userPreferences = UserPreferences();
  var isLoading = false.obs;

  Future<void> logout(BuildContext context) async {
    try {
      isLoading.value = true;

      //  Implement API logout call here when available
      // await AuthRepository().logout();

      await Future.delayed(const Duration(seconds: 1));

      await _userPreferences.clearAll();
      debugPrint("Logout successful -----------------------😎😎😎 ");

      if (context.mounted) {
        context.goNamed(RouteConstants.login);
      }
    } catch (e) {
      debugPrint("Logout error: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
