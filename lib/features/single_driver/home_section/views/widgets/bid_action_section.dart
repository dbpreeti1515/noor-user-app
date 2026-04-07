import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/single_driver/home_section/controllers/bid_timer_controller.dart';
import 'package:seer_app/features/single_driver/home_section/controllers/home_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_textfield.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/components/snackbar/app_snackbar.dart';
import 'package:seer_app/utils/constants/enum.dart';

class BidActionSection extends StatelessWidget {
  final String tag;
  final double? height;
  final String tripId;
  final String text;

  const BidActionSection({
    super.key,
    required this.tag,
    this.height,
    required this.tripId,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final controller = Get.find<BidTimerController>(tag: tag);
    final HomeController homeController = Get.put(HomeController());

    return Obx(() {
      if (controller.isTimerEnded.value) {
        return ReusableButton2(
          onTap: () {},
          text: L10n.tr.sd_bidClosed,
          isEnable: false,
          height: height ?? sizer.w(51.6),
          width: double.infinity,
          textColor: AppColor.white,
          buttonColor: AppColor.disableGreen,
        );
      } else if (controller.isButtonEnabled.value) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: CustomTextField(
                readOnly: !controller.isBidButtonEnabled.value,
                fillColor:
                    controller.isBidButtonEnabled.value
                        ? AppColor.white
                        : AppColor.grey.withAlpha(50),
                height: height ?? sizer.w(51.6),
                controller: controller.bidAmountController,
                hintText: L10n.tr.sd_bidAmount,
                keyboardType: TextInputType.number,
                prefixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    MyMontserratText(
                      text: text,
                      color: AppColor.greenText,
                      fontSize: sizer.w(21.5),
                      fontWeight: FontWeight.w700,
                    ),

                    SizedBox(
                      height: sizer.w(30),
                      child: VerticalDivider(
                        thickness: 1,
                        width: sizer.w(20),
                        color: AppColor.textGreyColor.withValues(alpha: 0.5),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: sizer.w(12)),
            controller.isBidButtonEnabled.value
                ? ReusableButton(
                  isLoading: controller.isLoading.value,
                  onTap: () async {
                    if (controller.bidAmountController.text.trim().isEmpty) {
                      AppSnackBar.showSnackbar(
                        context: context,
                        title: L10n.tr.sd_pleaseEnterABidAmount,

                        type: SnackbarType.error,
                      );
                      return;
                    }

                    controller.isLoading.value = true;
                    final success = await homeController.placeBid(
                      context,
                      tripId: tripId,
                      amount: controller.bidAmountController.text,
                    );
                    if (success) {
                      controller.toggleBidButton();
                    }
                    controller.isLoading.value = false;
                  },
                  width: sizer.w(100),
                  height: height ?? sizer.w(51.6),
                  text: L10n.tr.sd_submit,
                  backgroundColor: AppColor.greenText,
                  textColor: AppColor.white,
                  borderRadius: sizer.w(8.6),
                )
                : ReusableButton(
                  onTap: () {
                    controller.toggleButton();
                    controller.toggleBidButton();
                    controller.bidAmountController.clear();
                  },
                  text: L10n.tr.sd_cancel,
                  height: height ?? sizer.w(51.6),
                  width: sizer.w(100),
                  textColor: AppColor.white,
                  borderRadius: sizer.w(8.6),
                  backgroundColor: AppColor.redIcon,
                ),
          ],
        );
      } else {
        return ReusableButton2(
          onTap: () {
            controller.toggleButton();
          },
          text: L10n.tr.sd_placeBid,
          isEnable: true,
          height: height ?? sizer.w(51.6),
          width: double.infinity,
          textColor: AppColor.white,
          borderRadius: sizer.w(8.6),
          buttonColor: AppColor.greenText,
        );
      }
    });
  }
}














