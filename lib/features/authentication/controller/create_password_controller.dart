import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/authentication/repositories/auth_repository.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';

class CreatePasswordController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();

  //------------------------------------var/controller------------------------------------
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  var isObscure = true.obs;
  var isObscureConfirm = true.obs;
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  //------------------------------------methods------------------------------------
  toggleConfirmPasswordVisibility() {
    isObscureConfirm.value = !isObscureConfirm.value;
  }

  togglePasswordVisibility() {
    isObscure.value = !isObscure.value;
  }

  //------------------------------------------api call for reset password------------------
  Future<bool> resetPassword(BuildContext context, String phoneNumber) async {
    FullScreenLoader.show();
    try {
      final Map<String, String> data = {
        ApiParams.key.phoneNumber: phoneNumber,
        ApiParams.key.password: newPasswordController.text.trim(),
        ApiParams.key.passwordConfirmation:
            confirmPasswordController.text.trim(),
      };
      debugPrint(
        "data is -----------------reset password----------------$data",
      );
      bool isSuccess = false;
      final response = await _authRepository.resetPassword(data);
      if (!context.mounted) return false;
      isSuccess = ApiResponseHandler.handleResponse(
        response: response,
        context: context,
        onSuccess: (message, response) {
          clearText();
        },
      );
      return isSuccess;
    } catch (e) {
      debugPrint("error is -----------------reset password----------------$e");
      return false;
    } finally {
      FullScreenLoader.stopLoading();
    }
  }

  //---------------clear text fields------------------
  void clearText() {
    newPasswordController.clear();
    confirmPasswordController.clear();
  }
}
