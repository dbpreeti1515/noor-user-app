import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/authentication/controller/create_password_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/snackbar/app_snackbar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/constants/enum.dart';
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
                    text: L10n.tr.createpass,
                    fontWeight: FontWeight.w700,
                    color: AppColor.primaryColor2,
                    fontSize: width * 0.060,
                  ),
                  SizedBox(height: height * 0.01),
                  MyMontserratText(
                    textAlign: TextAlign.start,
                    text: L10n.tr.createPasswordDescription,
                    fontWeight: FontWeight.w500,
                    color: AppColor.textGreyColor,
                    maxLines: 5,
                    fontSize: width * 0.031,
                  ),
                  SizedBox(height: height * 0.02),
                  MyMontserratText(
                    textAlign: TextAlign.center,
                    text: L10n.tr.newpassword,
                    fontWeight: FontWeight.w600,
                    color: AppColor.textBlackColor,
                    fontSize: width * 0.037,
                  ),
                  Obx(
                    () => CustomTextField(
                      validator: Validator.validatePassword,
                      controller: controller.newPasswordController,
                      borderRadius: width * .03,
                      hintText: L10n.tr.createNewPassword,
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
                  SizedBox(height: height * 0.02),
                  MyMontserratText(
                    textAlign: TextAlign.start,
                    text: L10n.tr.confirmpassword,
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
                      borderRadius: width * .03,
                      controller: controller.confirmPasswordController,
                      hintText: L10n.tr.confirmPasswordHint,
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
                    ),
                  ),
                  SizedBox(height: height * 0.32),

                  ReusableButton(
                    onTap: () {
                      // if (formKey1.currentState!.validate()) {
                      //   context.pushNamed(RouteConstants.login);
                      // }
                      ///---------Logout ----------
                      AppSnackBar.showSnackbar(
                        type: SnackbarType.info,
                        context: context,
                        title: 'Logout',
                        message: L10n.tr.passwordCreatedSuccessfullyLoginAgain,
                      );
                      context.pushNamed(RouteConstants.login);
                    },
                    height: height * 0.05,
                    borderRadius: 10.0,
                    width: width,
                    text: L10n.tr.createpass,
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
