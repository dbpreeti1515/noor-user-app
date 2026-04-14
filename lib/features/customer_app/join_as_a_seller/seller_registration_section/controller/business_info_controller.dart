import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/common/common_controllers/current_user_controller.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/seller_registration_section/repository/seller_registration_repo.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/components/date_formatter/date_input_controller.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';
import 'package:seer_app/utils/components/dropdown/custom_dropdown.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

// Controller managing the comprehensive business and individual information for seller registration
class BusinessInfoController extends GetxController {
  //------------------------------------------properties----------------------------------
  final SellerRegistrationRepo repo = SellerRegistrationRepo();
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
    initialValue: const PhoneNumber(isoCode: IsoCode.SA, nsn: ''),
  );
  final TextEditingController nationalIdController = TextEditingController();
  final TextEditingController taxIdentificationNumberController =
      TextEditingController();
  final DateInputController dateController = DateInputController();

  //------------------------------------------variables & observables---------------------
  final RxBool isChecked = false.obs;
  final Rx<File?> identityImages = Rx<File?>(null);
  final Rx<File?> businessLogo = Rx<File?>(null);

  //------------------------------------------lifecycle methods---------------------------
  @override
  void onClose() {
    shopNameController.dispose();
    businessEmailController.dispose();
    vatRegistrationNumberController.dispose();
    cityController.dispose();
    streetController.dispose();
    postCodeController.dispose();
    phoneNumberController.dispose();
    nationalIdController.dispose();
    taxIdentificationNumberController.dispose();
    super.onClose();
  }

  //------------------------------------------ui related methods--------------------------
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

  //------------------------------------------api call functions--------------------------
  Future<void> submitSellerRegistration(BuildContext context) async {
    try {
      FullScreenLoader.show();
      final businessController = Get.find<BusinessInfoController>();
      String dob1 =
          businessController.dateController.textEditingController.text;
      if (dob1.isNotEmpty) {
        List<String> parts = dob1.split('-');
        if (parts.length == 3) {
          dob1 = "${parts[2]}-${parts[1]}-${parts[0]}";
        }
      }
      final Map<String, dynamic> data = {
        ApiParams.key.dateOfBirth: dob1,
        ApiParams.key.businessEmail:
            businessController.businessEmailController.text,
        ApiParams.key.businessShopName:
            businessController.shopNameController.text.capitalizeFirst
                .toString(),
        ApiParams.key.businessType:
            businessController.dropdownController.valueSelected.value,
        ApiParams.key.vatRegistrationNumber:
            businessController.vatRegistrationNumberController.text,
        ApiParams.key.city: businessController.cityController.text,
        ApiParams.key.street: businessController.streetController.text,
        ApiParams.key.postalCode: businessController.postCodeController.text,
        ApiParams.key.businessPhoneNumber:
            businessController.phoneNumberController.value.international,
        ApiParams.key.nationalId: businessController.nationalIdController.text,
        ApiParams.key.taxIdentificationNumber:
            businessController.taxIdentificationNumberController.text,
        ApiParams.key.termsAndConditions:
            businessController.isChecked.value.toString(),
      };
      debugPrint("Registration Data: $data");
      Map<String, File> files = {};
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
            clearControllers();
            final controller = Get.put(CurrentUserController());
            debugPrint("Registration Success: $response");
            context.goNamed(RouteConstants.customerSellerBottomBar);
            controller.getCurrentUser();
          },
        );
      }
    } catch (e) {
      debugPrint("API Error: submitSellerRegistration | $e");
    } finally {
      FullScreenLoader.stopLoading();
    }
  }

  //------------------------------------------clear / reset functions---------------------
  void clearControllers() {
    businessEmailController.clear();
    shopNameController.clear();
    vatRegistrationNumberController.clear();
    cityController.clear();
    streetController.clear();
    postCodeController.clear();
    phoneNumberController.value = const PhoneNumber(
      isoCode: IsoCode.SA,
      nsn: '',
    );
    nationalIdController.clear();
    taxIdentificationNumberController.clear();
    dropdownController.valueSelected.value = '';
    isChecked.value = false;
    identityImages.value = null;
    businessLogo.value = null;
  }
}
