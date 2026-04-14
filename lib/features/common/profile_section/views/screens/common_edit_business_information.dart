import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/common/profile_section/controller/common_edit_seller_detail_controller.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/image/single_image_picker_component.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/dropdown/custom_dropdown.dart';
import 'package:seer_app/utils/components/textfields/custom_textfield.dart';
import 'package:seer_app/utils/components/textfields/phone_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_list.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/validators/validators.dart';

class CommonEditBusinessInformationScreen extends StatelessWidget {
  const CommonEditBusinessInformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CommonEditSellerDetailController controller = Get.put(
      CommonEditSellerDetailController(),
    );
    final AppSizer sizer = AppSizer(context);
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          Get.delete<CommonEditSellerDetailController>();
        }
      },
      child: Scaffold(
        appBar: SimpleAppbar(
          title: L10n.tr.businessInformation,
          leadingIcon: Icon(Icons.arrow_back),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(sizer.w(15)),
            child: SafeArea(
              child: Form(
                key: controller.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyMontserratText(
                      text: L10n.tr.businessInformation,
                      fontSize: sizer.w(20),
                      fontWeight: FontWeight.w600,
                      color: AppColor.greenText,
                    ),
                    SizedBox(height: sizer.h(18)),

                    MyMontserratText(
                      text: L10n.tr.businessLogo,
                      fontWeight: FontWeight.w600,
                      color: AppColor.black,
                      fontSize: sizer.w(17),
                    ),

                    SizedBox(height: sizer.h(10)),

                    /// Image Picker with Validation
                    Obx(
                      () => SingleImagePickerFormField(
                        image: controller.businessLogo,
                        imageUrl: controller.businessLogoUrl.value,
                        onPickImage: controller.pickbusinessLogo,
                        onRemoveImage: controller.removeBusinessLogoImage,
                        validator: (image) {
                          if (image == null &&
                              controller.businessLogoUrl.value.isEmpty) {
                            return L10n.tr.pleaseUploadBusinessLogo;
                          }
                          return null;
                        },
                      ),
                    ),
                    SizedBox(height: sizer.h(15)),
                    CustomTextField(
                      controller: controller.shopNameController,
                      labalText: L10n.tr.businessShopName,
                      hintText: L10n.tr.enterYourShopName,
                      keyboardType: TextInputType.name,
                      fillColor: AppColor.white,
                      validator: Validator.validateShopName,
                    ),
                    SizedBox(height: sizer.h(12)),
                    CustomExpandedDropdown(
                      title: L10n.tr.businessType,
                      controller: controller.dropdownController,
                      buttonWidth: sizer.w(387),
                      buttonHeight: sizer.h(56),
                      listOfItems: AppList.businessTypeOptions,
                      validator: Validator.validateBusinessType,
                    ),
                    SizedBox(height: sizer.h(12)),

                    CustomTextField(
                      labalText: L10n.tr.enterVatRegistrationNumber,
                      hintText: L10n.tr.vatRegistrationNumber,
                      keyboardType: TextInputType.text,
                      fillColor: Colors.white,
                      controller: controller.vatRegistrationNumberController,
                      validator: Validator.validateVatNumber,
                      inputFormatters: [
                        LengthLimitingTextInputFormatter(15),
                        FilteringTextInputFormatter.deny(RegExp(r'\s')),
                        FilteringTextInputFormatter.allow(
                          RegExp(r'[a-zA-Z0-9]'),
                        ),
                      ],
                    ),
                    SizedBox(height: sizer.h(12)),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: CustomTextField(
                            controller: controller.cityController,
                            labalText: L10n.tr.city,
                            hintText: L10n.tr.enterCity,
                            keyboardType: TextInputType.name,
                            fillColor: Colors.white,
                            validator: Validator.validateCity,
                          ),
                        ),
                        SizedBox(width: sizer.w(13)),
                        Expanded(
                          child: CustomTextField(
                            controller: controller.streetController,
                            labalText: L10n.tr.street,
                            hintText: L10n.tr.enterStreet,
                            keyboardType: TextInputType.name,
                            fillColor: Colors.white,
                            validator: Validator.validateStreet,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: sizer.h(12)),

                    CustomTextField(
                      labalText: L10n.tr.postCode,
                      hintText: L10n.tr.enterPostCode,
                      keyboardType: TextInputType.text,
                      fillColor: Colors.white,
                      controller: controller.postCodeController,
                      validator: Validator.validatePostCode,
                    ),
                    SizedBox(height: sizer.h(12)),
                    MyMontserratText(
                      textAlign: TextAlign.center,
                      text: L10n.tr.businessPhoneNumber,
                      fontWeight: FontWeight.w600,
                      color: AppColor.textBlackColor,
                      fontSize: sizer.w(16),
                    ),
                    SizedBox(height: sizer.h(9)),
                    Obx(
                      () => PhoneInputField(
                        key: Key(controller.fullPhoneNumber.value),
                        controller: controller.phoneNumberController,
                        initialValue: PhoneNumber(
                          phoneNumber: controller.fullPhoneNumber.value,
                        ),
                        hintText: L10n.tr.enterBusinessPhoneNumber,
                        onChanged: (val) {
                          controller.fullPhoneNumber.value = val;
                        },
                      ),
                    ),

                    SizedBox(height: sizer.h(18)),
                    MyMontserratText(
                      text: L10n.tr.identityVerification,
                      color: AppColor.greenText,
                      fontSize: sizer.w(20),
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: sizer.h(10)),

                    CustomTextField(
                      labalText: L10n.tr.nationalId,
                      hintText: L10n.tr.enterNationalId,
                      keyboardType: TextInputType.text,
                      controller: controller.nationalIdController,
                      validator: Validator.validateNationalId,
                    ),
                    SizedBox(height: sizer.h(12)),

                    MyMontserratText(
                      text: L10n.tr.uploadImage,
                      fontWeight: FontWeight.w600,
                      color: AppColor.black,
                      fontSize: sizer.w(17),
                    ),
                    SizedBox(height: sizer.h(12)),

                    Obx(
                      () => SingleImagePickerFormField(
                        image: controller.identityImages,
                        imageUrl: controller.identityImageUrl.value,
                        onPickImage: controller.pickImage,
                        onRemoveImage: controller.removeImage,
                        validator: (image) {
                          if (image == null &&
                              controller.identityImageUrl.value.isEmpty) {
                            return L10n.tr.vtrUploadOneImage;
                          }
                          return null;
                        },
                      ),
                    ),
                    SizedBox(height: sizer.h(20)),

                    MyMontserratText(
                      textAlign: TextAlign.center,
                      text: L10n.tr.taxAndCompliances,
                      fontWeight: FontWeight.w600,
                      color: AppColor.greenText,
                      fontSize: sizer.w(20),
                    ),
                    SizedBox(height: sizer.h(12)),

                    CustomTextField(
                      labalFontWeight: FontWeight.w600,
                      controller: controller.taxIdentificationNumberController,
                      labalText: L10n.tr.taxIdentificationNumber,
                      hintText: L10n.tr.enterTaxIdentificationNumber,
                      keyboardType: TextInputType.text,
                      fillColor: AppColor.white,
                      validator: Validator.validateTaxId,
                    ),
                    SizedBox(height: sizer.h(20)),
                  ],
                ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
              ),
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.all(sizer.w(15)),
          child: SafeArea(
            child: Obx(() {
              return ReusableButton(
                isLoading: controller.isLoading.value,
                onTap: () {
                  controller.updateSellerProfile(context);
                },
                text: L10n.tr.update,
                backgroundColor: AppColor.greenText,
                textColor: AppColor.white,
              );
            }).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
          ),
        ),
      ),
    );
  }
}
