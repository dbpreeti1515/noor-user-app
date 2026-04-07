import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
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

class CommonEditBusinessInformationScreen extends StatelessWidget {
  const CommonEditBusinessInformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CommonEditSellerDetailController controller = Get.put(
      CommonEditSellerDetailController(),
    );
    final AppSizer sizer = AppSizer(context);
    return Scaffold(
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
                    hintText: L10n.tr.enterYourName,
                    keyboardType: TextInputType.name,
                    fillColor: AppColor.white,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return L10n.tr.vtrEnterShopName;
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: sizer.h(12)),
                  CustomExpandedDropdown(
                    title: L10n.tr.businessType,
                    controller: controller.dropdownController,
                    buttonWidth: sizer.w(387),
                    buttonHeight: sizer.h(56),
                    listOfItems: AppList.businessTypeOptions,
                  ),
                  SizedBox(height: sizer.h(12)),

                  CustomTextField(
                    labalText: L10n.tr.enterVatRegistrationNumber,
                    hintText: L10n.tr.vatRegistrationNumber,
                    keyboardType: TextInputType.number,
                    fillColor: Colors.white,
                    controller: controller.vatRegistrationNumberController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return L10n.tr.vtrEnterVatNumber;
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: sizer.h(12)),

                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          controller: controller.cityController,
                          labalText: L10n.tr.city,
                          hintText: L10n.tr.enterCity,
                          keyboardType: TextInputType.name,
                          fillColor: Colors.white,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return L10n.tr.vtrCityRequired;
                            }
                            return null;
                          },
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
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return L10n.tr.vtrStreetRequired;
                            }
                            return null;
                          },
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
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return L10n.tr.vtrPostCodeRequired;
                      }
                      return null;
                    },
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
                  PhoneInputField(
                    controller: controller.phoneNumberController,
                    hintText: L10n.tr.enterBusinessPhoneNumber,
                    validator: (phone) {
                      if (phone == null || phone.nsn.isEmpty) {
                        return L10n.tr.vtrFieldRequired;
                      }
                      return null;
                    },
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
                    fillColor: Colors.white,
                    keyboardType: TextInputType.text,
                    controller: controller.nationalIdController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return L10n.tr.vtrEnterNationalId;
                      }
                      return null;
                    },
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
                    keyboardType: TextInputType.name,
                    fillColor: AppColor.white,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return L10n.tr.vtrEnterTaxId;
                      }
                      return null;
                    },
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
    );
  }
}
