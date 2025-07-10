import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:seer_app/features/authentication/controller/signup_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/customeTextField.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_strings.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/validators/validators.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});
  final SignupController controller = Get.put(SignupController());

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.05,
          vertical: height * 0.05,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.05),
              SvgPicture.asset(AppSvg.signUpLogo),
              SizedBox(height: height * 0.02),
              MyMontserratText(
                text: "Create an account",
                fontSize: width * 0.065,
                fontWeight: FontWeight.w700,
                color: AppColor.textBlackColor,
              ),
              MyMontserratText(
                text: "Start booking reliable deliveries in just a few taps.",
                fontSize: width * 0.030,
                fontWeight: FontWeight.w500,
                color: AppColor.textGreyColor,
              ),
              SizedBox(height: height * 0.02),

              MyMontserratText(
                textAlign: TextAlign.center,
                text: AppStrings.fullname,
                fontWeight: FontWeight.w600,
                color: AppColor.textBlackColor,
                fontSize: width * 0.040,
              ),
              SizedBox(height: height * 0.01),
              CustomTextField(
                textFieldHeight: height * 0.07,
                // focusNode: emailFocusNode,
                controller: controller.emailController,
                hintText: "Enter your full name",
                keyboardType: TextInputType.emailAddress,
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
                fillColor: AppColor.primaryColor1,
                validator: Validator.validateEmail,
              ),
              SizedBox(height: height * 0.02),
              // --------- Password Input ---------
              MyMontserratText(
                textAlign: TextAlign.center,
                text: AppStrings.contactPhoneNumber,
                fontWeight: FontWeight.w600,
                color: AppColor.textBlackColor,
                fontSize: width * 0.040,
              ),
              SizedBox(height: height * 0.01),
              CustomTextField(
                // focusNode: emailFocusNode,
                controller: controller.phoneController,
                hintText: "Enter contact phone number",
                keyboardType: TextInputType.phone,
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
                fillColor: AppColor.primaryColor1,
                validator: Validator.validateEmail,
              ),
              SizedBox(height: height * 0.01),
              MyMontserratText(
                textAlign: TextAlign.center,
                text: AppStrings.password,
                fontWeight: FontWeight.w600,
                color: AppColor.textBlackColor,
                fontSize: width * 0.040,
              ),

              Obx(
                () => CustomTextField(
                  controller: controller.passwordController,
                  hintText: "Enter your password",
                  keyboardType: TextInputType.visiblePassword,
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
                  suffixIcon: GestureDetector(
                    onTap: controller.togglePasswordVisibility,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: width * 0.04,
                        vertical: height * 0.02,
                      ),
                      child: SvgPicture.asset(
                        controller.isObscure.value
                            ? AppSvg.eyeClose
                            : AppSvg.eyeOpen,
                        height: height * 0.03,
                        width: width * 0.01,
                      ),
                    ),
                  ),
                  fillColor: AppColor.primaryColor1,
                  validator: Validator.validatePassword,
                ),
              ),

              SizedBox(height: height * 0.03),

              // --------- Checkbox & Description ---------
              Obx(
                () => Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: controller.toggleCheckbox,
                      child: SvgPicture.asset(
                        controller.isChecked.value
                            ? AppSvg.checkboxclick
                            : AppSvg.checkboxempty,
                        height: height * 0.03,
                        width: height * 0.03,
                      ),
                    ),
                    SizedBox(width: width * 0.01),
                    Expanded(
                      child: GestureDetector(
                        onTap: controller.toggleCheckbox,
                        child: MyMontserratText(
                          maxLines: 2,
                          text: AppStrings.logindescription,
                          height: 1.3,
                          fontWeight: FontWeight.w700,
                          color: AppColor.textGreyColor,
                          fontSize: width * 0.035,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: height * 0.1),

              // --------- Login Button ---------
              ReusableButton(
                borderRadius: 10.0,
                onTap: () {},

                height: height * 0.06,
                width: width,
                text: "Send OTP",
                backgroundColor: AppColor.primaryColor2,
                textColor: AppColor.primaryColor1,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
