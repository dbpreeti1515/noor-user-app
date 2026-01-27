import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:seer_app/features/authentication/controller/otp_verification_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/utils/validators/validators.dart';

class OtpVerificationScreen extends StatelessWidget {
  OtpVerificationScreen({super.key});
  final OtpVerificationController controller = Get.put(
    OtpVerificationController(),
  );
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
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: sizer.w(21),
          vertical: sizer.h(9),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: sizer.h(75)),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      context.pop();
                    },
                    child: SvgPicture.asset(
                      AppSvg.backbutton,
                      height: sizer.h(12),
                      width: sizer.w(6),
                    ),
                  ),
                ],
              ),
              SizedBox(height: sizer.h(46)),
              MyMontserratText(
                text: L10n.tr.otpVerification,
                fontSize: sizer.w(26),
                fontWeight: FontWeight.w700,
                color: AppColor.primaryColor2,
              ),
              SizedBox(height: sizer.h(9)),
              MyMontserratText(
                text: L10n.tr.otpVerificationDescription,
                fontSize: sizer.w(15),
                maxLines: 5,
                fontWeight: FontWeight.w500,
                color: AppColor.textGreyColor,
              ),
              SizedBox(height: sizer.h(28)),
              Obx(
                () => PinCodeTextField(
                  appContext: context,
                  length: 4,
                  // controller: controller.otpController,
                  onChanged: (value) {
                    // if (controller.hasError.value) {
                    //   controller.hasError.value = false;
                    // }
                  },
                  keyboardType: TextInputType.number,
                  hintCharacter: '_',
                  textStyle: TextStyle(
                    color: AppColor.textBlackColor,
                    fontSize: sizer.w(21),
                    fontWeight: FontWeight.w600,
                  ),
                  errorTextSpace: sizer.h(37),
                  errorTextMargin: EdgeInsets.only(top: sizer.h(9)),
                  pinTheme: PinTheme(
                    shape: PinCodeFieldShape.box,
                    borderRadius: BorderRadius.circular(sizer.w(9)),
                    fieldHeight: sizer.h(65),
                    fieldWidth: sizer.w(73),
                    activeFillColor: AppColor.textfieldColor2,
                    inactiveFillColor: AppColor.textfieldColor2,
                    selectedFillColor: AppColor.textfieldColor2,
                    // Underline via box shadow trick
                    activeColor:
                        controller.hasError.value
                            ? Colors.red
                            : AppColor.textfieldColor,
                    inactiveColor:
                        controller.hasError.value
                            ? Colors.red
                            : AppColor.textfieldColor,
                    selectedColor:
                        controller.hasError.value
                            ? Colors.red
                            : AppColor.textfieldColor,
                  ),
                  cursorColor: AppColor.textBlackColor,
                  enableActiveFill: true,
                  animationType: AnimationType.fade,
                  validator: Validator.validateOtp,
                ),
              ),
              Center(
                child: Obx(() {
                  return MyMontserratText(
                    textAlign: TextAlign.center,
                    text:
                        controller.countdown.value > 0
                            ? "${L10n.tr.resendCodeIn}${controller.countdown.value} ${L10n.tr.seconds}"
                            : '',
                    fontWeight: FontWeight.w500,
                    color: AppColor.textGreyColor,
                    fontSize: sizer.w(17),
                  );
                }),
              ),
              Center(
                child: Obx(() {
                  return GestureDetector(
                    onTap: () {
                      controller.startTimer();
                    },
                    child: MyMontserratText(
                      textAlign: TextAlign.center,
                      text: L10n.tr.resendOtp,
                      fontWeight: FontWeight.w600,
                      color:
                          controller.countdown.value > 0
                              ? AppColor.textGreyColor
                              : AppColor.primaryColor2,
                      fontSize: sizer.w(17),
                    ),
                  );
                }),
              ),

              SizedBox(height: sizer.h(354)),
              ReusableButton(
                borderRadius: 10.0,
                onTap: () {
                  // if (controller.validateOtpInput()) {
                  //   context.pushNamed(RouteConstants.homescreen);
                  // }
                  context.pushNamed(RouteConstants.homescreen);
                },
                height: sizer.h(46),
                width: double.infinity,
                text: L10n.tr.verifyOtp,
                backgroundColor: AppColor.primaryColor2,
                textColor: AppColor.primaryColor1,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
