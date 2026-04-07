import 'package:flutter/material.dart' hide FlutterError;
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/single_driver/authentication/controller/signup_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_textfield.dart';
import 'package:seer_app/utils/components/textfields/phone_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/utils/validators/validators.dart';

class SDSignupScreen extends StatelessWidget {
  SDSignupScreen({super.key});
  final SignupController controller = Get.put(SignupController());

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final sizer = AppSizer(context);

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: sizer.w(21.5),
          vertical: sizer.h(9.32),
        ),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: sizer.h(84)),
              SvgPicture.asset(
                AppSvg.logo,
                height: sizer.w(60.2),
                width: sizer.w(222.31),
                fit: BoxFit.contain,
              ),
              SizedBox(height: sizer.h(28)),
              MyMontserratText(
                text: L10n.tr.sd_createYourAccount,
                fontSize: sizer.w(23.65),
                fontWeight: FontWeight.w700,
                color: AppColor.textBlackColor,
              ),
              MyMontserratText(
                text: L10n.tr.sd_createYourAccountDesc,
                fontSize: sizer.w(14),
                fontWeight: FontWeight.w500,
                color: AppColor.textGreyColor,
              ),
              SizedBox(height: sizer.h(16)),

              // --------- Full Name ---------
              CustomTextField(
                controller: controller.fullNameController,
                labalText: L10n.tr.sd_fullName,
                hintText: L10n.tr.sd_enterUserFullName,
                keyboardType: TextInputType.name,
                prefixIcon: SvgPicture.asset(
                  AppSvg.profileLogo,
                  height: sizer.h(27.96),
                  width: sizer.w(4.3),
                  fit: BoxFit.scaleDown,
                ),
                fillColor: Colors.white,
                borderRadius: sizer.w(12.9),
                validator: Validator.validateFullName,
              ),
              SizedBox(height: sizer.h(9.32)),

              // --------- Phone Number ---------
              PhoneInputField(controller: controller.phoneController),
              SizedBox(height: sizer.h(9.32)),

              // --------- Email ---------
              CustomTextField(
                controller: controller.emailController,
                labalText: L10n.tr.sd_email,
                hintText: L10n.tr.sd_enterEmail,
                keyboardType: TextInputType.emailAddress,
                prefixIcon: SvgPicture.asset(
                  AppSvg.emailIcon,
                  height: sizer.h(27.96),
                  width: sizer.w(4.3),
                  fit: BoxFit.scaleDown,
                ),
                fillColor: Colors.white,
                borderRadius: sizer.w(12.9),
                validator: Validator.validateEmail,
              ),
              SizedBox(height: sizer.h(9.32)),

              // --------- Password ---------
              Obx(
                () => CustomTextField(
                  labalText: L10n.tr.sd_password,
                  controller: controller.passwordController,
                  hintText: L10n.tr.sd_enterYourPassword,
                  keyboardType: TextInputType.visiblePassword,
                  isPassword: controller.isObscure.value,
                  borderRadius: sizer.w(12.9),
                  fillColor: Colors.white,
                  prefixIcon: SvgPicture.asset(
                    AppSvg.lock,
                    height: sizer.h(27.96),
                    width: sizer.w(4.3),
                    fit: BoxFit.scaleDown,
                  ),
                  suffixIcon: GestureDetector(
                    onTap: controller.togglePasswordVisibility,
                    child: SvgPicture.asset(
                      controller.isObscure.value
                          ? AppSvg.eyeClose
                          : AppSvg.eyeOpen,
                      width: sizer.w(22),
                    ),
                  ),
                  validator: Validator.validatePassword,
                ),
              ),
              SizedBox(height: sizer.h(9.32)),

              // --------- Confirm Password ---------
              Obx(
                () => CustomTextField(
                  labalText: L10n.tr.sd_confirmPassword,
                  controller: controller.confirmPasswordController,
                  hintText: L10n.tr.sd_confirmPassword,
                  keyboardType: TextInputType.visiblePassword,
                  isPassword: controller.isConfirmObscure.value,
                  borderRadius: sizer.w(12.9),
                  fillColor: Colors.white,
                  prefixIcon: SvgPicture.asset(
                    AppSvg.lock,
                    height: sizer.h(27.96),
                    width: sizer.w(4.3),
                    fit: BoxFit.scaleDown,
                  ),
                  suffixIcon: GestureDetector(
                    onTap: controller.toggleConfirmPasswordVisibility,
                    child: SvgPicture.asset(
                      controller.isConfirmObscure.value
                          ? AppSvg.eyeClose
                          : AppSvg.eyeOpen,
                      width: sizer.w(22),
                    ),
                  ),
                  validator:
                      (value) => Validator.validateConfirmPassword(
                        value: value,
                        valController: controller.passwordController.text,
                      ),
                ),
              ),
              SizedBox(height: sizer.h(16)),

              // --------- Terms & Conditions ---------
              Row(
                children: [
                  Obx(() {
                    return GestureDetector(
                      onTap: controller.toggleCheckbox,
                      child: SvgPicture.asset(
                        controller.isChecked.value
                            ? AppSvg.checkboxclick
                            : AppSvg.checkboxempty,
                        height: sizer.h(27.96),
                        fit: BoxFit.scaleDown,
                        width: sizer.h(27.96),
                      ),
                    );
                  }),
                  SizedBox(width: sizer.w(8.6)),
                  MyMontserratText(
                    text: L10n.tr.sd_agreeWith,
                    color: AppColor.textGreyColor,
                    fontSize: sizer.w(15.05),
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(width: sizer.w(4.3)),
                  GestureDetector(
                    onTap: () {
                      context.pushNamed(AppRoutes.termsAndCondition);
                    },
                    child: MyMontserratText(
                      text: L10n.tr.sd_termsAndConditions,
                      color: AppColor.textColor,
                      fontSize: sizer.w(15.05),
                      fontWeight: FontWeight.w500,
                      textDecoration: TextDecoration.underline,
                    ),
                  ),
                ],
              ),
              SizedBox(height: sizer.h(30)),
              ReusableButton(
                borderRadius: 10.0,
                onTap: () async {
                  if (formKey.currentState!.validate()) {
                    if (controller.isChecked.value == true) {
                      bool success = await controller.signup(context);
                      if (success) {
                        if (context.mounted) {
                          context.pushNamed(
                            AppRoutes.otpVerification,
                            extra: {
                              'number':
                                  controller
                                      .phoneController
                                      .value
                                      .international,
                            },
                          );
                        }
                        controller.clearControllers();
                      }
                    } else {
                      Fluttertoast.showToast(msg: L10n.tr.sd_acceptTerms);
                    }
                  }
                },
                height: sizer.h(46.6),
                width: sizer.w(430),
                text: L10n.tr.sd_sendOtp,
                backgroundColor: AppColor.primaryColor2,
                textColor: AppColor.primaryColor1,
              ),
              SizedBox(height: sizer.h(10)),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  MyMontserratText(
                    text: L10n.tr.sd_iAlreadyHaveAnAccount,
                    fontSize: sizer.w(17.2),
                    fontWeight: FontWeight.w500,
                    color: AppColor.textBlackColor,
                  ),
                  SizedBox(width: sizer.w(5)),
                  GestureDetector(
                    onTap: () {
                      context.pushNamed(AppRoutes.sdSignup);
                      controller.clearControllers();
                    },
                    child: MyMontserratText(
                      text: L10n.tr.sd_login,
                      fontSize: sizer.w(17.2),
                      fontWeight: FontWeight.w500,
                      color: AppColor.primaryColor2,
                    ),
                  ),
                ],
              ),
              SizedBox(height: sizer.h(70)),
            ],
          ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
        ),
      ),
    );
  }
}
