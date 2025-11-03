import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/authentication/controller/signup_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/customeTextField.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_strings.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/utils/validators/validators.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});
  final SignupController controller = Get.put(SignupController());
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    //-----------this line for an appbar colour----------------
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );
    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.05,
          vertical: height * 0.01,
        ),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: height * 0.09),
                SvgPicture.asset(
                  AppSvg.signUpLogo,
                  height: height * 0.0666,
                  width: width * 0.517,
                ),
                SizedBox(height: height * 0.03),
                MyMontserratText(
                  text: AppStrings.createYourAccount,
                  fontSize: width * 0.055,
                  fontWeight: FontWeight.w700,
                  color: AppColor.textBlackColor,
                ),
                MyMontserratText(
                  text: AppStrings.createYourAccountdesc,
                  fontSize: width * 0.032,
                  fontWeight: FontWeight.w500,
                  color: AppColor.textGreyColor,
                ),
                SizedBox(height: height * 0.03),

                MyMontserratText(
                  textAlign: TextAlign.center,
                  text: AppStrings.fullname,
                  fontWeight: FontWeight.w600,
                  color: AppColor.textBlackColor,
                  fontSize: width * 0.040,
                ),
                CustomTextField(
                  controller: controller.emailController,
                  hintText: "Enter user full name",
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
                  fillColor: Colors.white,
                  textFieldHeight: width * .14,
                  borderRadius: width * .03,
                  validator: Validator.validateFullName,
                ),
                SizedBox(height: height * 0.01),

                // --------- Password Input ---------
                MyMontserratText(
                  textAlign: TextAlign.center,
                  text: AppStrings.contactPhoneNumber,
                  fontWeight: FontWeight.w600,
                  color: AppColor.textBlackColor,
                  fontSize: width * 0.037,
                ),
                CustomTextField(
                  controller: controller.phoneController,
                  hintText: "Enter contact phone number",
                  keyboardType: TextInputType.phone,
                  prefixIcon: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.02,
                      vertical: height * 0.02,
                    ),
                    child: SvgPicture.asset(
                      AppSvg.call,
                      height: height * 0.03,
                      width: width * 0.01,
                    ),
                  ),
                  fillColor: Colors.white,
                  textFieldHeight: width * .14,
                  borderRadius: width * .03,
                  validator: Validator.validateContactNo,
                ),
                SizedBox(height: height * 0.01),
                MyMontserratText(
                  textAlign: TextAlign.center,
                  text: AppStrings.password,
                  fontWeight: FontWeight.w600,
                  color: AppColor.textBlackColor,
                  fontSize: width * 0.037,
                ),

                Obx(
                  () => CustomTextField(
                    controller: controller.passwordController,
                    hintText: "Enter your password",
                    keyboardType: TextInputType.visiblePassword,
                    isPassword: controller.isObscure.value,
                    textFieldHeight: width * .14,
                    borderRadius: width * .03,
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
                    fillColor: Colors.white,
                    validator: Validator.validatePassword,
                  ),
                ),
                SizedBox(height: height * 0.02),

                // --------- Checkbox & Description ---------
                Row(
                  children: [
                    Obx(() {
                      return GestureDetector(
                        onTap: controller.toggleCheckbox,
                        child: SvgPicture.asset(
                          controller.isChecked.value
                              ? AppSvg.checkboxclick
                              : AppSvg.checkboxempty,
                          height: height * 0.03,
                          width: height * 0.03,
                        ),
                      );
                    }),
                    SizedBox(width: width * .02),
                    MyMontserratText(
                      text: AppStrings.agreeWith,
                      color: AppColor.textGreyColor,
                      fontSize: width * 0.035,
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(width: width * .01),
                    MyMontserratText(
                      text: AppStrings.termsAndConditions,
                      color: AppColor.textColor,
                      fontSize: width * 0.035,
                      fontWeight: FontWeight.w500,
                      textDecoration: TextDecoration.underline,
                    ),
                  ],
                ),
                SizedBox(height: height * 0.15),
                // --------- Login Button ---------
                ReusableButton(
                  borderRadius: 10.0,
                  onTap: () {
                    if (formKey.currentState!.validate()) {
                      context.pushNamed(RouteConstants.otpVerification);
                    }
                    // context.pushNamed(RouteConstants.otpVerification);
                  },
                  height: height * 0.05,
                  width: width,
                  text: AppStrings.sendOtp,
                  backgroundColor: AppColor.primaryColor2,
                  textColor: AppColor.primaryColor1,
                ),
                SizedBox(height: height * 0.025),
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      MyMontserratText(
                        text: AppStrings.iAlreadyHaveAnAccount,
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.w500,
                        color: AppColor.textBlackColor,
                      ),
                      GestureDetector(
                        onTap: () {
                          context.pushNamed(RouteConstants.login);
                        },
                        child: MyMontserratText(
                          text: AppStrings.login,
                          fontSize: width * 0.04,
                          fontWeight: FontWeight.w500,
                          color: AppColor.primaryColor2,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
