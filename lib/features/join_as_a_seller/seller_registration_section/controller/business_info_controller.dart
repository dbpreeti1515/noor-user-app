import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/join_as_a_seller/seller_registration_section/repository/seller_registration_repo.dart';
import 'package:seer_app/utils/Api%20Constants/api_params.dart';
import 'package:seer_app/utils/components/dateFormater/date_input_controller.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';
import 'package:seer_app/utils/components/textfields/custom_dropdown.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class BusinessInfoController extends GetxController {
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

  // ************************** Repository *************************
  final SellerRegistrationRepo repo = SellerRegistrationRepo();

  // ************************** Api Integration *************************
  Future<void> submitSellerRegistration(BuildContext context) async {
    try {
      FullScreenLoader.show();
      final businessController = Get.find<BusinessInfoController>();

      // Stage 1 Data (Personal)
      String dob1 =
          businessController.dateController.textEditingController.text;
      if (dob1.isNotEmpty) {
        List<String> parts = dob1.split('-');
        if (parts.length == 3) {
          dob1 = "${parts[2]}-${parts[1]}-${parts[0]}";
        }
      }

      // Stage 2 & 3 & 4 Data (Business/Legal) - Aggregate from EditBusinessInfoController

      final Map<String, dynamic> data = {
        // Stage 1
        ApiParams.key.dateOfBirth: dob1,

        // Stage 2
        ApiParams.key.businessEmail:
            businessController.businessEmailController.text,
        ApiParams.key.bussinessShopName:
            businessController.shopNameController.text,
        ApiParams.key.bussinessType:
            businessController.dropdownController.valueSelected.value,
        ApiParams.key.vatRegistrationNumber:
            businessController.vatRegistrationNumberController.text,
        ApiParams.key.city: businessController.cityController.text,
        ApiParams.key.street: businessController.streetController.text,
        ApiParams.key.postalCode: businessController.postCodeController.text,
        ApiParams.key.bussinessPhoneNumber:
            businessController.phoneNumberController.value.international,

        // Stage 3 & 4
        ApiParams.key.nationalId: businessController.nationalIdController.text,
        ApiParams.key.taxIdentificationNumber:
            businessController.taxIdentificationNumberController.text,
        ApiParams.key.termsAndConditions:
            businessController.isChecked.value.toString(),
      };
      log("@@@@@@@@@@@@@@@@@@@@${data.toString()}");

      Map<String, File> files = {};
      // Stage 2 & 3 Images
      if (businessController.businessLogo.value != null) {
        files[ApiParams.key.businessLogo] =
            businessController.businessLogo.value!;
      }
      if (businessController.identityImages.value != null) {
        files[ApiParams.key.nationalIdImage] =
            businessController.identityImages.value!;
      }

      final response = await repo.sellerRegistration(data, files: files);
      if (context.mounted) {
        ApiResponseHandler.handleResponse(
          response: response,
          shouldShowSnackbar: true,
          context: context,
          onSuccess: (message, response) {
            log(response.toString());
            context.goNamed(RouteConstants.sellerBottomBar);
          },
        );
      }
    } catch (e) {
      debugPrint("Error in Seller Registration Refactor: $e");
    } finally {
      FullScreenLoader.stopLoading();
    }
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
}
