import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/company_driver/authentication/controller/create_password_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_textfield.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/utils/validators/validators.dart';

class CreatePasswordScreen extends StatelessWidget {
  final String origin;
  final String phoneNumber;
  CreatePasswordScreen({
    super.key,
    required this.origin,
    required this.phoneNumber,
  });

  CreatePasswordController get controller {
    if (!Get.isRegistered<CreatePasswordController>()) {
      Get.put(CreatePasswordController());
    }
    return Get.find<CreatePasswordController>();
  }

  final formKey1 = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: sizer.w(21),
            vertical: sizer.h(10),
          ),
          child: SingleChildScrollView(
            child: Form(
              key: formKey1,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: sizer.h(80)),
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.start,
                  //   children: [
                  //     GestureDetector(
                  //       onTap: () {
                  //         context.pop();
                  //       },
                  //       child: SvgPicture.asset(
                  //         AppSvg.backbutton,
                  //         height: sizer.h(12),
                  //         width: sizer.w(6),
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  // SizedBox(height: sizer.h(30)),
                  MyMontserratText(
                    textAlign: TextAlign.center,
                    text: L10n.tr.dr_createPassword,
                    fontWeight: FontWeight.w700,
                    color: AppColor.primaryColor2,
                    fontSize: sizer.w(26),
                  ),
                  SizedBox(height: sizer.h(10)),
                  MyMontserratText(
                    textAlign: TextAlign.start,
                    text: L10n.tr.dr_createPassDescription,
                    fontWeight: FontWeight.w500,
                    color: AppColor.textGreyColor,
                    maxLines: 5,
                    fontSize: sizer.w(13),
                  ),
                  SizedBox(height: sizer.h(20)),
                  MyMontserratText(
                    textAlign: TextAlign.center,
                    text: L10n.tr.dr_newPassword,
                    fontWeight: FontWeight.w600,
                    color: AppColor.textBlackColor,
                    fontSize: sizer.w(16),
                  ),
                  Obx(
                    () => CustomTextField(
                      validator: Validator.validatePassword,
                      controller: controller.newPasswordController,
                      borderRadius: sizer.w(12),
                      hintText: L10n.tr.dr_createNewPasswordHint,
                      keyboardType: TextInputType.visiblePassword,
                      isPassword: controller.isObscure.value,
                      prefixIcon: SvgPicture.asset(
                        AppSvg.lock,
                        height: sizer.h(28),
                        width: sizer.w(4),
                        fit: BoxFit.scaleDown,
                      ),
                      suffixIcon: GestureDetector(
                        onTap: controller.togglePasswordVisibility,
                        child: SvgPicture.asset(
                          controller.isObscure.value
                              ? AppSvg.eyeClose
                              : AppSvg.eyeOpen,
                          height: sizer.h(28),
                          width: sizer.w(4),
                          fit: BoxFit.scaleDown,
                        ),
                      ),
                      fillColor: Colors.white,
                    ),
                  ),
                  SizedBox(height: sizer.h(20)),
                  MyMontserratText(
                    textAlign: TextAlign.start,
                    text: L10n.tr.dr_confirmPassword,
                    fontWeight: FontWeight.w600,
                    color: AppColor.textBlackColor,
                    fontSize: sizer.w(16),
                  ),
                  Obx(
                    () => CustomTextField(
                      validator:
                          (value) => Validator.validateConfirmPassword(
                            value: value,
                            valController:
                                controller.newPasswordController.text,
                          ),
                      borderRadius: sizer.w(12),
                      controller: controller.confirmPasswordController,
                      hintText: L10n.tr.dr_confirmPasswordHint,
                      keyboardType: TextInputType.visiblePassword,
                      isPassword: controller.isObscureConfirm.value,
                      prefixIcon: SvgPicture.asset(
                        AppSvg.lock,
                        height: sizer.h(28),
                        width: sizer.w(4),
                        fit: BoxFit.scaleDown,
                      ),
                      suffixIcon: GestureDetector(
                        onTap: controller.toggleConfirmPasswordVisibility,
                        child: SvgPicture.asset(
                          controller.isObscureConfirm.value
                              ? AppSvg.eyeClose
                              : AppSvg.eyeOpen,
                          height: sizer.h(28),
                          width: sizer.w(4),
                          fit: BoxFit.scaleDown,
                        ),
                      ),
                      fillColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: sizer.w(21),
          vertical: sizer.h(16),
        ),
        child: SafeArea(
          child: ReusableButton(
            onTap: () async {
              if (formKey1.currentState?.validate() ?? false) {
                final success = await controller.resetPassword(
                  phoneNumber,
                  context,
                );
                if (success) {
                  controller.clearControllers();
                  if (origin.toLowerCase() == 'forgot_password' ||
                      origin.toLowerCase() == 'login') {
                    if (context.mounted) {
                      context.pushNamed(AppRoutes.customerLogin);
                    }
                  } else {
                    if (context.mounted) {
                      context.goNamed(AppRoutes.driverBottomBar);
                    }
                  }
                }
              }
            },
            text: L10n.tr.dr_createPassword,
            backgroundColor: AppColor.primaryColor2,
            textColor: AppColor.primaryColor1,
          ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
        ),
      ),
    );
  }
}
