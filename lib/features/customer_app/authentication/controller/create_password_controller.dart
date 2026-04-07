import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/customer_app/authentication/repositories/auth_repository.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';

// Controller managing the password creation and reset flow
class CreatePasswordController extends GetxController {
  //------------------------------------------properties----------------------------------
  final AuthRepository _authRepository = AuthRepository();

  //------------------------------------------variables & controllers---------------------
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final RxBool isObscure = true.obs;
  final RxBool isObscureConfirm = true.obs;
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  //------------------------------------------lifecycle methods---------------------------
  @override
  void onClose() {
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  //------------------------------------------ui related methods--------------------------
  void togglePasswordVisibility() => isObscure.value = !isObscure.value;
  void toggleConfirmPasswordVisibility() =>
      isObscureConfirm.value = !isObscureConfirm.value;

  //------------------------------------------api call for reset password-----------------
  Future<bool> resetPassword(BuildContext context, String phoneNumber) async {
    FullScreenLoader.show();
    try {
      final Map<String, String> data = {
        ApiParams.key.phoneNumber: phoneNumber,
        ApiParams.key.password: newPasswordController.text.trim(),
        ApiParams.key.passwordConfirmation:
            confirmPasswordController.text.trim(),
      };

      debugPrint("API Request: Reset Password | Data: $data");

      bool isSuccess = false;
      final response = await _authRepository.resetPassword(data);

      if (!context.mounted) return false;

      isSuccess = ApiResponseHandler.handleResponse(
        response: response,
        context: context,
        onSuccess: (message, response) => clearText(),
      );

      return isSuccess;
    } catch (e) {
      debugPrint("API Error: Reset Password | Exception: $e");
      return false;
    } finally {
      FullScreenLoader.stopLoading();
    }
  }

  //------------------------------------------clear / reset functions---------------------
  void clearText() {
    newPasswordController.clear();
    confirmPasswordController.clear();
  }
}








