import 'dart:developer';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/join_as_a_seller/seller_registration_section/controller/edit_business_info_controller.dart';
import 'package:seer_app/features/join_as_a_seller/seller_registration_section/repository/seller_registration_repo.dart';
import 'package:seer_app/utils/Api%20Constants/api_params.dart';
import 'package:seer_app/utils/components/dateFormater/date_input_controller.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class SellerReg1Controller extends GetxController {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final dateController = DateInputController();

  var pickedImage = Rxn<File>();

  final SellerRegistrationRepo _repo = SellerRegistrationRepo();

  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      pickedImage.value = File(picked.path);
    }
  }

  Future<void> submitSellerRegistration(BuildContext context) async {
    try {
      FullScreenLoader.show();

      // Stage 1 Data (Personal)
      String dob1 = dateController.textEditingController.text;
      if (dob1.isNotEmpty) {
        List<String> parts = dob1.split('-');
        if (parts.length == 3) {
          dob1 = "${parts[2]}-${parts[1]}-${parts[0]}";
        }
      }

      // Stage 2 & 3 & 4 Data (Business/Legal) - Aggregate from EditBusinessInfoController
      final businessController = Get.find<EditBusinessInfoController>();

      final Map<String, dynamic> data = {
        // Stage 1
        ApiParams.key.fullName: nameController.text,
        ApiParams.key.phoneNumber: phoneController.text,
        ApiParams.key.email: emailController.text,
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
            businessController.phoneNumberController.value.nsn,

        // Stage 3 & 4
        ApiParams.key.nationalId: businessController.nationalIdController.text,
        ApiParams.key.taxIdentificationNumber:
            businessController.taxIdentificationNumberController.text,
        ApiParams.key.termsAndConditions:
            businessController.isChecked.value.toString(),
      };

      log("Aggregation Result: $data");

      Map<String, File> files = {};
      // Stage 1 Image
      if (pickedImage.value != null) {
        files[ApiParams.key.profilePicture] = pickedImage.value!;
      }
      // Stage 2 & 3 Images
      if (businessController.businessLogo.value != null) {
        files[ApiParams.key.businessLogo] =
            businessController.businessLogo.value!;
      }
      if (businessController.identityImages.value != null) {
        files[ApiParams.key.nationalIdImage] =
            businessController.identityImages.value!;
      }

      final response = await _repo.sellerRegistration(data, files: files);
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
