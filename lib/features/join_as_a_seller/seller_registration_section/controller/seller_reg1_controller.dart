import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:seer_app/utils/components/dateFormater/date_input_controller.dart';

class SellerReg1Controller extends GetxController {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final dateController = DateInputController();

  var pickedImage = Rxn<File>();

  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      pickedImage.value = File(picked.path);
    }
  }

  @override
  void dispose() {
    super.dispose();
    nameController.clear();
    dateController.textEditingController.clear();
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
