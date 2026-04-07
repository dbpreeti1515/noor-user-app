import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:seer_app/features/single_driver/profile/controller/my_profile_screen_controller.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/components/bottom_sheet/app_bottom_sheet.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/textfields/custom_textfield.dart';
import 'package:seer_app/utils/components/textfields/phone_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/validators/validators.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';

class MySDProfileScreen extends StatelessWidget {
  MySDProfileScreen({super.key});
  final MySDProfileScreenController controller = Get.put(
    MySDProfileScreenController(),
  );

  final myProfileController = Get.put(MySDProfileScreenController());

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          Get.delete<MySDProfileScreenController>();
        }
      },
      child: Scaffold(
        backgroundColor: AppColor.bgColor,
        appBar: SimpleAppbar(
          title: L10n.tr.sd_myProfile,
          leadingIcon: Icon(Icons.arrow_back),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: sizer.w(21.5), // 430 * 0.05
              vertical: sizer.h(25),
            ),
            child: Form(
              key: controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Obx(
                          () => Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                width: 1,
                                color: AppColor.dateGrey,
                              ),
                            ),
                            height: sizer.w(110),
                            width: sizer.w(110),
                            child: ClipOval(
                              child:
                                  controller.profileImagePath.value.isNotEmpty
                                      ? (controller.profileImagePath.value
                                              .startsWith('http')
                                          ? Image.network(
                                            controller.profileImagePath.value,
                                            fit: BoxFit.cover,
                                            errorBuilder: (
                                              context,
                                              error,
                                              stackTrace,
                                            ) {
                                              return SvgPicture.asset(
                                                AppSvg.dummyNoProfile,
                                                fit: BoxFit.scaleDown,
                                              );
                                            },
                                          )
                                          : Image.file(
                                            File(
                                              controller.profileImagePath.value,
                                            ),
                                            fit: BoxFit.cover,
                                            errorBuilder: (
                                              context,
                                              error,
                                              stackTrace,
                                            ) {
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
                            ),
                          ),
                        ),
                        Positioned(
                          right: sizer.w(0),
                          bottom: sizer.h(0),
                          child: GestureDetector(
                            onTap: () {
                              AppBottomSheet.showImageSourceBottomSheet(
                                context,
                                cameraTap: () {
                                  controller.pickImages(ImageSource.camera);
                                },
                                galleryTap: () {
                                  controller.pickImages(ImageSource.gallery);
                                },
                              );
                            },
                            child: SvgPicture.asset(
                              AppSvg.profilePencil,
                              height: sizer.h(30), // 932 * 0.017
                              width: sizer.w(30), // 430 * 0.017
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: sizer.h(25)),

                  CustomTextField(
                    labalText: L10n.tr.sd_fullName,
                    controller: controller.nameController,
                    hintText: L10n.tr.sd_enterYourName,
                    keyboardType: TextInputType.visiblePassword,
                    prefixIcon: SvgPicture.asset(
                      AppSvg.profileLogo,
                      height: sizer.h(27.96), // 932 * 0.03
                      width: sizer.w(4.3), // 430 * 0.01
                      fit: BoxFit.scaleDown,
                    ),
                    fillColor: Colors.white,
                    validator: Validator.validateFullName,
                  ),

                  SizedBox(height: sizer.h(12)),
                  PhoneInputField(
                    controller: controller.phoneController,
                    readOnly: true,
                    isCountrySelectionEnabled: false,
                    suffixIcon: SvgPicture.asset(
                      AppSvg.lock,
                      fit: BoxFit.scaleDown,
                    ),
                  ),
                  SizedBox(height: sizer.h(12)),

                  CustomTextField(
                    labalText: L10n.tr.sd_enterEmail,
                    readOnly: true,
                    suffixIcon: SvgPicture.asset(
                      AppSvg.lock,
                      fit: BoxFit.scaleDown,
                    ),
                    controller: controller.emailController,
                    hintText: L10n.tr.sd_enterYourEmail,
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: SvgPicture.asset(
                      AppSvg.emailIcon,
                      fit: BoxFit.scaleDown,
                    ),
                    fillColor: Colors.white,
                    validator: Validator.validateEmail,
                  ),
                ],
              ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
            ),
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(sizer.w(21.5)), // 430 * 0.05
            child: ReusableButton(
              borderRadius: sizer.w(5),
              onTap: () {
                if (controller.formKey.currentState!.validate()) {
                  controller.updateProfile(context);
                }
              },
              text: L10n.tr.sd_submit,
              backgroundColor: AppColor.primaryColor2,
              textColor: AppColor.primaryColor1,
            ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
          ),
        ),
      ),
    );
  }
}
















