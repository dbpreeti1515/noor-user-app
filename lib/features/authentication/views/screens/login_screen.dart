import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/authentication/controller/login_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/utils/validators/validators.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  final LoginController controller = Get.put(LoginController());
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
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
            key: _formKey,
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
                  text: L10n.tr.welcomeBack,
                  fontSize: width * 0.055,
                  fontWeight: FontWeight.w700,
                  color: AppColor.textBlackColor,
                ),
                MyMontserratText(
                  text: L10n.tr.signInToContinue,
                  fontSize: width * 0.038,
                  fontWeight: FontWeight.w500,
                  color: AppColor.textGreyColor,
                ),
                SizedBox(height: height * 0.03),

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
                  borderRadius: width * .03,
                  prefixIcon: SvgPicture.asset(
                    AppSvg.call,
                    fit: BoxFit.scaleDown,
                  ),
                  fillColor: Colors.white,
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
                SizedBox(height: height * 0.01),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GestureDetector(
                      onTap: () {
                        context.pushNamed(RouteConstants.forgotPass);
                      },
                      child: MyMontserratText(
                        text: L10n.tr.forgotpass,
                        fontSize: width * 0.037,
                        fontWeight: FontWeight.w500,
                        color: AppColor.textGreyColor,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: height * 0.27),

                // --------- Login Button ---------
                ReusableButton(
                  borderRadius: 10.0,
                  onTap: () {
                    // if (_formKey.currentState!.validate()) {
                    //   context.pushNamed(RouteConstants.otpVerification);
                    // }
                    context.pushNamed(RouteConstants.otpVerification);
                  },
                  height: height * 0.05,
                  width: width,
                  text: L10n.tr.login,
                  backgroundColor: AppColor.primaryColor2,
                  textColor: AppColor.primaryColor1,
                ),
                SizedBox(height: height * 0.025),
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      MyMontserratText(
                        text: L10n.tr.dontHaveAccount,
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.w500,
                        color: AppColor.textBlackColor,
                      ),
                      GestureDetector(
                        onTap: () {
                          context.pushNamed(RouteConstants.signup);
                          debugPrint("------------------Login page------------");
                        },
                        child: MyMontserratText(
                          text: L10n.tr.signup,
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
