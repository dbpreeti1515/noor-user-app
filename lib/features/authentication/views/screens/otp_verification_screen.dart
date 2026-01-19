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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.08),
              Row(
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
              SizedBox(height: height * 0.05),
              MyMontserratText(
                text: L10n.tr.otpVerification,
                fontSize: width * 0.060,
                fontWeight: FontWeight.w700,
                color: AppColor.primaryColor2,
              ),
              SizedBox(height: height * 0.01),
              MyMontserratText(
                text: L10n.tr.otpVerificationDescription,
                fontSize: width * 0.035,
                maxLines: 5,
                fontWeight: FontWeight.w500,
                color: AppColor.textGreyColor,
              ),
              SizedBox(height: height * 0.03),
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
                    fontSize: width * 0.05,
                    fontWeight: FontWeight.w600,
                  ),
                  errorTextSpace: height * 0.04,
                  errorTextMargin: EdgeInsets.only(top: height * 0.01),
                  pinTheme: PinTheme(
                    shape: PinCodeFieldShape.box,
                    borderRadius: BorderRadius.circular(width * 0.02),
                    fieldHeight: height * 0.07,
                    fieldWidth: width * 0.17,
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
                    fontSize: width * 0.040,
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
                      fontSize: width * 0.040,
                    ),
                  );
                }),
              ),

              SizedBox(height: height * 0.38),
              ReusableButton(
                borderRadius: 10.0,
                onTap: () {
                  // if (controller.validateOtpInput()) {
                  //   context.pushNamed(RouteConstants.homescreen);
                  // }
                  context.pushNamed(RouteConstants.homescreen);
                },
                height: height * 0.05,
                width: width,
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
