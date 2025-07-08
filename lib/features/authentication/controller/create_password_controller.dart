import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreatePasswordController extends GetxController {
  //------------------------------------var/controller------------------------------------
  var isObscure = false.obs;
  var isObscureConfirm = false.obs;
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  //------------------------------------methods------------------------------------
  toggleConfirmPasswordVisibility() {
    isObscureConfirm.value = !isObscureConfirm.value;
  }

  togglePasswordVisibility() {
    isObscure.value = !isObscure.value;
  }
}
