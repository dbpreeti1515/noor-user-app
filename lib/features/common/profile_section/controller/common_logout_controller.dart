import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/data/services/chat_service.dart';
import 'package:seer_app/data/services/socket/socket_service.dart';
import 'package:seer_app/features/common/authentication/repositories/auth_repository.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/features/common/common_controllers/current_user_controller.dart';
import 'package:seer_app/features/common/profile_section/controller/common_myprofile_screen_controller.dart';

// Controller managing the user logout and account deletion processes
class CommonLogoutController extends GetxController {
  //------------------------------------------properties----------------------------------
  final UserPreferences _userPreferences = UserPreferences();
  final AuthRepository authRepository = AuthRepository();
  final SocketService _service = SocketService();
  final ChatService _chatService = ChatService();

  //------------------------------------------variables & observables---------------------
  final RxBool isLoading = false.obs;

  //------------------------------------------api call functions--------------------------
  Future<void> logout(BuildContext context) async {
    try {
      isLoading.value = true;
      final String? userId = await _userPreferences.getUserId();

      if (userId == null) {
        debugPrint("Logout error: userId is null");
        return;
      }
      _chatService.disconnect();
      _service.disconnect();

      final Map<String, String> body = {"userId": userId};
      final response = await authRepository.logout(body);

      if (!context.mounted) {
        return;
      }

      ApiResponseHandler.handleResponse(
        response: response,
        context: context,
        successSnackbarHide: true,
        shouldShowSnackbar: true,
        onSuccess: (message, response) async {
          await _userPreferences.clearAll();
          Get.deleteAll();
          SocketService().dispose();
          ChatService().dispose();
          debugPrint("Logout successful -----------------------😎 ");
          if (context.mounted) {
            context.goNamed(RouteConstants.animationOnboarding);
          }
        },
        onError: (message, response) {
          debugPrint("Logout failed: $message");
        },
      );
    } catch (e) {
      await _userPreferences.clearAll();
      Get.deleteAll();
      debugPrint("User logged out locally ---------------- 😎");
      if (context.mounted) {
        context.goNamed(RouteConstants.animationOnboarding);
      }
      isLoading.value = false;
      debugPrint("API Error: logout | $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteAccount(BuildContext context) async {
    try {
      isLoading.value = true;
      await Get.delete<CurrentUserController>(force: true);
      await Get.delete<CommonMyCustomerProfileScreenController>(force: true);
      await _userPreferences.clearAll();

      Get.deleteAll();
      _chatService.disconnect();
      _service.disconnect();
      if (context.mounted) {
        context.goNamed(RouteConstants.animationOnboarding);
      }
      debugPrint("Delete account successful -----------------------😎😎😎 ");
    } catch (e) {
      debugPrint("API Error: deleteAccount | $e");
    } finally {
      isLoading.value = false;
    }
  }
}
