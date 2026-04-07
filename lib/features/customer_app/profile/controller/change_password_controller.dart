import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/utils/components/snackbar/app_snackbar.dart';
import 'package:seer_app/features/customer_app/profile/repository/profile_repo.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';

// Controller managing the password update flow for the user profile
class ChangePasswordController extends GetxController {
  //------------------------------------------properties----------------------------------
  final ProfileRepo repo = ProfileRepo();
  final TextEditingController currentPasswordController =
      TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  //------------------------------------------variables & observables---------------------
  final RxBool isObscure = true.obs;
  final RxBool isObscurenewpass = true.obs;
  final RxBool isObscureConfirm = true.obs;

  //------------------------------------------lifecycle methods---------------------------
  @override
  void onClose() {
    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  //------------------------------------------ui related methods--------------------------
  void togglePasswordVisibility() {
    isObscure.value = !isObscure.value;
  }

  void toggleNewPasswordVisibility() {
    isObscurenewpass.value = !isObscurenewpass.value;
  }

  void toggleConfirmPasswordVisibility() {
    isObscureConfirm.value = !isObscureConfirm.value;
  }

  //------------------------------------------api call functions--------------------------
  Future<void> updatePassword(BuildContext context) async {
    try {
      FullScreenLoader.show();
      final Map<String, String> data = {
        ApiParams.key.currentPassword: currentPasswordController.text.trim(),
        ApiParams.key.newPassword: newPasswordController.text.trim(),
      };

      final response = await repo.updatePassword(data);
      if (context.mounted) {
        ApiResponseHandler.handleResponse(
          response: response,
          context: context,
          onSuccess: (message, _) async {
            if (context.mounted) {
              context.pop();
              AppSnackBar.showSnackbar(context: context, title: message);
            }
            clearControllers();
          },
        );
      }
    } catch (e) {
      debugPrint("API Error: updatePassword | $e");
    } finally {
      FullScreenLoader.stopLoading();
    }
  }

  //------------------------------------------clear / reset functions---------------------
  void clearControllers() {
    currentPasswordController.clear();
    newPasswordController.clear();
    confirmPasswordController.clear();
    isObscure.value = true;
    isObscurenewpass.value = true;
    isObscureConfirm.value = true;
  }
}








