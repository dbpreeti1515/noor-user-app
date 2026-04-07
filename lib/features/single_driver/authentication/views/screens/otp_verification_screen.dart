import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:pinput/pinput.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/single_driver/authentication/controller/otp_verification_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/helper/helper_methods.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/utils/validators/validators.dart';

class OtpVerificationScreen extends StatelessWidget {
  final String? phoneNumber;
  final String? origin;

  OtpVerificationScreen({super.key, this.phoneNumber, this.origin});

  final OtpVerificationController controller = Get.put(
    OtpVerificationController(),
  );
  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final sizer = AppSizer(context);

    //-----------this line for an appbar colour----------------
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );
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
          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: sizer.w(21),
              vertical: sizer.h(9),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyMontserratText(
                  text: L10n.tr.sd_otpVerification,
                  fontSize: sizer.w(26),
                  fontWeight: FontWeight.w700,
                  color: AppColor.primaryColor2,
                ),
                SizedBox(height: sizer.h(9)),
                MyMontserratText(
                  text:
                      "${L10n.tr.sd_otpVerificationDescription} ${maskPhoneNumber(phoneNumber ?? '')}",
                  fontSize: sizer.w(15),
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
                              ? "${L10n.tr.sd_resendCodeIn}${controller.countdown.value} ${L10n.tr.sd_seconds}"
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
                      onTap: () {
                        if (controller.canResendCode.value) {
                          controller.resendOtp(context, phoneNumber ?? '');
                        }
                      },
                      child: MyMontserratText(
                        textAlign: TextAlign.center,
                        text: L10n.tr.sd_resendCode,
                        fontWeight: FontWeight.w600,
                        color:
                            controller.canResendCode.value
                                ? AppColor.primaryColor2
                                : AppColor.textGreyColor,
                        fontSize: sizer.w(17),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: sizer.w(16),
                vertical: sizer.h(16),
              ),
              child: ReusableButton(
                onTap: () async {
                  if (formKey.currentState!.validate()) {
                    bool success = await controller.verifyOtp(
                      context,
                      phoneNumber ?? '',
                      isForgotPassword: origin == 'forgot_password',
                    );
                    if (success) {
                      controller.otpController.clear();

                      // Navigate based on origin
                      if (origin == 'forgot_password') {
                        if (context.mounted) {
                          context.goNamed(
                            AppRoutes.createPassword,
                            extra: {
                              'origin': origin,
                              'phoneNumber': phoneNumber,
                            },
                          );
                        }
                      } else {
                        if (context.mounted) {
                          bool serviceEnabled =
                              await Geolocator.isLocationServiceEnabled();
                          PermissionStatus locationStatus =
                              await Permission.location.status;

                          if (context.mounted) {
                            if (serviceEnabled && locationStatus.isGranted) {
                              context.goNamed(AppRoutes.accountVerification);
                            } else {
                              context.goNamed(AppRoutes.enableLocation);
                            }
                          }
                        }
                      }
                    }
                  }
                },
                text: L10n.tr.sd_verifyOtp,
                backgroundColor: AppColor.primaryColor2,
                textColor: AppColor.primaryColor1,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
