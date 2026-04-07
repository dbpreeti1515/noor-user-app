import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/features/company_driver/data/repositories/auth_repository.dart';

import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';

class CreatePasswordController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();

  //------------------------------------var/controller------------------------------------
  var isObscure = true.obs;
  var isObscureConfirm = true.obs;
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  //------------------------------------methods------------------------------------
  toggleConfirmPasswordVisibility() {
    isObscureConfirm.value = !isObscureConfirm.value;
  }

  @override
  void onClose() {
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  togglePasswordVisibility() {
    isObscure.value = !isObscure.value;
  }

  void clearControllers() {
    newPasswordController.clear();
    confirmPasswordController.clear();
  }

  Future<bool> resetPassword(String phoneNumber, BuildContext context) async {
    FullScreenLoader.show();
    try {
      final Map<String, String> data = {
        ApiParams.key.phoneNumber: phoneNumber,
        ApiParams.key.password: confirmPasswordController.text.trim(),
      };

      bool forgetPasswordSuccess = false;
      forgetPasswordSuccess = ApiResponseHandler.handleResponse(
        response: await _authRepository.resetPassword(data),
        context: context,
        onSuccess: (message, response) {
          return true;
        },
      );

      return forgetPasswordSuccess;
    } catch (e) {
      return false;
    } finally {
      FullScreenLoader.stopLoading();
    }
  }
}













