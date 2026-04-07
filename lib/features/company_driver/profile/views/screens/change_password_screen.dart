import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:seer_app/features/company_driver/profile/controller/change_password_controller.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/textfields/custom_textfield.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/validators/validators.dart';

class ChangePasswordScreen extends StatelessWidget {
  final ChangePasswordController controller = Get.put(
    ChangePasswordController(),
  );
  final _formKey = GlobalKey<FormState>();

  ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Scaffold(
      appBar: SimpleAppbar(
        title: L10n.tr.dr_changePassword,
        leadingIcon: Icon(Icons.arrow_back),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: sizer.w(21.5),
            vertical: sizer.w(28),
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(
                  () => CustomTextField(
                    labalText: L10n.tr.dr_password,
                    controller: controller.currentPasswordController,
                    hintText: L10n.tr.dr_enterYourPassword,
                    keyboardType: TextInputType.visiblePassword,
                    isPassword: controller.isObscure.value,
                    prefixIcon: SvgPicture.asset(
                      AppSvg.lock,
                      height: sizer.h(27.96), // 932 * 0.03
                      width: sizer.w(4.3), // 430 * 0.01
                      fit: BoxFit.scaleDown,
                    ),
                    suffixIcon: GestureDetector(
                      onTap: controller.togglePasswordVisibility,
                      child: Padding(
                        padding: EdgeInsets.only(right: sizer.w(20)),
                        child: SvgPicture.asset(
                          controller.isObscure.value
                              ? AppSvg.eyeClose
                              : AppSvg.eyeOpen,
                          width: sizer.w(22),
                        ),
                      ),
                    ),
                    fillColor: Colors.white,
                    borderRadius: sizer.w(12.9), // 430 * 0.03
                    validator: Validator.validatePassword,
                  ),
                ),
                SizedBox(height: sizer.h(9.32)),
                Obx(
                  () => CustomTextField(
                    labalText: L10n.tr.dr_newPassword,
                    controller: controller.newPasswordController,
                    hintText: L10n.tr.dr_createNewPassword,
                    keyboardType: TextInputType.visiblePassword,
                    isPassword: controller.isObscurenewpass.value,
                    prefixIcon: SvgPicture.asset(
                      AppSvg.lock,
                      height: sizer.h(27.96), // 932 * 0.03
                      width: sizer.w(4.3), // 430 * 0.01
                      fit: BoxFit.scaleDown,
                    ),
                    suffixIcon: GestureDetector(
                      onTap: controller.toggleNewPasswordVisibility,
                      child: Padding(
                        padding: EdgeInsets.only(right: sizer.w(20)),
                        child: SvgPicture.asset(
                          controller.isObscurenewpass.value
                              ? AppSvg.eyeClose
                              : AppSvg.eyeOpen,
                          width: sizer.w(22),
                        ),
                      ),
                    ),
                    fillColor: Colors.white,
                    borderRadius: sizer.w(12.9), // 430 * 0.03
                    validator: Validator.validatePassword,
                  ),
                ),
                SizedBox(height: sizer.h(9.32)),
                Obx(
                  () => CustomTextField(
                    labalText: L10n.tr.dr_confirmPassword,
                    controller: controller.confirmPasswordController,
                    hintText: L10n.tr.dr_enterYourConfirmPassword,
                    keyboardType: TextInputType.visiblePassword,
                    isPassword: controller.isObscureConfirm.value,
                    prefixIcon: SvgPicture.asset(
                      AppSvg.lock,
                      height: sizer.h(27.96), // 932 * 0.03
                      width: sizer.w(4.3), // 430 * 0.01
                      fit: BoxFit.scaleDown,
                    ),
                    suffixIcon: GestureDetector(
                      onTap: controller.toggleConfirmPasswordVisibility,
                      child: Padding(
                        padding: EdgeInsets.only(right: sizer.w(20)),
                        child: SvgPicture.asset(
                          controller.isObscureConfirm.value
                              ? AppSvg.eyeClose
                              : AppSvg.eyeOpen,
                          width: sizer.w(22),
                        ),
                      ),
                    ),
                    fillColor: Colors.white,
                    borderRadius: sizer.w(12.9), // 430 * 0.03
                    validator:
                        (value) => Validator.validateConfirmPassword(
                          value: value,
                          valController: controller.newPasswordController.text,
                        ),
                  ),
                ),
              ],
            ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(sizer.w(21.5)),
          child: ReusableButton(
            borderRadius: 8,
            onTap: () {
              // if (_formKey.currentState!.validate()) {
              //   // Submit the form
              // }
              // controller.updateProfile(context);
              if (_formKey.currentState!.validate()) {
                // Submit the form
                controller.updatePassword(context);
              }
              // AppSnackBar.showSnackbar(
              //   context: context,
              //   title: L10n.tr.dr_passwordChangedSuccessfully,
              // );
              // context.pop();
            },
            text: L10n.tr.dr_submit,
            backgroundColor: AppColor.primaryColor2,
            textColor: AppColor.primaryColor1,
          ),
        ),
      ),
    );
  }
}















