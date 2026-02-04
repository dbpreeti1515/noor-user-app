import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:seer_app/utils/components/textfields/custom_dropdown.dart';

class EditBusinessInfoController extends GetxController {
  // ************************* TextEditingControllers *************************
  final TextEditingController shopNameController = TextEditingController();
  final ExpandedDropdownController dropdownController =
      ExpandedDropdownController();
  final TextEditingController vatRegistrationNumberController =
      TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController streetController = TextEditingController();
  final TextEditingController postCodeController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController nationalIdController = TextEditingController();
  final TextEditingController taxIdentificationNumberController =
      TextEditingController();

  // ************************* Variables *************************
  final isChecked = false.obs;
  final images = <File>[].obs;

  // ************************* Functions *************************
  Future<void> pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      images.add(File(pickedFile.path));
    }
  }

  void toggleCheckbox() {
    isChecked.value = !isChecked.value;
  }

  void removeImage(int index) {
    images.removeAt(index);
  }

  // ************************* ListOfItems *************************

  final businessTypeOptions = [
    'Individual / Sole Proprietor',
    'Partnership',
    'Government Entity',
  ];

  // ************************* clear Controllers *************************
  void clearControllers() {
    shopNameController.clear();
    vatRegistrationNumberController.clear();
    cityController.clear();
    streetController.clear();
    postCodeController.clear();
    phoneNumberController.clear();
    nationalIdController.clear();
    taxIdentificationNumberController.clear();
    dropdownController.valueSelected.value = '';
    isChecked.value = false;
    images.clear();
  }
}
