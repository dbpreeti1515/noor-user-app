import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/utils/Api%20Constants/api_params.dart';
import 'package:seer_app/utils/components/dateFormater/date_input_controller.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';
import 'package:seer_app/utils/components/textfields/custom_dropdown.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import '../repository/seller_registration_repo.dart';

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
  final SellerRegistrationRepo _repo = SellerRegistrationRepo();

  // ************************* Api Call *************************

  Future<void> submitSellerRegistration(BuildContext context) async {
    try {
      FullScreenLoader.show();
      // Format Date: dd-MM-yyyy to yyyy-MM-dd
      String dob = dateController.textEditingController.text;
      if (dob.isNotEmpty) {
        List<String> parts = dob.split('-');
        if (parts.length == 3) {
          dob = "${parts[2]}-${parts[1]}-${parts[0]}";
        }
      }

      final Map<String, dynamic> data = {
        ApiParams.key.businessEmail: businessEmailController.text,
        ApiParams.key.dateOfBirth: dob,
        ApiParams.key.bussinessShopName: shopNameController.text,
        ApiParams.key.bussinessType: dropdownController.valueSelected.value,
        ApiParams.key.vatRegistrationNumber:
            vatRegistrationNumberController.text,
        ApiParams.key.city: cityController.text,
        ApiParams.key.street: streetController.text,
        ApiParams.key.postalCode: postCodeController.text,
        ApiParams.key.bussinessPhoneNumber: phoneNumberController.value.nsn,
        ApiParams.key.nationalId: nationalIdController.text,
        ApiParams.key.taxIdentificationNumber:
            taxIdentificationNumberController.text,
        ApiParams.key.termsAndConditions: isChecked.value.toString(),
      };

      log(data.toString());

      Map<String, File> files = {};
      if (businessLogo.value != null) {
        files[ApiParams.key.businessLogo] = businessLogo.value!;
      }
      if (identityImages.value != null) {
        files[ApiParams.key.nationalIdImage] = identityImages.value!;
      }

      final response = await _repo.sellerRegistration(data, files: files);
      if (context.mounted) {
        ApiResponseHandler.handleResponse(
          response: response,
          shouldShowSnackbar: true,
          context: context,
          onSuccess: (messege, response) {
            log(response.toString());
            context.pushNamed(RouteConstants.sellerBottomBar);
          },
        );
      }
    } catch (e) {
      debugPrint("Error in Seller Registration: $e");
    } finally {
      FullScreenLoader.stopLoading();
    }
  }
}
