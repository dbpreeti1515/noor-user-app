// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/single_driver/authentication/repositories/auth_repository.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';
import 'package:seer_app/utils/components/snackbar/app_snackbar.dart';
import 'package:seer_app/utils/constants/enum.dart';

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
      isSuccess = ApiResponseHandler.handleResponse(
        response: await _authRepository.resetPassword(data),
        context: context,

        onSuccess: (message, response) {
          clearText();
        },
      );
      return isSuccess;
    } catch (e) {
      AppSnackBar.showSnackbar(
        context: context,
        title: 'Error',
        message: 'Something went wrong. Please try again.',
        type: SnackbarType.error,
      );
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















