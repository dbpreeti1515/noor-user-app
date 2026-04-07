import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/company_driver/booking_section/controllers/booking_bottom_sheet_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class OtpVerificationCard extends StatefulWidget {
  final String instruction;
  final BookingBottomSheetController controller;

  const OtpVerificationCard({
    super.key,
    required this.instruction,
    required this.controller,
  });

  @override
  State<OtpVerificationCard> createState() => _OtpVerificationCardState();
}

class _OtpVerificationCardState extends State<OtpVerificationCard> {
  late TextEditingController _localOtpController;

  @override
  void initState() {
    super.initState();
    _localOtpController = TextEditingController();
    // Give the GetX controller a live reference so nextStage / resend can read it.
    widget.controller.otpController = _localOtpController;
    widget.controller.otpText.value = _localOtpController.text;
  }

  @override
  void dispose() {
    // Clear the reference on the GetX controller so it is never used after disposal.
    // Do NOT call _localOtpController.dispose() here â€” pin_code_fields already does it.
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final ctrl = widget.controller;

    return SafeArea(
      child: SingleChildScrollView(
        child: Center(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                MyMontserratText(
                  text: L10n.tr.dr_otpVerification,
                  fontSize: sizer.w(23.65),
                  color: AppColor.greenText,
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: sizer.w(4.3)),
                MyMontserratText(
                  text: widget.instruction,
                  fontSize: sizer.w(15.91),
                  color: AppColor.black,
                  fontWeight: FontWeight.w500,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: sizer.h(37.28)),
                Obx(
                  () => PinCodeTextField(
                    appContext: context,
                    controller: _localOtpController,
                    length: 4,
                    onChanged: (value) {
                      ctrl.hasError.value = false;
                      ctrl.otpText.value = value;
                    },
                    keyboardType: TextInputType.number,
                    textStyle: TextStyle(
                      color: AppColor.textBlackColor,
                      fontSize: sizer.w(20.21),
                      fontWeight: FontWeight.w600,
                    ),
                    pinTheme: PinTheme(
                      shape: PinCodeFieldShape.box,
                      borderRadius: BorderRadius.circular(sizer.w(8.6)),
                      fieldHeight: sizer.w(51.6),
                      fieldWidth: sizer.w(51.6),
                      activeFillColor: AppColor.textfieldColor2,
                      inactiveFillColor: AppColor.textfieldColor2,
                      selectedFillColor: AppColor.textfieldColor2,
                      activeColor:
                          ctrl.hasError.value
                              ? AppColor.redIcon
                              : AppColor.textfieldColor,
                      inactiveColor:
                          ctrl.hasError.value
                              ? AppColor.redIcon
                              : AppColor.textfieldColor,
                      selectedColor:
                          ctrl.hasError.value
                              ? AppColor.redIcon
                              : AppColor.textfieldColor,
                    ),
                    cursorColor: AppColor.textBlackColor,
                    enableActiveFill: true,
                    animationType: AnimationType.fade,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  ),
                ),
                SizedBox(height: sizer.h(37.28)),
                Obx(
                  () => ReusableButton2(
                    onTap: () => ctrl.nextStage(context),
                    text: L10n.tr.dr_verifyOtp,
                    isLoading: ctrl.isLoading.value,
                    textColor: AppColor.white,
                    isEnable: ctrl.otpText.value.length == 4,
                  ),
                ),
                SizedBox(height: sizer.h(20)),
                Obx(
                  () => SafeArea(
                    child: GestureDetector(
                      onTap:
                          ctrl.isLoading.value
                              ? null
                              : () => ctrl.handleResendOtp(context),
                      child: MyMontserratText(
                        text: L10n.tr.dr_didntReceiveOtpResendOtp,
                        fontSize: sizer.w(14),
                        color:
                            ctrl.isLoading.value
                                ? AppColor.lightGrey
                                : AppColor.greenText,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: sizer.h(35)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}












