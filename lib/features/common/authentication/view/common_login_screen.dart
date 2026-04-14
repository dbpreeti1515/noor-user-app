import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/common/authentication/controller/common_login_controller.dart';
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

class CommonLoginScreen extends StatelessWidget {
  CommonLoginScreen({super.key});
  final CommonLoginController controller = Get.put(CommonLoginController());

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final formKey = GlobalKey<FormState>();
    final onboardingController = Get.find<AnimationOnboardingController>();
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

                // --------- Phone Input ---------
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
                  onChanged: (val) {
                    controller.fullPhoneNumber.value = val;
                  },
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
                      await controller.login(
                        context,
                        onboardingController.role.value,
                      );
                    }
                  },
                  text: L10n.tr.login,
                  backgroundColor: AppColor.primaryColor2,
                  textColor: AppColor.primaryColor1,
                ),
                SizedBox(height: sizer.h(23)),
                onboardingController.role.value == UserType.company_driver.name
                    ? SizedBox.shrink()
                    : Center(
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
            ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
          ),
        ),
      ),
    );
  }
}
