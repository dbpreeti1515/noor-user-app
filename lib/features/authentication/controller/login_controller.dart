import 'package:flutter/widgets.dart';
import 'package:get/state_manager.dart';
import 'package:phone_form_field/phone_form_field.dart';

class LoginController extends GetxController {
  //------------------------------var/control-----------
  var isObscure = true.obs;
  var isChecked = false.obs;
  PhoneController phoneController = PhoneController(
    initialValue: PhoneNumber(isoCode: IsoCode.IN, nsn: ''),
  );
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
    phoneController.value = const PhoneNumber(isoCode: IsoCode.IN, nsn: '');
    passwordController.clear();
  }
}
