import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/single_driver/authentication/controller/forgot_password_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/phone_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class ForgotPassScreen extends StatelessWidget {
  final String origin;
  const ForgotPassScreen({super.key, required this.origin});

  ForgotPasswordController get controller {
    if (!Get.isRegistered<ForgotPasswordController>()) {
      Get.put(ForgotPasswordController(), permanent: true);
    }
    return Get.find<ForgotPasswordController>();
  }

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.primaryColor1,
        leading: InkWell(
          onTap: () {
            context.pop();
          },
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: SvgPicture.asset(AppSvg.backbutton),
          ),
        ),
      ),
      backgroundColor: AppColor.primaryColor1,
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: sizer.w(21)),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // SizedBox(height: sizer.h(20)),
              MyMontserratText(
                text: L10n.tr.sd_forgotPassword,
                fontSize: sizer.w(24),
                fontWeight: FontWeight.w700,
                color: AppColor.primaryColor2,
              ),
              SizedBox(height: sizer.h(5)),
              MyMontserratText(
                text: L10n.tr.sd_forgotScreenDescription,
                fontSize: sizer.w(15),
                maxLines: 5,
                fontWeight: FontWeight.w500,
                color: AppColor.textGreyColor,
              ),
              SizedBox(height: sizer.h(20)),
              PhoneInputField(controller: controller.phoneController),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: sizer.w(21),
          vertical: sizer.h(85),
        ),
        child: ReusableButton(
          onTap: () async {
            bool success = await controller.sendOtp(context);
            if (context.mounted && success) {
              context.pushNamed(
                AppRoutes.otpVerification,
                extra: {
                  'number': controller.phoneController.value.international,
                  'origin': 'forgot_password',
                },
              );
              controller.clearController();
            }
          },
          text: L10n.tr.sd_getOtp,
          backgroundColor: AppColor.primaryColor2,
          textColor: AppColor.primaryColor1,
        ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
      ),
    );
  }
}
