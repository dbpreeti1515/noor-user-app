import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/bidding_section/controller/Customer_bidding_screen_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class BidTimerWidget extends StatelessWidget {
  const BidTimerWidget({
    super.key,
    required this.amount,
    required this.currency,
    required this.minutes,
    required this.seconds,
  });
  final RxInt minutes;
  final RxInt seconds;
  final double amount;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final controller = Get.find<CustomerBiddingController>();

    return Container(
      height: sizer.h(75),
      width: sizer.w(387),
      padding: EdgeInsets.symmetric(horizontal: sizer.w(21)),
      decoration: BoxDecoration(
        color: AppColor.greenText.withAlpha((.1 * 255).round()),
        borderRadius: BorderRadius.circular(sizer.w(9)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                MyMontserratText(
                  text: L10n.tr.bidClose,
                  fontSize: sizer.w(20),
                  color: AppColor.textColor,
                  fontWeight: FontWeight.w600,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                MyMontserratText(
                  text: '${L10n.tr.bidAmount} : $amount $currency',
                  fontSize: sizer.w(15),
                  color: AppColor.greenText,
                  fontWeight: FontWeight.w600,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          SizedBox(width: sizer.w(8)),
          Row(
            children: [
              Obx(
                () => _AnimatedTimeBox(
                  value: controller.minutes.value,
                  color: AppColor.greenText,
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: sizer.w(4)),
                child: MyMontserratText(
                  text: ':',
                  color: AppColor.black,
                  fontSize: sizer.w(32),
                  fontWeight: FontWeight.w500,
                ),
              ),
              Obx(
                () => _AnimatedTimeBox(
                  value: controller.seconds.value,
                  color: AppColor.disableGreen,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AnimatedTimeBox extends StatelessWidget {
  final int value;
  final Color color;

  const _AnimatedTimeBox({required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Container(
      width: sizer.w(56),
      height: sizer.h(47),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(sizer.w(9)),
      ),
      alignment: Alignment.center,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (Widget child, Animation<double> animation) {
          final inAnimation = Tween<Offset>(
            begin: const Offset(0, 1), // from bottom
            end: Offset.zero,
          ).animate(animation);
          final outAnimation = Tween<Offset>(
            begin: const Offset(0, -1), // exits to top
            end: Offset.zero,
          ).animate(animation);

          return ClipRect(
            child: SlideTransition(
              position:
                  child.key == ValueKey(value) ? inAnimation : outAnimation,
              child: child,
            ),
          );
        },
        child: MyMontserratText(
          text: value.toString().padLeft(2, '0'),
          key: ValueKey(value),
          fontSize: sizer.w(32),
          fontWeight: FontWeight.w700,
          color: AppColor.white,
        ),
      ),
    );
  }
}

void showTimerEndedBottomSheet(BuildContext context) {
  final sizer = AppSizer(context);

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    sheetAnimationStyle: AnimationStyle(
      duration: Duration(milliseconds: 500),
      reverseDuration: Duration(milliseconds: 500),
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(sizer.w(32))),
    ),
    builder: (context) {
      final sizer = AppSizer(context);
      return SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: sizer.w(21),
                vertical: sizer.h(28),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  MyMontserratText(
                    text: L10n.tr.bidClose,
                    fontSize: sizer.w(24),
                    color: AppColor.textColor,
                    fontWeight: FontWeight.w700,
                  ),
                  SizedBox(height: sizer.h(19)),

                  SvgPicture.asset(AppSvg.alertNotify, height: sizer.w(77)),
                  SizedBox(height: sizer.h(19)),
                  MyMontserratText(
                    text: L10n.tr.bidCloseDescription,
                    fontSize: sizer.w(14),
                    color: AppColor.mainBlack,
                    fontWeight: FontWeight.w300,
                    maxLines: 2,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: sizer.h(19)),
                  ReusableButton2(
                    onTap: () {
                      final controller = Get.find<CustomerBiddingController>();
                      controller.setBiddingAvailable();
                      context.pop();
                    },
                    height: sizer.h(56),
                    width: sizer.w(430),
                    text: L10n.tr.createNewDelivery,
                    isEnable: true,
                    textColor: AppColor.bgColor,
                    borderRadius: 10,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}
