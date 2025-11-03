import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/authentication/controller/create_password_controller.dart';
import 'package:seer_app/utils/components/buttons/textbutton.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/customeTextField.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_strings.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/utils/validators/validators.dart';

class CreatePasswordScreen extends StatelessWidget {
  CreatePasswordScreen({super.key});

  final CreatePasswordController controller = Get.put(
    CreatePasswordController(),
  );
  final formKey1 = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.05,
            vertical: height * 0.01,
          ),
          child: SingleChildScrollView(
            child: Form(
              key: formKey1,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: height * 0.08),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      GestureDetector(
                        onTap: () {
                          context.pop();
                        },
                        child: SvgPicture.asset(
                          AppSvg.backbutton,
                          height: height * 0.013,
                          width: width * 0.014,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: height * 0.03),
                  MyMontserratText(
                    textAlign: TextAlign.center,
                    text: AppStrings.createpass,
                    fontWeight: FontWeight.w700,
                    color: AppColor.primaryColor2,
                    fontSize: width * 0.060,
                  ),
                  SizedBox(height: height * 0.01),
                  MyMontserratText(
                    textAlign: TextAlign.start,
                    text:
                        "Create a strong password to secure your account. Use at least 8 characters, including uppercase letters, numbers, and special symbols.",
                    fontWeight: FontWeight.w500,
                    color: AppColor.textGreyColor,
                    maxLines: 5,
                    fontSize: width * 0.031,
                  ),
                  SizedBox(height: height * 0.02),
                  MyMontserratText(
                    textAlign: TextAlign.center,
                    text: AppStrings.newpassword,
                    fontWeight: FontWeight.w600,
                    color: AppColor.textBlackColor,
                    fontSize: width * 0.037,
                  ),
                  Obx(
                    () => CustomTextField(
                      validator: Validator.validatePassword,
                      controller: controller.newPasswordController,
                      textFieldHeight: width * .14,
                      borderRadius: width * .03,
                      hintText: "Create New Password",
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
                      // validator: (value) => Validator.validateConfirmPassword(
                      //   value: value,
                      //   valController: controller.passwordController.text,
                      // ),
                    ),
                  ),
                  SizedBox(height: height * 0.02),
                  MyMontserratText(
                    textAlign: TextAlign.start,
                    text: AppStrings.confirmpassword,
                    fontWeight: FontWeight.w600,
                    color: AppColor.textBlackColor,
                    fontSize: width * 0.037,
                  ),
                  Obx(
                    () => CustomTextField(
                      validator:
                          (value) => Validator.validateConfirmPassword(
                            value: value,
                            valController:
                                controller.newPasswordController.text,
                          ),
                      textFieldHeight: width * .14,
                      borderRadius: width * .03,
                      controller: controller.confirmPasswordController,
                      hintText: "Confirm  Password",
                      keyboardType: TextInputType.visiblePassword,
                      isPassword: controller.isObscureConfirm.value,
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
                    ),
                  ),
                  SizedBox(height: height * 0.32),

                  ReusableButton(
                    onTap: () {
                      // if (formKey1.currentState!.validate()) {
                      //   context.pushNamed(RouteConstants.login);
                      // }
                      context.pushNamed(RouteConstants.login);
                    },
                    height: height * 0.05,
                    borderRadius: 10.0,
                    width: width,
                    text: AppStrings.createpass,
                    backgroundColor: AppColor.primaryColor2,
                    textColor: AppColor.primaryColor1,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
