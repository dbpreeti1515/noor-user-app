import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import '../repository/profile_repository.dart';

class ChangePasswordController extends GetxController {
  var isObscure = true.obs;
  var isObscurenewpass = true.obs;
  var isObscureConfirm = true.obs;
  final currentPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  togglePasswordVisibility() {
    isObscure.value = !isObscure.value;
  }

  toggleNewPasswordVisibility() {
    isObscurenewpass.value = !isObscurenewpass.value;
  }

  toggleConfirmPasswordVisibility() {
    isObscureConfirm.value = !isObscureConfirm.value;
  }

  // ****************** Dependencies ******************
  final ProfileRepository repo = ProfileRepository();

  // ****************** Api Calls ******************
  Future<void> updatePassword(BuildContext context) async {
    try {
      FullScreenLoader.show();

      final Map<String, String> data = {
        ApiParams.key.currentPassword: currentPasswordController.text.trim(),
        ApiParams.key.newPassword: newPasswordController.text.trim(),
      };

      final response = await repo.changePassword(data: data);

      if (context.mounted) {
        ApiResponseHandler.handleResponse(
          shouldShowSnackbar: true,
          successSnackbarHide: false,
          response: response,
          context: context,
          onSuccess: (message, _) async {
            if (context.mounted) {
              context.pop();
            }
            clearControllers();
          },
        );
      }
    } catch (e) {
      log(e.toString());
    } finally {
      FullScreenLoader.stopLoading();
    }
  }

  // ---------------------- clear Contrllers ----------------------
  void clearControllers() {
    currentPasswordController.clear();
    newPasswordController.clear();
    confirmPasswordController.clear();
    isObscure.value = true;
    isObscurenewpass.value = true;
    isObscureConfirm.value = true;
  }
}















