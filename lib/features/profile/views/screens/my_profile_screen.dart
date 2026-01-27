import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/validators/validators.dart';

import '../../controller/my_profile_Screen_controller.dart';

class MyProfileScreen extends StatelessWidget {
  MyProfileScreen({super.key});
  final MyProfileScreenController controller = Get.put(
    MyProfileScreenController(),
  );

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Scaffold(
      backgroundColor: AppColor.bgColor,
      appBar: SimpleAppbar(
        title: L10n.tr.myProfile,
        leadingIcon: Icon(Icons.arrow_back),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: sizer.h(28)),
            Center(
              child: Stack(
                children: [
                  Obx(
                    () => CircleAvatar(
                      radius: sizer.w(
                        43,
                      ), // 50 * (430/430) -> sizer.w(50) seems large, let's use user's scale 430*0.05=21... wait radius 50 is fixed.
                      backgroundColor: Colors.grey.shade200,
                      backgroundImage:
                          controller.pickedImage.value != null
                              ? FileImage(controller.pickedImage.value!)
                              : null,
                      child:
                          controller.pickedImage.value == null
                              ? SvgPicture.asset(
                                AppSvg.noProfile,
                                fit: BoxFit.cover,
                              )
                              : null,
                    ),
                  ),
                  Positioned(
                    right: sizer.w(9),
                    bottom: sizer.h(9),
                    child: GestureDetector(
                      onTap: () {
                        controller.pickImage();
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColor.primaryColor2,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: SvgPicture.asset(
                            AppSvg.profilePencil,
                            height: sizer.h(16),
                            width: sizer.w(8),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: sizer.w(21),
                vertical: 0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: sizer.h(28)),
                  MyMontserratText(
                    textAlign: TextAlign.center,
                    text: L10n.tr.fullname,
                    fontWeight: FontWeight.w600,
                    color: AppColor.black,
                    fontSize: sizer.w(17),
                  ),

                  // Obx(
                  //   () =>
                  // ),
                  CustomTextField(
                    controller: controller.nameController,
                    hintText: L10n.tr.enterYourName,
                    keyboardType: TextInputType.visiblePassword,
                    prefixIcon: SvgPicture.asset(
                      AppSvg.profileLogo,
                      fit: BoxFit.scaleDown,
                    ),

                    fillColor: Colors.white,
                    validator: Validator.validateFullName,
                  ),
                  SizedBox(height: sizer.h(9)),

                  SizedBox(height: sizer.h(1)),
                  MyMontserratText(
                    textAlign: TextAlign.center,
                    text: L10n.tr.contactPhoneNumber,
                    fontWeight: FontWeight.w600,
                    color: AppColor.black,
                    fontSize: sizer.w(17),
                  ),
                  // Obx(
                  //   () =>
                  // ),
                  CustomTextField(
                    controller: controller.phoneController,
                    hintText: L10n.tr.enterYourPhoneNumber,
                    keyboardType: TextInputType.phone,
                    prefixIcon: SvgPicture.asset(
                      AppSvg.lock,
                      fit: BoxFit.scaleDown,
                    ),
                    fillColor: Colors.white,
                    validator: Validator.validateContactNo,
                  ),
                  SizedBox(height: sizer.h(9)),
                  MyMontserratText(
                    textAlign: TextAlign.center,
                    text: L10n.tr.email,
                    fontWeight: FontWeight.w600,
                    color: AppColor.black,
                    fontSize: sizer.w(17),
                  ),
                  CustomTextField(
                    controller: controller.emailController,
                    hintText: L10n.tr.enterYourEmail,
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: SvgPicture.asset(
                      AppSvg.emailIcon,
                      fit: BoxFit.scaleDown,
                    ),
                    fillColor: Colors.white,
                    validator: Validator.validateEmail,
                  ),

                  // Obx(
                  //   () =>
                  // ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(sizer.w(21)),
          child: ReusableButton(
            borderRadius: 5,
            onTap: () {
              // controller.updateProfile(context);
              context.pop();
            },
            height: sizer.h(56),
            width: double.infinity,
            text: L10n.tr.submit,
            backgroundColor: AppColor.primaryColor2,
            textColor: AppColor.primaryColor1,
          ),
        ),
      ),
    );
  }
}
