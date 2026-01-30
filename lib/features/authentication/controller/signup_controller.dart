import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phone_form_field/phone_form_field.dart';

class SignupController extends GetxController {
  //----------------variables/contr----------------
  final isChecked = false.obs;
  final isObscure = true.obs;
  final isConfirmObscure = true.obs;
  final emailController = TextEditingController();
  final phoneController = PhoneController(
    initialValue: PhoneNumber(isoCode: IsoCode.IN, nsn: ''),
  );
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  //--------------------helper function-------------
  toggleCheckbox() {
    isChecked.value = !isChecked.value;
  }

  togglePasswordVisibility() {
    isObscure.value = !isObscure.value;
  }

  toggleConfirmPasswordVisibility() {
    isConfirmObscure.value = !isConfirmObscure.value;
  }

  //-----------------------dispose------------------

  clearControllers() {
    emailController.clear();
    passwordController.clear();
    phoneController.value = const PhoneNumber(isoCode: IsoCode.IN, nsn: '');
    confirmPasswordController.clear();
  }
}
