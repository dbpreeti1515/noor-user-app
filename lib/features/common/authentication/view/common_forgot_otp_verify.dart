import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/features/common/authentication/controller/common_forget_otp_controller.dart';
import 'package:seer_app/utils/validators/validators.dart';

class CommonForgetOtpVerificationScreen extends StatelessWidget {
  final String phoneNumber;
  const CommonForgetOtpVerificationScreen({
    super.key,
    required this.phoneNumber,
  });

  @override
  Widget build(BuildContext context) {
    final CommonForgetOtpController controller = Get.put(
      CommonForgetOtpController(),
    );
    final formKey = GlobalKey<FormState>();
    final sizer = AppSizer(context);
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          controller.otpController.clear();
        }
      },
      child: Form(
        key: formKey,
        child: Scaffold(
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
                    text: L10n.tr.forgotOtpVerification,
                    fontSize: sizer.w(26),
                    fontWeight: FontWeight.w700,
                    color: AppColor.primaryColor2,
                  ),
                  SizedBox(height: sizer.h(9)),
                  MyMontserratText(
                    text: L10n.tr.forgotOtpDescription,
                    fontSize: sizer.w(16),
                    maxLines: 5,
                    fontWeight: FontWeight.w500,
                    color: AppColor.textGreyColor,
                  ),
                  SizedBox(height: sizer.h(28)),
                  Center(
                    child: Pinput(
                      preFilledWidget: Text(
                        '_',
                        style: TextStyle(
                          fontSize: sizer.w(24),
                          fontWeight: FontWeight.w600,
                          color: AppColor.textGrey,
                        ),
                      ),
                      errorPinTheme: PinTheme(
                        width: sizer.w(77),
                        height: sizer.h(65),
                        decoration: BoxDecoration(
                          color: AppColor.textfieldColor2,
                          borderRadius: BorderRadius.circular(sizer.w(8)),
                          border: Border.all(color: AppColor.redIcon),
                        ),
                      ),
                      errorTextStyle: TextStyle(
                        fontSize: sizer.w(12),
                        fontWeight: FontWeight.w400,
                        color: AppColor.redIcon,
                      ),
                      controller: controller.otpController,
                      length: 4,
                      defaultPinTheme: PinTheme(
                        width: sizer.w(77),
                        height: sizer.h(65),
                        textStyle: TextStyle(
                          fontSize: sizer.w(24),
                          fontWeight: FontWeight.w600,
                          color: AppColor.textColor,
                        ),
                        decoration: BoxDecoration(
                          color: AppColor.textfieldColor2,
                          borderRadius: BorderRadius.circular(sizer.w(8)),
                          border: Border.all(color: AppColor.textGrey),
                        ),
                      ),
                      submittedPinTheme: PinTheme(
                        width: sizer.w(77),
                        height: sizer.h(65),
                        textStyle: TextStyle(
                          fontSize: sizer.w(24),
                          fontWeight: FontWeight.w600,
                          color: AppColor.textColor,
                        ),
                        decoration: BoxDecoration(
                          color: AppColor.textfieldColor2,
                          borderRadius: BorderRadius.circular(sizer.w(8)),
                          border: Border.all(color: AppColor.textGrey),
                        ),
                      ),
                      separatorBuilder: (index) => SizedBox(width: sizer.w(22)),
                      validator: (value) => Validator.validateOtp(value),
                    ),
                  ),
                  SizedBox(height: sizer.h(21)),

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
                  SizedBox(height: sizer.h(4)),

                  Center(
                    child: Obx(() {
                      return GestureDetector(
                        onTap:
                            controller.countdown.value > 0
                                ? null
                                : () {
                                  controller.resendOtp(context, phoneNumber);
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
                    onTap: () async {
                      if (formKey.currentState!.validate()) {
                        bool success = await controller.verifyOtp(
                          context,
                          phoneNumber,
                        );
                        if (success) {
                          if (context.mounted) {
                            context.goNamed(
                              AppRoutes.createPassword,
                              extra: {'number': phoneNumber},
                            );
                          }
                        }
                      }
                    },
                    text: L10n.tr.verifyOtp,
                    backgroundColor: AppColor.primaryColor2,
                    textColor: AppColor.primaryColor1,
                  ),
                ],
              ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
            ),
          ),
        ),
      ),
    );
  }
}
