import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/profile/controller/edit_business_info_controller.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_dropdown.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/components/textfields/phone_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_list.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class EditBusinessInformationScreen extends StatelessWidget {
  const EditBusinessInformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final EditBusinessInfoController controller = Get.put(
      EditBusinessInfoController(),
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyMontserratText(
                text: L10n.tr.businessInformation,
                fontSize: sizer.w(20),
                fontWeight: FontWeight.w600,
                color: AppColor.greenText,
              ),
              SizedBox(height: sizer.h(15)),
              CustomTextField(
                controller: controller.shopNameController,
                labalText: L10n.tr.businessShopName,
                hintText: L10n.tr.enterYourName,
                keyboardType: TextInputType.name,
                fillColor: AppColor.white,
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
                hintText: L10n.tr.enterYourName,
                fillColor: Colors.white,
                keyboardType: TextInputType.text,
                controller: controller.nationalIdController,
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
                () =>
                    controller.identityImages.isEmpty
                        ? GestureDetector(
                          onTap: controller.pickImage,
                          child: Container(
                            width: sizer.w(99),
                            height: sizer.w(99),
                            decoration: BoxDecoration(
                              color: AppColor.white,
                              border: Border.all(
                                color: AppColor.textfieldColor,
                              ),
                              borderRadius: BorderRadius.circular(sizer.w(17)),
                            ),
                            child: SvgPicture.asset(
                              AppSvg.addIcon,
                              fit: BoxFit.scaleDown,
                            ),
                          ),
                        )
                        : Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: List.generate(
                            controller.identityImages.length,
                            (index) => Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(
                                    sizer.w(17),
                                  ),
                                  child: Image.file(
                                    controller.identityImages[index],
                                    width: sizer.w(107),
                                    height: sizer.w(107),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Positioned(
                                  top: sizer.w(1),
                                  right: sizer.w(1),
                                  child: GestureDetector(
                                    onTap: () => controller.removeImage(index),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: AppColor.black.withAlpha(
                                          (.5 * 255).round(),
                                        ),
                                        shape: BoxShape.circle,
                                      ),
                                      padding: const EdgeInsets.all(4),
                                      child: Icon(
                                        Icons.close,
                                        size: sizer.w(21),
                                        color: AppColor.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )..add(
                            GestureDetector(
                              onTap: controller.pickImage,
                              child: Container(
                                width: sizer.w(107),
                                height: sizer.w(107),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(
                                    color: Colors.grey.shade400,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: SvgPicture.asset(
                                  AppSvg.addIcon,
                                  fit: BoxFit.scaleDown,
                                ),
                              ),
                            ),
                          ),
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
