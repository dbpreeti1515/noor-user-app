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
import 'package:seer_app/utils/components/textfields/phone_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/utils/validators/validators.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  final LoginController controller = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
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
                SizedBox(height: sizer.h(84)),
                SvgPicture.asset(
                  AppSvg.appLogo,
                  height: sizer.h(62),
                  width: sizer.w(222),
                ),
                SizedBox(height: sizer.h(28)),
                MyMontserratText(
                  text: L10n.tr.welcomeBack,
                  fontSize: sizer.w(24),
                  fontWeight: FontWeight.w700,
                  color: AppColor.textBlackColor,
                ),
                MyMontserratText(
                  text: L10n.tr.signInToContinue,
                  fontSize: sizer.w(16),
                  fontWeight: FontWeight.w500,
                  color: AppColor.textGreyColor,
                ),
                SizedBox(height: sizer.h(28)),

                // --------- Password Input ---------
                SizedBox(height: sizer.h(9)),

                // --------- Password Input ---------
                MyMontserratText(
                  textAlign: TextAlign.center,
                  text: L10n.tr.contactPhoneNumber,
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
                    labalText: L10n.tr.password,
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
                SizedBox(height: sizer.h(9)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GestureDetector(
                      onTap: () {
                        controller.clearControllers();
                        context.pushNamed(RouteConstants.forgotPass);
                      },
                      child: MyMontserratText(
                        text: L10n.tr.forgotpass,
                        fontSize: sizer.w(16),
                        fontWeight: FontWeight.w500,
                        color: AppColor.textGreyColor,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: sizer.h(252)),

                // --------- Login Button ---------
                ReusableButton(
                  onTap: () async {
                    if (formKey.currentState!.validate()) {
                      bool isLogin = await controller.login(context);
                      if (isLogin) {
                        context.pushReplacementNamed(RouteConstants.homescreen);
                        // context.pushNamed(
                        //   RouteConstants.otpVerification,
                        //   extra: {
                        //     'number':
                        //         "+${controller.phoneController.value.countryCode}${controller.phoneController.value.nsn}",
                        //   },
                        // );
                        controller.clearControllers();
                      }
                    }
                  },
                  text: L10n.tr.login,
                  backgroundColor: AppColor.primaryColor2,
                  textColor: AppColor.primaryColor1,
                ),
                SizedBox(height: sizer.h(23)),
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      MyMontserratText(
                        text: L10n.tr.dontHaveAccount,
                        fontSize: sizer.w(17),
                        fontWeight: FontWeight.w500,
                        color: AppColor.textBlackColor,
                      ),
                      GestureDetector(
                        onTap: () {
                          controller.clearControllers();
                          context.goNamed(RouteConstants.signup);
                        },
                        child: MyMontserratText(
                          text: L10n.tr.signup,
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
            ),
          ),
        ),
      ),
    );
  }
}
