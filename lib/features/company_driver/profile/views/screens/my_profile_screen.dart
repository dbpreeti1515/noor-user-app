import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/company_driver/profile/controller/my_profile_screen_controller.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/bottom_sheet/app_bottom_sheet.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_textfield.dart';
import 'package:seer_app/utils/components/textfields/phone_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/validators/validators.dart';

class MyDriverProfileScreen extends StatelessWidget {
  MyDriverProfileScreen({super.key});
  final MyDriverProfileScreenController controller = Get.put(
    MyDriverProfileScreenController(),
  );

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          Get.delete<MyDriverProfileScreenController>();
        }
      },
      child: Scaffold(
        backgroundColor: AppColor.bgColor,
        appBar: SimpleAppbar(
          title: L10n.tr.dr_myProfile,
          leadingIcon: Icon(Icons.arrow_back),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: sizer.h(28)),
              Stack(
                children: [
                  Obx(() {
                    return Container(
                      height: sizer.w(120),
                      width: sizer.w(120),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColor.lightGrey,
                      ),
                      clipBehavior: Clip.antiAlias,
                      child:
                          controller.profileImagePath.value.isNotEmpty
                              ? (controller.profileImagePath.value.startsWith(
                                    'http',
                                  )
                                  ? Image.network(
                                    controller.profileImagePath.value,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return SvgPicture.asset(
                                        AppSvg.dummyNoProfile,
                                        fit: BoxFit.scaleDown,
                                      );
                                    },
                                  )
                                  : Image.file(
                                    File(controller.profileImagePath.value),
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return SvgPicture.asset(
                                        AppSvg.dummyNoProfile,
                                        fit: BoxFit.scaleDown,
                                      );
                                    },
                                  ))
                              : SvgPicture.asset(
                                AppSvg.dummyNoProfile,
                                fit: BoxFit.scaleDown,
                                height: sizer.h(74),
                              ),
                    );
                  }),
                  Positioned(
                    right: sizer.w(4),
                    bottom: sizer.h(3),
                    child: GestureDetector(
                      onTap: () {
                        AppBottomSheet.showImageSourceBottomSheet(
                          context,
                          cameraTap: () {
                            controller.pickImages(ImageSource.camera, context);
                          },
                          galleryTap: () {
                            controller.pickImages(ImageSource.gallery, context);
                          },
                        );
                      },
                      child: Container(
                        width: sizer.w(30),
                        height: sizer.h(30),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColor.primaryColor2,
                        ),
                        child: SvgPicture.asset(AppSvg.profilePencil),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: sizer.w(21),
                  vertical: 0,
                ),
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: sizer.h(28)),

                      CustomTextField(
                        labalText: L10n.tr.dr_fullname,
                        controller: controller.nameController,
                        hintText: L10n.tr.dr_enterYourName,
                        keyboardType: TextInputType.visiblePassword,
                        prefixIcon: SvgPicture.asset(
                          AppSvg.profileLogo,
                          fit: BoxFit.scaleDown,
                        ),

                        fillColor: Colors.white,
                        validator: Validator.validateFullName,
                      ),

                      SizedBox(height: sizer.h(12)),
                      MyMontserratText(
                        textAlign: TextAlign.center,
                        text: L10n.tr.dr_contactPhoneNumber,
                        fontWeight: FontWeight.w600,
                        color: AppColor.black,
                        fontSize: sizer.w(16),
                      ),
                      SizedBox(height: sizer.h(8)),

                      PhoneInputField(
                        controller: controller.phoneController,
                        isCountrySelectionEnabled: false,
                        readOnly: true,
                        suffixIcon: SvgPicture.asset(
                          AppSvg.lock,
                          fit: BoxFit.scaleDown,
                        ),
                      ),
                      SizedBox(height: sizer.h(12)),

                      CustomTextField(
                        labalText: L10n.tr.dr_email,
                        controller: controller.emailController,
                        hintText: L10n.tr.dr_enterYourEmail,
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: SvgPicture.asset(
                          AppSvg.emailIcon,
                          fit: BoxFit.scaleDown,
                        ),
                        readOnly: true,
                        fillColor: Colors.white,
                        validator: Validator.validateEmail,
                        suffixIcon: SvgPicture.asset(
                          AppSvg.lock,
                          fit: BoxFit.scaleDown,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.all(sizer.w(21)),
          child: SafeArea(
            child: ReusableButton(
              onTap: () {
                if (formKey.currentState!.validate()) {
                  controller.updateProfile(context);
                }
              },
              text: L10n.tr.dr_submit,
              backgroundColor: AppColor.primaryColor2,
              textColor: AppColor.primaryColor1,
            ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
          ),
        ),
      ),
    );
  }
}

















