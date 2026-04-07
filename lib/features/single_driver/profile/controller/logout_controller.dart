import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/features/single_driver/authentication/repositories/auth_repository.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class LogoutController extends GetxController {
  final UserPreferences _userPreferences = UserPreferences();
  final AuthRepository authRepository = AuthRepository();
  RxBool isLoading = false.obs;

  Future<void> logout(BuildContext context) async {
    try {
      isLoading.value = true;

      String? driverId = await _userPreferences.getDriverId();

      if (driverId != null) {
        Map<String, String> body = {"userId": driverId};
        ApiResponseHandler.handleResponse(
          response: await authRepository.logout(body),
          successSnackbarHide: true,
          shouldShowSnackbar: true,
          onSuccess: (message, response) {
            debugPrint("Logout API success");
          },
          onError: (message, response) {
            debugPrint("Logout API failed: $message");
          },
        );
      } else {
        debugPrint("DriverId not found, skipping API logout");
      }
    } catch (e) {
      debugPrint("Logout API error: $e");
    } finally {
      await _userPreferences.clearAll();
      Get.deleteAll();
      debugPrint("User logged out locally ðŸ˜Ž");
      if (context.mounted) {
        context.goNamed(AppRoutes.sdLogin);
      }
      isLoading.value = false;
    }
  }

  Future<void> deleteAccount(BuildContext context) async {
    try {
      isLoading.value = true;
      await _userPreferences.clearAll();
      Get.deleteAll();
      if (context.mounted) {
        context.goNamed(AppRoutes.signup);
      }
      debugPrint(
        "Delete account successful -----------------------ðŸ˜ŽðŸ˜ŽðŸ˜Ž ",
      );
    } catch (e) {
      debugPrint("Delete account error: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
