import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/common/authentication/controller/common_forgot_password_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/phone_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class CommonForgotPassScreen extends StatelessWidget {
  const CommonForgotPassScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CommonForgotPasswordController controller = Get.put(
      CommonForgotPasswordController(),
    );
    final sizer = AppSizer(context);
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          controller.clearController();
        }
      },
      child: Scaffold(
        backgroundColor: AppColor.primaryColor1,
        body: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: sizer.w(21),
            vertical: sizer.h(2),
          ),
          child: SingleChildScrollView(
            child: Form(
              key: controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: sizer.h(75)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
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
                    text: L10n.tr.forgotYourPassword,
                    fontSize: sizer.w(26),
                    fontWeight: FontWeight.w700,
                    color: AppColor.primaryColor2,
                  ),
                  SizedBox(height: sizer.h(9)),
                  MyMontserratText(
                    text: L10n.tr.weGotYouCovered,
                    fontSize: sizer.w(15),
                    maxLines: 5,
                    fontWeight: FontWeight.w500,
                    color: AppColor.textGreyColor,
                  ),
                  SizedBox(height: sizer.h(28)),
                  MyMontserratText(
                    textAlign: TextAlign.center,
                    text: L10n.tr.contactPhoneNumber,
                    fontWeight: FontWeight.w600,
                    color: AppColor.textBlackColor,
                    fontSize: sizer.w(16),
                  ),

                  SizedBox(height: sizer.h(8)),

                  PhoneInputField(
                    controller: controller.phoneController,
                    hintText: L10n.tr.enterContactPhoneNumber,
                  ),
                  SizedBox(height: sizer.h(419)),

                  ReusableButton(
                    onTap: () async {
                      bool success = await controller.sendOtp(context);
                      if (success) {
                        if (context.mounted) {
                          context.pushNamed(
                            AppRoutes.forgetOtpVerification,
                            extra: {
                              'number':
                                  controller
                                      .phoneController
                                      .value
                                      .international,
                            },
                          );
                        }
                        controller.clearController();
                      }
                    },
                    text: L10n.tr.getOTP,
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
