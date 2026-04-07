import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/company_driver/authentication/controller/forgot_password_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

import 'package:seer_app/utils/components/textfields/phone_field.dart';

class ForgotPassScreen extends StatelessWidget {
  final String origin;
  const ForgotPassScreen({super.key, required this.origin});

  ForgotPasswordController get controller {
    if (!Get.isRegistered<ForgotPasswordController>()) {
      Get.put(ForgotPasswordController());
    }
    return Get.find<ForgotPasswordController>();
  }

  @override
  Widget build(BuildContext context) {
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
            vertical: sizer.h(10),
          ),
          child: SingleChildScrollView(
            child: Form(
              key: controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: sizer.h(80)),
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
                  SizedBox(height: sizer.h(20)),
                  MyMontserratText(
                    text: L10n.tr.dr_forgotYourPass,
                    fontSize: sizer.w(24),
                    fontWeight: FontWeight.w700,
                    color: AppColor.primaryColor2,
                  ),
                  SizedBox(height: sizer.h(5)),
                  MyMontserratText(
                    text: L10n.tr.dr_forgetDescription,
                    fontSize: sizer.w(15),
                    maxLines: 5,
                    fontWeight: FontWeight.w500,
                    color: AppColor.textGreyColor,
                  ),
                  SizedBox(height: sizer.h(20)),
                  PhoneInputField(controller: controller.phoneNumberController),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: sizer.w(21),
            vertical: sizer.h(16),
          ),
          child: SafeArea(
            child: ReusableButton(
              onTap: () async {
                final success = await controller.sendOtp(context);
                if (success) {
                  if (context.mounted) {
                    context.pushNamed(
                      AppRoutes.otpVerification,
                      extra: {
                        'origin': origin,
                        'phoneNumber':
                            '+${controller.phoneNumberController.value.countryCode}${controller.phoneNumberController.value.nsn}',
                      },
                    );
                  }
                  controller.clearController();
                }
              },
              text: L10n.tr.dr_getOtp,
              backgroundColor: AppColor.primaryColor2,
              textColor: AppColor.primaryColor1,
            ),
          ),
        ),
      ),
    );
  }
}
