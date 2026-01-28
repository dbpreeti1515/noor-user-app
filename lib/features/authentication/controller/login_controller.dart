import 'package:flutter/widgets.dart';
import 'package:get/state_manager.dart';

class LoginController extends GetxController {
  //------------------------------var/control-----------
  var isObscure = true.obs;
  var isChecked = false.obs;
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  //------------------------------helper func-----------
  void togglePasswordVisibility() {
    isObscure.value = !isObscure.value;
  }

  void toggleCheckbox() {
    isChecked.value = !isChecked.value;
  }

  //-------------------------- Clear Controllers--------------------------
  void clearControllers() {
    phoneController.clear();
    passwordController.clear();
  }
}
