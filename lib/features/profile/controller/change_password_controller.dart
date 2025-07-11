import 'package:flutter/material.dart';
import 'package:get/get.dart';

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
}
