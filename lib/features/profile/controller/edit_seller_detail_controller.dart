import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/profile/repository/profile_repo.dart';
import 'package:seer_app/features/join_as_a_seller/home_dashboard_section/views/controllers/seller_profile_controller.dart';
import 'package:seer_app/utils/Api%20Constants/api_params.dart';
import 'package:seer_app/utils/components/dateFormater/date_input_controller.dart';
import 'package:seer_app/utils/components/dropdown/custom_dropdown.dart';

class EditSellerDetailController extends GetxController {
  // ************************* Repositories *************************
  final ProfileRepo _profileRepo = ProfileRepo();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // ************************* Controllers *************************
  final sellerController = Get.find<SellerProfileController>();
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
  final RxString businessLogoUrl = ''.obs;
  final RxString identityImageUrl = ''.obs;
  final RxBool isLoading = false.obs;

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
    identityImageUrl.value = '';
  }

  void removeBusinessLogoImage() {
    businessLogo.value = null;
    businessLogoUrl.value = '';
  }

  // ************************* Update Seller Profile *************************
  Future<void> updateSellerProfile(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      try {
        isLoading.value = true;

        final Map<String, String> body = {
          ApiParams.key.businessShopName: shopNameController.text,
          ApiParams.key.businessType: dropdownController.valueSelected.value,
          ApiParams.key.vatRegistrationNumber:
              vatRegistrationNumberController.text,
          ApiParams.key.city: cityController.text,
          ApiParams.key.street: streetController.text,
          ApiParams.key.postalCode: postCodeController.text,
          ApiParams.key.businessPhoneNumber:
              phoneNumberController.value.international,
          ApiParams.key.nationalId: nationalIdController.text,
          ApiParams.key.taxIdentificationNumber:
              taxIdentificationNumberController.text,
        };

        final Map<String, XFile> files = {};
        if (businessLogo.value != null) {
          files[ApiParams.key.businessLogo] = XFile(businessLogo.value!.path);
        }
        if (identityImages.value != null) {
          files[ApiParams.key.nationalIdImage] = XFile(
            identityImages.value!.path,
          );
        }

        final response = await _profileRepo.updateSellerProfile(
          body,
          files: files.isNotEmpty ? files : null,
        );

        ApiResponseHandler.handleResponse(
          response: response,
          onSuccess: (message, res) {
            sellerController.getSellerProfile(); // Refresh profile data
            context.pop();
          },
        );
      } catch (e) {
        debugPrint("Error updating seller profile: $e");
      } finally {
        isLoading.value = false;
      }
    }
  }

  // ************************* Widget Life Cycle *************************
  @override
  void onInit() {
    super.onInit();
    _loadSellerData();
    ever(sellerController.sellerModel, (seller) {
      if (seller != null && seller.sellerId != null) {
        shopNameController.text = seller.businessShopName ?? "";
        businessEmailController.text = seller.businessEmail ?? "";
        vatRegistrationNumberController.text =
            seller.vatRegistrationNumber ?? "";
        cityController.text = seller.city ?? "";
        streetController.text = seller.street ?? "";
        postCodeController.text = seller.postalCode ?? "";
        phoneNumberController.value = PhoneNumber.parse(
          seller.businessPhoneNumber ?? '',
          destinationCountry: IsoCode.IN,
        );
        nationalIdController.text = seller.nationalId ?? "";
        taxIdentificationNumberController.text =
            seller.taxIdentificationNumber ?? "";
        dropdownController.valueSelected.value = seller.businessType ?? "";
        if (seller.nationalIdImage != null &&
            seller.nationalIdImage!.isNotEmpty) {
          identityImageUrl.value = seller.nationalIdImage!.first;
        }
        businessLogoUrl.value = seller.businessLogo ?? "";
      }
    });
  }

  void _loadSellerData() {
    final seller = sellerController.sellerModel.value;
    if (seller != null) {
      shopNameController.text = seller.businessShopName ?? "";
      businessEmailController.text = seller.businessEmail ?? "";
      vatRegistrationNumberController.text = seller.vatRegistrationNumber ?? "";
      cityController.text = seller.city ?? "";
      streetController.text = seller.street ?? "";
      postCodeController.text = seller.postalCode ?? "";
      phoneNumberController.value = PhoneNumber.parse(
        seller.businessPhoneNumber ?? "",
        destinationCountry: IsoCode.IN,
      );
      nationalIdController.text = seller.nationalId ?? "";
      taxIdentificationNumberController.text =
          seller.taxIdentificationNumber ?? "";
      dropdownController.valueSelected.value = seller.businessType ?? "";
      if (seller.nationalIdImage != null &&
          seller.nationalIdImage!.isNotEmpty) {
        identityImageUrl.value = seller.nationalIdImage!.first;
      }
      businessLogoUrl.value = seller.businessLogo ?? "";
    }
  }
}
