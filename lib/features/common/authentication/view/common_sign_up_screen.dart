import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/common/authentication/controller/common_signup_controller.dart';
import 'package:seer_app/features/common/onboarding/controller/animation_onboarding_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_textfield.dart';
import 'package:seer_app/utils/components/textfields/phone_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/constants/enum.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/utils/validators/validators.dart';

class CommonSignUpScreen extends StatelessWidget {
  CommonSignUpScreen({super.key});
  final CommonSignupController controller = Get.put(CommonSignupController());

  @override
  Widget build(BuildContext context) {
    final onboardingController = Get.find<AnimationOnboardingController>();
    final sizer = AppSizer(context);
    final formKey = GlobalKey<FormState>();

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
          horizontal: sizer.w(21),
          vertical: sizer.h(2),
        ),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: sizer.h(20)),
                SafeArea(
                  bottom: false,
                  child: SvgPicture.asset(
                    onboardingController.role.value == UserType.customer.name
                        ? AppSvg.appLogo
                        : AppSvg.driverLogo,
                    height: sizer.h(62),
                    width: sizer.w(222),
                  ),
                ),
                SizedBox(height: sizer.h(28)),
                MyMontserratText(
                  text: L10n.tr.createYourAccount,
                  fontSize: sizer.w(24),
                  fontWeight: FontWeight.w700,
                  color: AppColor.textBlackColor,
                ),
                MyMontserratText(
                  text: L10n.tr.createYourAccountdesc,
                  fontSize: sizer.w(14),
                  fontWeight: FontWeight.w500,
                  color: AppColor.textGreyColor,
                ),
                SizedBox(height: sizer.h(10)),

                CustomTextField(
                  labalText: L10n.tr.fullname,
                  controller: controller.fullNameController,
                  hintText: L10n.tr.enterUserFullName,
                  keyboardType: TextInputType.name,
                  prefixIcon: SvgPicture.asset(
                    AppSvg.profileLogo,
                    fit: BoxFit.scaleDown,
                  ),
                  fillColor: Colors.white,
                  borderRadius: sizer.w(13),
                  validator: Validator.validateFullName,
                ),
                SizedBox(height: sizer.h(9)),

                // --------- Email Input ---------
                CustomTextField(
                  labalText: L10n.tr.email,
                  controller: controller.emailController,
                  hintText: L10n.tr.enterYourEmail,
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: SvgPicture.asset(
                    AppSvg.emailIcon,
                    fit: BoxFit.scaleDown,
                  ),
                  fillColor: Colors.white,
                  borderRadius: sizer.w(13),
                  validator: Validator.validateEmail,
                ),
                SizedBox(height: sizer.h(9)),

                // --------- Password Input ---------
                MyMontserratText(
                  textAlign: TextAlign.center,
                  text: L10n.tr.phoneNumber,
                  fontWeight: FontWeight.w600,
                  color: AppColor.textBlackColor,
                  fontSize: sizer.w(16),
                ),
                SizedBox(height: sizer.h(9)),
                PhoneInputField(
                  controller: controller.phoneController,
                  hintText: L10n.tr.enterContactPhoneNumber,
                ),

                SizedBox(height: sizer.h(9)),

                Obx(
                  () => CustomTextField(
                    controller: controller.passwordController,
                    labalText: L10n.tr.password,
                    hintText: L10n.tr.enterYourPassword,
                    keyboardType: TextInputType.visiblePassword,
                    isPassword: controller.isObscure.value,
                    borderRadius: sizer.w(13),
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
                    validator: Validator.validatePassword,
                  ),
                ),
                SizedBox(height: sizer.h(9)),

                Obx(
                  () => CustomTextField(
                    controller: controller.confirmPasswordController,
                    labalText: L10n.tr.confirmpassword,
                    hintText: L10n.tr.confirmpassword,
                    keyboardType: TextInputType.visiblePassword,
                    isPassword: controller.isConfirmObscure.value,
                    borderRadius: sizer.w(13),
                    prefixIcon: SvgPicture.asset(
                      AppSvg.lock,
                      fit: BoxFit.scaleDown,
                    ),
                    suffixIcon: GestureDetector(
                      onTap: controller.toggleConfirmPasswordVisibility,
                      child: SvgPicture.asset(
                        controller.isConfirmObscure.value
                            ? AppSvg.eyeClose
                            : AppSvg.eyeOpen,
                        fit: BoxFit.scaleDown,
                      ),
                    ),
                    fillColor: Colors.white,
                    validator:
                        (value) => Validator.validateConfirmPassword(
                          value: value,
                          valController: controller.passwordController.text,
                        ),
                  ),
                ),
                SizedBox(height: sizer.h(10)),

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
                          height: sizer.w(24),
                        ),
                      );
                    }),
                    SizedBox(width: sizer.w(9)),
                    MyMontserratText(
                      text: L10n.tr.agreeWith,
                      color: AppColor.textGreyColor,
                      fontSize: sizer.w(15),
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(width: sizer.w(4)),
                    GestureDetector(
                      onTap: () {
                        context.pushNamed(RouteConstants.termsAndCondition);
                      },
                      child: MyMontserratText(
                        text: L10n.tr.termsAndConditions,
                        color: AppColor.textColor,
                        fontSize: sizer.w(15),
                        fontWeight: FontWeight.w500,
                        textDecoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: sizer.h(40)),
                // --------- Send Otp Button ---------
                ReusableButton(
                  onTap: () async {
                    if (formKey.currentState!.validate()) {
                      if (controller.isChecked.value == true) {
                        bool success = await controller.signup(
                          context,
                          onboardingController.role.value,
                        );
                        if (success) {
                          if (context.mounted) {
                            context.pushNamed(
                              RouteConstants.otpVerification,
                              extra: {
                                'number':
                                    controller
                                        .phoneController
                                        .value
                                        .international,
                              },
                            );
                          }
                        }
                      } else {
                        Fluttertoast.showToast(msg: L10n.tr.acceptTerms);
                      }
                    }
                  },
                  text: L10n.tr.sendOtp,
                  backgroundColor: AppColor.primaryColor2,
                  textColor: AppColor.primaryColor1,
                ),
                SizedBox(height: sizer.h(10)),
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      MyMontserratText(
                        text: L10n.tr.iAlreadyHaveAnAccount,
                        fontSize: sizer.w(17),
                        fontWeight: FontWeight.w500,
                        color: AppColor.textBlackColor,
                      ),
                      GestureDetector(
                        onTap: () {
                          context.goNamed(RouteConstants.login);
                          controller.clearControllers();
                        },
                        child: MyMontserratText(
                          text: L10n.tr.login,
                          fontSize: sizer.w(17),
                          fontWeight: FontWeight.w500,
                          color: AppColor.primaryColor2,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: sizer.h(50)),
              ],
            ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
          ),
        ),
      ),
    );
  }
}
