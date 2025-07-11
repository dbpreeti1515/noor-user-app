import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupController extends GetxController {
  //----------------variables/contr----------------
  final isChecked = false.obs;
  final isObscure = true.obs;
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  //--------------------helper function-------------
  toggleCheckbox() {
    isChecked.value = !isChecked.value;
  }

  togglePasswordVisibility() {
    isObscure.value = !isObscure.value;
  }

  //-----------------------dispose------------------
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
