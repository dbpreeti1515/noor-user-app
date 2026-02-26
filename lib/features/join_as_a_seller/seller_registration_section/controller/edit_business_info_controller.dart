import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:seer_app/utils/components/dateFormater/date_input_controller.dart';
import 'package:seer_app/utils/components/textfields/custom_dropdown.dart';

class EditBusinessInfoController extends GetxController {
  // ************************* TextEditingControllers *************************
  final TextEditingController shopNameController = TextEditingController();
  final TextEditingController businessEmailController = TextEditingController();
  final ExpandedDropdownController dropdownController =
      ExpandedDropdownController();
  final TextEditingController vatRegistrationNumberController =
      TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController streetController = TextEditingController();
  final TextEditingController postCodeController = TextEditingController();
  final PhoneController phoneNumberController = PhoneController(
    initialValue: PhoneNumber(isoCode: IsoCode.IN, nsn: ''),
  );
  final TextEditingController nationalIdController = TextEditingController();
  final TextEditingController taxIdentificationNumberController =
      TextEditingController();
  final dateController = DateInputController();

  // ************************* Variables *************************
  final isChecked = false.obs;
  // final identityImages = <File>[].obs;
  final Rx<File?> identityImages = Rx<File?>(null);
  final Rx<File?> businessLogo = Rx<File?>(null);

  // ************************* Functions *************************
  Future<void> pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      identityImages.value = File(pickedFile.path);
    }
  }

  Future<void> pickbusinessLogo() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      businessLogo.value = File(picked.path);
    }
  }

  void toggleCheckbox() {
    isChecked.value = !isChecked.value;
  }

  void removeImage() {
    identityImages.value = null;
  }

  void removeBusinessLogoImage() {
    businessLogo.value = null;
  }

  // ************************* clear Controllers *************************
  void clearControllers() {
    businessEmailController.clear();
    shopNameController.clear();
    vatRegistrationNumberController.clear();
    cityController.clear();
    streetController.clear();
    postCodeController.clear();
    phoneNumberController.value = PhoneNumber(isoCode: IsoCode.IN, nsn: '');
    nationalIdController.clear();
    taxIdentificationNumberController.clear();
    dropdownController.valueSelected.value = '';
    isChecked.value = false;
    identityImages.value = null;
    businessLogo.value = null;
  }

  // ************************* Repo *************************
  // final SellerRegistrationRepo _repo = SellerRegistrationRepo();

  // ************************* Api Call *************************
}
