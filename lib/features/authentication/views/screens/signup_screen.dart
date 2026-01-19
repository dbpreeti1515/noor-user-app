import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/authentication/controller/signup_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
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
    final sizer = AppSizer(context);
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
                  AppSvg.appLogo,
                  height: height * 0.0666,
                  width: width * 0.517,
                ),
                SizedBox(height: height * 0.03),
                MyMontserratText(
                  text: L10n.tr.createYourAccount,
                  fontSize: width * 0.055,
                  fontWeight: FontWeight.w700,
                  color: AppColor.textBlackColor,
                ),
                MyMontserratText(
                  text: L10n.tr.createYourAccountdesc,
                  fontSize: width * 0.032,
                  fontWeight: FontWeight.w500,
                  color: AppColor.textGreyColor,
                ),
                SizedBox(height: height * 0.03),

                MyMontserratText(
                  textAlign: TextAlign.center,
                  text: L10n.tr.fullname,
                  fontWeight: FontWeight.w600,
                  color: AppColor.textBlackColor,
                  fontSize: width * 0.040,
                ),
                CustomTextField(
                  controller: controller.emailController,
                  hintText: L10n.tr.enterUserFullName,
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: SvgPicture.asset(
                    AppSvg.profileLogo,
                    fit: BoxFit.scaleDown,
                  ),
                  fillColor: Colors.white,
                  borderRadius: width * .03,
                  validator: Validator.validateFullName,
                ),
                SizedBox(height: height * 0.01),

                // --------- Password Input ---------
                MyMontserratText(
                  textAlign: TextAlign.center,
                  text: L10n.tr.contactPhoneNumber,
                  fontWeight: FontWeight.w600,
                  color: AppColor.textBlackColor,
                  fontSize: width * 0.037,
                ),
                CustomTextField(
                  controller: controller.phoneController,
                  hintText: L10n.tr.enterContactPhoneNumber,
                  keyboardType: TextInputType.phone,
                  prefixIcon: SvgPicture.asset(
                    AppSvg.call,
                    fit: BoxFit.scaleDown,
                  ),
                  fillColor: Colors.white,
                  borderRadius: width * .03,
                  validator: Validator.validateContactNo,
                ),
                SizedBox(height: height * 0.01),
                MyMontserratText(
                  textAlign: TextAlign.center,
                  text: L10n.tr.password,
                  fontWeight: FontWeight.w600,
                  color: AppColor.textBlackColor,
                  fontSize: width * 0.037,
                ),

                Obx(
                  () => CustomTextField(
                    controller: controller.passwordController,
                    hintText: L10n.tr.enterYourPassword,
                    keyboardType: TextInputType.visiblePassword,
                    isPassword: controller.isObscure.value,
                    borderRadius: width * .03,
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
                          height: sizer.w(24),
                        ),
                      );
                    }),
                    SizedBox(width: width * .02),
                    MyMontserratText(
                      text: L10n.tr.agreeWith,
                      color: AppColor.textGreyColor,
                      fontSize: width * 0.035,
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(width: width * .01),
                    MyMontserratText(
                      text: L10n.tr.termsAndConditions,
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
                      if (controller.isChecked.value == true) {
                        context.pushNamed(RouteConstants.otpVerification);
                      } else {
                        Fluttertoast.showToast(msg: L10n.tr.acceptTerms);
                      }
                    }
                  },
                  height: height * 0.05,
                  width: width,
                  text: L10n.tr.sendOtp,
                  backgroundColor: AppColor.primaryColor2,
                  textColor: AppColor.primaryColor1,
                ),
                SizedBox(height: height * 0.025),
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      MyMontserratText(
                        text: L10n.tr.iAlreadyHaveAnAccount,
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.w500,
                        color: AppColor.textBlackColor,
                      ),
                      GestureDetector(
                        onTap: () {
                          context.pushNamed(RouteConstants.login);
                        },
                        child: MyMontserratText(
                          text: L10n.tr.login,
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
