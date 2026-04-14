import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/common/authentication/repositories/auth_repository.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';

// Controller managing the forgot password request flow
class CommonForgotPasswordController extends GetxController {
  //------------------------------------------properties----------------------------------
  final AuthRepository _authRepository = AuthRepository();

  //------------------------------------------variables & controllers---------------------
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController phoneController = TextEditingController();
  final RxString fullPhoneNumber = ''.obs;

  //------------------------------------------lifecycle methods---------------------------
  @override
  void onClose() {
    phoneController.dispose();
    super.onClose();
  }

  //------------------------------------------api call for forgot password----------------
  Future<bool> sendOtp(BuildContext context) async {
    if (!(formKey.currentState?.validate() ?? false)) return false;

    FullScreenLoader.show();
    try {
      final Map<String, String> data = {
        ApiParams.key.phoneNumber: fullPhoneNumber.value.trim(),
      };

      debugPrint("API Request: Forgot Password (Send OTP) | Data: $data");

      bool isSuccess = false;
      final response = await _authRepository.forgotPassword(data);
      if (!context.mounted) return false;

      isSuccess = ApiResponseHandler.handleResponse(
        response: response,
        context: context,
        onSuccess: (message, response) {
          // Success logic can be added here
        },
      );

      return isSuccess;
    } catch (e) {
      debugPrint("API Error: Forgot Password (Send OTP) | Exception: $e");
      return false;
    } finally {
      FullScreenLoader.stopLoading();
    }
  }

  //------------------------------------------clear / reset functions---------------------
  void clearController() {
    phoneController.clear();
    fullPhoneNumber.value = '';
  }
}
