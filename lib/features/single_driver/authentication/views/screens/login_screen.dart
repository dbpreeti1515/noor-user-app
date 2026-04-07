import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/single_driver/authentication/controller/login_controller.dart';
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

class SDLoginScreen extends StatelessWidget {
  SDLoginScreen({super.key});

  final LoginController controller = Get.put(LoginController());

  final _loginFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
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
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: sizer.w(21.5), // 430 * 0.05
          vertical: sizer.h(9.32), // 932 * 0.01
        ),
        child: Form(
          key: _loginFormKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: sizer.h(83.88)), // 932 * 0.09
              SvgPicture.asset(
                AppSvg.logo,
                height: sizer.w(60.2), // 430 * 0.14
                width: sizer.w(222.31), // 430 * 0.517
                fit: BoxFit.contain,
              ),
              SizedBox(height: sizer.h(27.96)), // 932 * 0.03
              MyMontserratText(
                text: L10n.tr.sd_welcomeBack,
                fontSize: sizer.w(23.65), // 430 * 0.055
                fontWeight: FontWeight.w700,
                color: AppColor.textBlackColor,
              ),
              MyMontserratText(
                text: L10n.tr.sd_signInToContinue,
                fontSize: sizer.w(16.34), // 430 * 0.038
                fontWeight: FontWeight.w500,
                color: AppColor.textGreyColor,
              ),
              SizedBox(height: sizer.h(27.96)), // 932 * 0.03
              PhoneInputField(controller: controller.phoneController),
              SizedBox(height: sizer.h(9.32)), // 932 * 0.01
              Obx(
                () => CustomTextField(
                  labalText: L10n.tr.sd_password,
                  controller: controller.passwordController,
                  hintText: L10n.tr.sd_enterYourPassword,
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
              SizedBox(height: sizer.h(9.32)), // 932 * 0.01
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: () {
                      context.pushNamed(AppRoutes.forgotPass, extra: 'login');
                      controller.clearControllers();
                    },
                    child: MyMontserratText(
                      text: L10n.tr.sd_forgotPassword,
                      fontSize: sizer.w(15.91), // 430 * 0.037
                      fontWeight: FontWeight.w500,
                      color: AppColor.textGreyColor,
                    ),
                  ),
                ],
              ),
            ],
          ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: sizer.w(16.5), // 430 * 0.05
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ReusableButton(
                onTap: () async {
                  if (_loginFormKey.currentState!.validate()) {
                    await controller.login(context);
                  }
                },
                text: L10n.tr.sd_login,
                backgroundColor: AppColor.primaryColor2,
                textColor: AppColor.primaryColor1,
              ),
              SizedBox(height: sizer.h(25)),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  MyMontserratText(
                    text: L10n.tr.sd_dontHaveAccount,
                    fontSize: sizer.w(17.2), // 430 * 0.04
                    fontWeight: FontWeight.w500,
                    color: AppColor.textBlackColor,
                  ),
                  SizedBox(width: sizer.w(5)),
                  GestureDetector(
                    onTap: () {
                      context.pushNamed(AppRoutes.signup);
                      controller.clearControllers();
                    },
                    child: MyMontserratText(
                      text: L10n.tr.sd_signup,
                      fontSize: sizer.w(17.2), // 430 * 0.04
                      fontWeight: FontWeight.w500,
                      color: AppColor.primaryColor2,
                    ),
                  ),
                ],
              ),
              SizedBox(height: sizer.h(50)),
            ],
          ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
        ),
      ),
    );
  }
}
