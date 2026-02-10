import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/join_as_a_seller/seller_registration_section/views/widgets/seller_registration_appbar.dart';
import 'package:seer_app/features/join_as_a_seller/seller_registration_section/controller/edit_business_info_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/dateFormater/date_formet.dart';
import 'package:seer_app/utils/components/image/single_image_picker_component.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_dropdown.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/components/textfields/phone_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_list.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/utils/validators/validators.dart';

class SellerRegistration2BusinessScreen extends StatefulWidget {
  const SellerRegistration2BusinessScreen({super.key});

  @override
  State<SellerRegistration2BusinessScreen> createState() =>
      _SellerRegistration2BusinessScreenState();
}

class _SellerRegistration2BusinessScreenState
    extends State<SellerRegistration2BusinessScreen> {
  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final sizer = AppSizer(context);
    final EditBusinessInfoController controller = Get.put(
      EditBusinessInfoController(),
    );
    return Scaffold(
      backgroundColor: AppColor.bgColor,
      appBar: const SellerRegistrationAppbar(currentIndex: 0),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: sizer.w(21)),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: sizer.h(28)),

                  MyMontserratText(
                    text: L10n.tr.businessInformation,
                    fontSize: sizer.w(20),
                    fontWeight: FontWeight.w600,
                    color: AppColor.textBlackColor,
                  ),

                  SizedBox(height: sizer.h(28)),

                  CustomTextField(
                    controller: controller.shopNameController,
                    labalText: L10n.tr.businessShopName,
                    hintText: L10n.tr.enterYourName,
                    keyboardType: TextInputType.name,
                    fillColor: AppColor.white,
                    validator: Validator.validateShopName,
                  ),
                  SizedBox(height: sizer.h(14)),

                  CustomTextField(
                    controller: controller.businessEmailController,
                    labalText: L10n.tr.businessEmail,
                    hintText: L10n.tr.enterBusinessEmail,
                    keyboardType: TextInputType.emailAddress,
                    fillColor: AppColor.white,
                    validator: Validator.validateEmail,
                  ),
                  SizedBox(height: sizer.h(14)),

                  DateInputField(
                    hintText: L10n.tr.enterDate,
                    title: L10n.tr.dateOfBirth,
                    controller: controller.dateController,
                    firstDate: DateTime(1900),
                    lastDate: DateTime.now(),
                    validator: Validator.validateDate,
                  ),
                  SizedBox(height: sizer.h(14)),

                  CustomExpandedDropdown(
                    title: L10n.tr.businessType,
                    controller: controller.dropdownController,
                    buttonWidth: sizer.w(387),
                    buttonHeight: sizer.h(56),
                    listOfItems: AppList.businessTypeOptions,
                    validator: Validator.validateBusinessType,
                  ),

                  SizedBox(height: sizer.h(14)),

                  CustomTextField(
                    controller: controller.vatRegistrationNumberController,
                    labalText: L10n.tr.enterVatRegistrationNumber,
                    hintText: L10n.tr.vatRegistrationNumber,
                    fillColor: Colors.white,
                    validator: Validator.validateVatNumber,
                  ),

                  SizedBox(height: sizer.h(14)),

                  Row(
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

                  SizedBox(height: sizer.h(14)),

                  CustomTextField(
                    controller: controller.postCodeController,
                    labalText: L10n.tr.postCode,
                    hintText: L10n.tr.enterPostCode,
                    keyboardType: TextInputType.text,
                    fillColor: Colors.white,
                    validator: Validator.validatePostCode,
                  ),

                  SizedBox(height: sizer.h(14)),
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
                  ),
                  SizedBox(height: sizer.h(10)),
                  MyMontserratText(
                    text: L10n.tr.businessLogo,
                    fontWeight: FontWeight.w600,
                    color: AppColor.black,
                    fontSize: sizer.w(17),
                  ),

                  SizedBox(height: sizer.h(10)),

                  /// Image Picker with Validation
                  SingleImagePickerFormField(
                    image: controller.businessLogo,
                    onPickImage: controller.pickbusinessLogo,
                    onRemoveImage: controller.removeBusinessLogoImage,
                    validator: (image) {
                      if (image == null) {
                        return L10n.tr.pleaseUploadBusinessLogo;
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: sizer.h(18)),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: sizer.w(21),
          vertical: sizer.h(18),
        ),
        child: SafeArea(
          child: ReusableButton(
            onTap: () {
              if (formKey.currentState!.validate()) {
                context.pushNamed(RouteConstants.sellerregistration3);
              }
              // context.pushNamed(RouteConstants.sellerregistration3);
            },
            text: L10n.tr.next,
            backgroundColor: AppColor.primaryColor2,
            textColor: AppColor.primaryColor1,
          ),
        ),
      ),
    );
  }
}
