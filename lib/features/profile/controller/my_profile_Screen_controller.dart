import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyProfileScreenController extends GetxController {
  var isObscure = true.obs;
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  togglePasswordVisibility() {
    isObscure.value = !isObscure.value;
  }
}
 