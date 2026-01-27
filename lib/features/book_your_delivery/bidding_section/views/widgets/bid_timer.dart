import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/controller/bid_timer_controller.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/controller/bidding_screen_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class BidTimerWidget extends StatelessWidget {
  const BidTimerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final controller = Get.put(BidTimerController(context));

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
          MyMontserratText(
            text: 'Bid Close',
            fontSize: sizer.w(19),
            color: AppColor.textColor,
            fontWeight: FontWeight.w600,
          ),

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
            begin: const Offset(1, 0),
            end: const Offset(1, 0), // exits to top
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
                    text: 'Bid Close',
                    fontSize: sizer.w(24),
                    color: AppColor.textColor,
                    fontWeight: FontWeight.w700,
                  ),
                  SizedBox(height: sizer.h(19)),

                  SvgPicture.asset(AppSvg.alertNotify, height: sizer.w(77)),
                  SizedBox(height: sizer.h(19)),
                  MyMontserratText(
                    text:
                        'Bidding timer is over. Please create a new delivery to proceed',
                    fontSize: sizer.w(14),
                    color: AppColor.mainBlack,
                    fontWeight: FontWeight.w300,
                    maxLines: 2,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: sizer.h(19)),
                  ReusableButton2(
                    onTap: () {
                      final controller = Get.find<BiddingController>();
                      controller.setBiddingAvailable();
                      context.pop();
                    },
                    height: sizer.h(56),
                    width: sizer.w(430),
                    text: 'Create New Delivery',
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
