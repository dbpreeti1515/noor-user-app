import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/textbutton.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_strings.dart';
import 'package:seer_app/features/profile/controller/my_profile_screen_controller.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/validators/validators.dart';

class MyProfileScreen extends StatelessWidget {
  MyProfileScreen({super.key});
  final MyProfileScreenController controller = Get.put(
    MyProfileScreenController(),
  );

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    return Scaffold(
      backgroundColor: AppColor.bgColor,
      appBar: SimpleAppbar(
        title: 'My Profile',
        leadingIcon: Icon(Icons.arrow_back),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: height * 0.03),
            Center(
              child: Stack(
                children: [
                  Obx(
                    () => CircleAvatar(
                      radius: 50,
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
                    right: width * 0.02,
                    bottom: height * 0.01,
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
                            height: height * 0.017,
                            width: width * 0.017,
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
                horizontal: width * 0.05,
                vertical: height * 0.00,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: height * 0.03),
                  MyMontserratText(
                    textAlign: TextAlign.center,
                    text: AppStrings.fullname,
                    fontWeight: FontWeight.w600,
                    color: AppColor.black,
                    fontSize: width * 0.040,
                  ),

                  // Obx(
                  //   () =>
                  // ),
                  CustomTextField(
                    controller: controller.nameController,
                    hintText: "Enter your name",
                    keyboardType: TextInputType.visiblePassword,
                    prefixIcon: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: width * 0.02,
                        vertical: height * 0.02,
                      ),
                      child: SvgPicture.asset(
                        AppSvg.profileLogo,
                        height: height * 0.03,
                        width: width * 0.01,
                      ),
                    ),

                    fillColor: Colors.white,
                    validator: Validator.validateFullName,
                  ),
                  SizedBox(height: height * 0.01),

                  SizedBox(height: height * 0.001),
                  MyMontserratText(
                    textAlign: TextAlign.center,
                    text: AppStrings.contactPhoneNumber,
                    fontWeight: FontWeight.w600,
                    color: AppColor.black,
                    fontSize: width * 0.040,
                  ),
                  // Obx(
                  //   () =>
                  // ),
                  CustomTextField(
                    controller: controller.phoneController,
                    hintText: "Enter your phone number",
                    keyboardType: TextInputType.phone,
                    prefixIcon: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: width * 0.02,
                        vertical: height * 0.02,
                      ),
                      child: SvgPicture.asset(
                        AppSvg.lock,
                        height: height * 0.03,
                        width: width * 0.01,
                      ),
                    ),
                    fillColor: Colors.white,
                    validator: Validator.validateContactNo,
                  ),
                  SizedBox(height: height * 0.01),
                  MyMontserratText(
                    textAlign: TextAlign.center,
                    text: AppStrings.email,
                    fontWeight: FontWeight.w600,
                    color: AppColor.black,
                    fontSize: width * 0.040,
                  ),
                  CustomTextField(
                    controller: controller.emailController,
                    hintText: "Enter your email",
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: width * 0.02,
                        vertical: height * 0.02,
                      ),
                      child: SvgPicture.asset(
                        AppSvg.emailIcon,
                        height: height * 0.03,
                        width: width * 0.01,
                      ),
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
          padding: EdgeInsets.all(width * 0.05),
          child: ReusableButton(
            borderRadius: 5,
            onTap: () {
              // controller.updateProfile(context);
              context.pop();
            },
            height: height * 0.06,
            width: width,
            text: AppStrings.submit,
            backgroundColor: AppColor.primaryColor2,
            textColor: AppColor.primaryColor1,
          ),
        ),
      ),
    );
  }
}
