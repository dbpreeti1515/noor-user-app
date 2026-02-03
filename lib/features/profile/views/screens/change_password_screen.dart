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
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/validators/validators.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ChangePasswordController());
    final formKey = GlobalKey<FormState>();
    final sizer = AppSizer(context);
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          controller.clearControllers();
        }
      },
      child: Scaffold(
        appBar: SimpleAppbar(
          title: L10n.tr.changePassword,
          leadingIcon: Icon(Icons.arrow_back),
          leadingTap: () {
            context.pop();
            controller.clearControllers();
          },
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: sizer.h(28)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: sizer.w(21),
                  vertical: 0,
                ),
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MyMontserratText(
                        textAlign: TextAlign.center,
                        text: L10n.tr.currentPassword,
                        fontWeight: FontWeight.w600,
                        color: AppColor.textBlackColor,
                        fontSize: sizer.w(15),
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
                      SizedBox(height: sizer.h(9)),
                      MyMontserratText(
                        textAlign: TextAlign.start,
                        text: L10n.tr.newpassword,
                        fontWeight: FontWeight.w600,
                        color: AppColor.textBlackColor,
                        fontSize: sizer.w(15),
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
                      SizedBox(height: sizer.h(9)),
                      MyMontserratText(
                        textAlign: TextAlign.center,
                        text: L10n.tr.confirmpassword,
                        fontWeight: FontWeight.w600,
                        color: AppColor.textBlackColor,
                        fontSize: sizer.w(15),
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
                      SizedBox(height: sizer.h(9)),
                      Row(
                        children: [
                          const Spacer(),
                          InkWell(
                            onTap: () {},
                            child: MyMontserratText(
                              text: L10n.tr.forgotpass,
                              color: AppColor.textGrey,
                              fontSize: sizer.w(13),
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
            padding: EdgeInsets.all(sizer.w(21)),
            child: ReusableButton(
              onTap: () {
                if (formKey.currentState!.validate()) {
                  // Submit the form
                  controller.updatePassword(context);
                }
                // controller.updateProfile(context);
                // context.pop();
              },
              height: sizer.h(56),
              width: double.infinity,
              text: L10n.tr.submit,
              backgroundColor: AppColor.primaryColor2,
              textColor: AppColor.primaryColor1,
            ),
          ),
        ),
      ),
    );
  }
}
