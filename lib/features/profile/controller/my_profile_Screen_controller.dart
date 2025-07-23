import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class MyProfileScreenController extends GetxController {
  var isObscure = true.obs;
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  togglePasswordVisibility() {
    isObscure.value = !isObscure.value;
  }

  var pickedImage = Rxn<File>();

  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      pickedImage.value = File(picked.path);
    }
  }

  @override
  void onClose() {
    pickedImage.value = null;
    super.onClose();
  }

  @override
  void onInit() {
    pickedImage.value = null;
    super.onInit();
  }
}
