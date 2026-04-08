import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/common_driver_sections/common_controllers/common_booking_detail_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_textfield.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

Widget alertBox(BuildContext context, {required Function()? submitTap}) {
  final sizer = AppSizer(context);
  final controller = Get.find<CommonBookingDetailController>();

  return PopScope(
    onPopInvokedWithResult: (didPop, result) {
      controller.clearControllers();
    },
    child: AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      backgroundColor: AppColor.white,
      insetPadding: EdgeInsets.symmetric(horizontal: sizer.w(20)),
      title: Center(
        child: MyMontserratText(
          text: L10n.tr.sd_cancelTheJob,
          color: AppColor.redIcon,
          fontSize: sizer.w(22),
          fontWeight: FontWeight.w700,
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyMontserratText(
              text:
                  L10n
                      .tr
                      .selectTheTypeOfEmergencyYoureFacingOurTeamWillBeNotifiedImmediatelyAndProvideAssistance,
              color: AppColor.primaryDarkGrey,
              fontSize: sizer.w(14),
              fontWeight: FontWeight.w400,
              maxLines: 3,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: sizer.h(10)),
            Obx(
              () => Column(
                children:
                    controller.reasons.asMap().entries.map((entry) {
                      final index = entry.key;
                      final reason = entry.value;
                      return InkWell(
                        onTap: () => controller.selectReason(index),
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: sizer.h(2)),
                          child: Row(
                            children: [
                              SizedBox(
                                height: sizer.h(32),
                                width: sizer.w(32),
                                child: Radio<int>(
                                  value: index,
                                  groupValue:
                                      controller.selectedReasonIndex.value,
                                  onChanged: (value) {
                                    if (value != null) {
                                      controller.selectReason(value);
                                    }
                                  },
                                  activeColor: AppColor.primaryColor2,
                                  // This ensures the unselected color is primaryDarkGrey
                                  fillColor: WidgetStateProperty.resolveWith((
                                    states,
                                  ) {
                                    if (states.contains(WidgetState.selected)) {
                                      return AppColor.primaryColor2;
                                    }
                                    return AppColor.primaryDarkGrey;
                                  }),
                                  visualDensity: const VisualDensity(
                                    horizontal: -4,
                                    vertical: -4,
                                  ),
                                ),
                              ),
                              SizedBox(width: sizer.w(4)),
                              Expanded(
                                child: MyMontserratText(
                                  text: reason,
                                  color: AppColor.primaryDarkGrey,
                                  fontSize: sizer.w(15),
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
              ),
            ),
            SizedBox(height: sizer.h(16)),
            CustomTextField(
              hintText: L10n.tr.additionalComment,
              isNotesField: true,
              maxLines: 3,
              minLines: 2,
              controller: controller.commentController,
            ),
            SizedBox(height: sizer.h(24)),
            Row(
              children: [
                Expanded(
                  child: ReusableButton(
                    onTap: () {
                      controller.clearControllers();
                      context.pop();
                    },
                    text: L10n.tr.cancel,
                    backgroundColor: AppColor.white,
                    textColor: AppColor.primaryColor2,
                    borderSide: BorderSide(color: AppColor.primaryColor2),
                  ),
                ),

                SizedBox(width: sizer.w(16)),
                Expanded(
                  child: ReusableButton(
                    onTap: submitTap,
                    text: L10n.tr.submit,
                    backgroundColor: AppColor.primaryColor2,
                    textColor: AppColor.white,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}
