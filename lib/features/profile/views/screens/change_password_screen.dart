import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/profile/controller/change_password_controller.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/utils/validators/validators.dart';

class ChangePasswordScreen extends StatelessWidget {
  final ChangePasswordController controller = Get.put(
    ChangePasswordController(),
  );
  final _formKey = GlobalKey<FormState>();

  ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    return Scaffold(
      appBar: SimpleAppbar(
        title: L10n.tr.changePassword,
        leadingIcon: Icon(Icons.arrow_back),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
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
                      text: L10n.tr.currentPassword,
                      fontWeight: FontWeight.w600,
                      color: AppColor.textBlackColor,
                      fontSize: width * 0.035,
                    ),
                    Obx(
                      () => CustomTextField(
                        validator: Validator.validatePassword,
                        controller: controller.currentPasswordController,
                        hintText: L10n.tr.enterYourPassword,
                        keyboardType: TextInputType.visiblePassword,
                        isPassword: controller.isObscure.value,
                        prefixIcon: SvgPicture.asset(
                          AppSvg.lock,
                          fit: BoxFit.scaleDown,
                        ),
                        suffixIcon: GestureDetector(
                          onTap: controller.togglePasswordVisibility,
                          child: SvgPicture.asset(
                            controller.isObscure.value
                                ? AppSvg.eyeClose
                                : AppSvg.eyeOpen,
                            fit: BoxFit.scaleDown,
                          ),
                        ),
                        fillColor: Colors.white,
                      ),
                    ),
                    SizedBox(height: height * 0.01),
                    MyMontserratText(
                      textAlign: TextAlign.start,
                      text: L10n.tr.newpassword,
                      fontWeight: FontWeight.w600,
                      color: AppColor.textBlackColor,
                      fontSize: width * 0.035,
                    ),
                    Obx(
                      () => CustomTextField(
                        validator: Validator.validatePassword,

                        controller: controller.newPasswordController,
                        hintText: L10n.tr.createNewPassword,
                        keyboardType: TextInputType.visiblePassword,
                        isPassword: controller.isObscurenewpass.value,
                        prefixIcon: SvgPicture.asset(
                          AppSvg.lock,
                          fit: BoxFit.scaleDown,
                        ),
                        suffixIcon: GestureDetector(
                          onTap: controller.toggleNewPasswordVisibility,
                          child: SvgPicture.asset(
                            controller.isObscurenewpass.value
                                ? AppSvg.eyeClose
                                : AppSvg.eyeOpen,
                            fit: BoxFit.scaleDown,
                          ),
                        ),
                        fillColor: Colors.white,
                      ),
                    ),
                    SizedBox(height: height * 0.01),
                    MyMontserratText(
                      textAlign: TextAlign.center,
                      text: L10n.tr.confirmpassword,
                      fontWeight: FontWeight.w600,
                      color: AppColor.textBlackColor,
                      fontSize: width * 0.035,
                    ),
                    Obx(
                      () => CustomTextField(
                        controller: controller.confirmPasswordController,
                        hintText: L10n.tr.enterConfirmPassword,
                        keyboardType: TextInputType.visiblePassword,
                        isPassword: controller.isObscureConfirm.value,
                        prefixIcon: SvgPicture.asset(
                          AppSvg.lock,
                          fit: BoxFit.scaleDown,
                        ),
                        suffixIcon: GestureDetector(
                          onTap: controller.toggleConfirmPasswordVisibility,
                          child: SvgPicture.asset(
                            controller.isObscureConfirm.value
                                ? AppSvg.eyeClose
                                : AppSvg.eyeOpen,
                            fit: BoxFit.scaleDown,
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
                    SizedBox(height: height * 0.01),
                    Row(
                      children: [
                        const Spacer(),
                        InkWell(
                          onTap: () {
                            context.push(AppRoutes.forgotPass);
                          },
                          child: MyMontserratText(
                            text: L10n.tr.forgotpass,
                            color: AppColor.textGrey,
                            fontSize: width * 0.03,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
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
              // if (_formKey.currentState!.validate()) {
              //   // Submit the form
              // }
              // controller.updateProfile(context);
              context.pop();
            },
            height: height * 0.06,
            width: width,
            text: L10n.tr.submit,
            backgroundColor: AppColor.primaryColor2,
            textColor: AppColor.primaryColor1,
          ),
        ),
      ),
    );
  }
}
