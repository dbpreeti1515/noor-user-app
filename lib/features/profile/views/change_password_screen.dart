import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/authentication/views/screens/change_password_controller.dart';
import 'package:seer_app/utils/components/appbar/custom_app_bar.dart';
import 'package:seer_app/utils/components/buttons/textButton.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/customeTextField.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_strings.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/validators/validators.dart';

class ChangePasswordScreen extends StatelessWidget {
  final ChangePasswordController controller = Get.put(
    ChangePasswordController(),
  );
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            CustomAppBar(
              title: AppStrings.changePassword,
              height: height,
              width: width,
              onBack: () => context.pop(),
            ),
            SizedBox(height: height * 0.03),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.05,
                vertical: height * 0.00,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyMontserratText(
                      textAlign: TextAlign.center,
                      text: AppStrings.currentPassword,
                      fontWeight: FontWeight.w600,
                      color: AppColor.textBlackColor,
                      fontSize: width * 0.035,
                    ),
                    SizedBox(height: height * 0.01),
                    Obx(
                      () => CustomTextField(
                        validator: Validator.validatePassword,
                        controller: controller.currentPasswordController,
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
                              horizontal: width * 0.02,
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
                        validation: Validator.validatePassword,
                      ),
                    ),
                    SizedBox(height: height * 0.01),
                    MyMontserratText(
                      textAlign: TextAlign.start,
                      text: AppStrings.newpassword,
                      fontWeight: FontWeight.w600,
                      color: AppColor.textBlackColor,
                      fontSize: width * 0.035,
                    ),
                    SizedBox(height: height * 0.01),
                    Obx(
                      () => CustomTextField(
                        validator: Validator.validatePassword,

                        controller: controller.newPasswordController,
                        hintText: "Create new password",
                        keyboardType: TextInputType.visiblePassword,
                        isPassword: controller.isObscurenewpass.value,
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
                          onTap: controller.toggleNewPasswordVisibility,
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: width * 0.02,
                              vertical: height * 0.02,
                            ),
                            child: SvgPicture.asset(
                              controller.isObscurenewpass.value
                                  ? AppSvg.eyeClose
                                  : AppSvg.eyeOpen,
                              height: height * 0.03,
                              width: width * 0.01,
                            ),
                          ),
                        ),
                        fillColor: Colors.white,
                      ),
                    ),
                    SizedBox(height: height * 0.01),
                    MyMontserratText(
                      textAlign: TextAlign.center,
                      text: AppStrings.confirmpassword,
                      fontWeight: FontWeight.w600,
                      color: AppColor.black,
                      fontSize: width * 0.040,
                    ),
                    SizedBox(height: height * 0.01),
                    Obx(
                      () => CustomTextField(
                        controller: controller.confirmPasswordController,
                        hintText: "Enter your confirm password",
                        keyboardType: TextInputType.visiblePassword,
                        isPassword: controller.isObscureConfirm.value,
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
                        suffixIcon: GestureDetector(
                          onTap: controller.toggleConfirmPasswordVisibility,
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: width * 0.02,
                              vertical: height * 0.02,
                            ),
                            child: SvgPicture.asset(
                              controller.isObscureConfirm.value
                                  ? AppSvg.eyeClose
                                  : AppSvg.eyeOpen,
                              height: height * 0.03,
                              width: width * 0.01,
                            ),
                          ),
                        ),
                        fillColor: Colors.white,
                        validator:
                            (value) => Validator.validateConfirmPassword(
                              value: value,
                              valController:
                                  controller.newPasswordController.text,
                            ),
                      ),
                    ),

                    SizedBox(height: height * 0.3),

                    ReusableButton(
                      borderRadius: 5,
                      onTap: () {
                        // if (_formKey.currentState!.validate()) {
                        //   // Submit the form
                        // }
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
            ),
          ],
        ),
      ),
    );
  }
}
