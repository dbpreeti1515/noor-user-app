import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/utils/components/appbar/custom_app_bar.dart';
import 'package:seer_app/utils/components/buttons/textButton.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/customeTextField.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_strings.dart';
import 'package:seer_app/features/profile/controller/my_profile_Screen_controller.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/validators/validators.dart';

class MyProfileScreen extends StatelessWidget {
  MyProfileScreen({Key? key}) : super(key: key);
  MyProfileScreenController controller = Get.put(MyProfileScreenController());

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            CustomAppBar(
              title: AppStrings.myProfile,
              height: height,
              width: width,
              onBack: () => context.pop(),
            ),
            SizedBox(height: height * 0.03),
            Center(
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(50),
                    child: GestureDetector(
                      onTap: () {},
                      child: SvgPicture.asset(
                        AppSvg.profileLogo,
                        fit: BoxFit.cover,
                        colorFilter: ColorFilter.mode(
                          AppColor.primaryColor2,
                          BlendMode.srcIn,
                        ),
                        height: height * 0.1,
                        width: width * 0.22,
                      ),
                    ),
                  ),
                  Positioned(
                    right: width * 0.02,
                    bottom: height * 0.01,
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
                  SizedBox(height: height * 0.01),
                  Obx(
                    () => CustomTextField(
                      controller: controller.nameController,
                      hintText: "Enter your name",
                      keyboardType: TextInputType.visiblePassword,
                      isPassword: controller.isObscure.value,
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
                  ),

                  SizedBox(height: height * 0.001),
                  MyMontserratText(
                    textAlign: TextAlign.center,
                    text: AppStrings.contactPhoneNumber,
                    fontWeight: FontWeight.w600,
                    color: AppColor.black,
                    fontSize: width * 0.040,
                  ),
                  SizedBox(height: height * 0.01),
                  Obx(
                    () => CustomTextField(
                      controller: controller.phoneController,
                      hintText: "Enter your phone number",
                      keyboardType: TextInputType.phone,
                      isPassword: controller.isObscure.value,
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
                  ),
                  SizedBox(height: height * 0.001),
                  MyMontserratText(
                    textAlign: TextAlign.center,
                    text: AppStrings.email,
                    fontWeight: FontWeight.w600,
                    color: AppColor.black,
                    fontSize: width * 0.040,
                  ),
                  SizedBox(height: height * 0.01),
                  Obx(
                    () => CustomTextField(
                      controller: controller.emailController,
                      hintText: "Enter your email",
                      keyboardType: TextInputType.emailAddress,
                      isPassword: controller.isObscure.value,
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
                  ),
                  SizedBox(height: height * 0.2),
                  ReusableButton(
                    borderRadius: 5,
                    onTap: () {
                      // controller.updateProfile(context);
                    },
                    height: height * 0.06,
                    width: width,
                    text: AppStrings.submit,
                    backgroundColor: AppColor.primaryColor2,
                    textColor: AppColor.primaryColor1,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
