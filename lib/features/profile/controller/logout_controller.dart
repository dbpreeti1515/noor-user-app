import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/data/datasources/local/user_prefrence.dart';
import 'package:seer_app/features/authentication/repositories/auth_repository.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/features/common/common_controllers/current_user_controller.dart';
import 'package:seer_app/features/profile/controller/myprofile_screen_controller.dart';

class LogoutController extends GetxController {
  final UserPreferences _userPreferences = UserPreferences();
  var isLoading = false.obs;
  AuthRepository authRepository = AuthRepository();

  Future<void> logout(BuildContext context) async {
    try {
      isLoading.value = true;
      String? userId = await _userPreferences.getUserId();

      if (userId == null) {
        debugPrint("Logout error: userId is null");
        return;
      }

      Map<String, String> body = {"userId": userId};

      ApiResponseHandler.handleResponse(
        response: await authRepository.logout(body),
        context: context,
        successSnackbarHide: true,
        shouldShowSnackbar: true,
        onSuccess: (message, response) async {
          await _userPreferences.clearAll();

          // Delete controllers to ensure fresh state upon re-login
          await Get.delete<CurrentUserController>(force: true);
          await Get.delete<MyProfileScreenController>(force: true);

          debugPrint("Logout successful -----------------------😎😎😎 ");

          if (context.mounted) {
            context.goNamed(RouteConstants.login);
          }
        },
        onError: (message, response) {
          debugPrint("Logout failed: $message");
        },
      );
    } catch (e) {
      debugPrint("Logout error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteAccount(BuildContext context) async {
    try {
      isLoading.value = true;
      await Get.delete<CurrentUserController>(force: true);
      await Get.delete<MyProfileScreenController>(force: true);
      await _userPreferences.clearAll();
      Get.deleteAll();
      if (context.mounted) {
        context.goNamed(RouteConstants.signup);
      }
      debugPrint("Delete account successful -----------------------😎😎😎 ");
    } catch (e) {
      debugPrint("Delete account error: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
