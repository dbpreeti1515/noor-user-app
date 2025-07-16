import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/controller/bid_timer_controller.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/controller/bidding_screen_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class BidTimerWidget extends StatelessWidget {
  const BidTimerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BidTimerController(context));
    var mq = MediaQuery.of(context).size;

    return Container(
      height: mq.height * .08,
      width: mq.width * 0.9,
      padding: EdgeInsets.symmetric(horizontal: mq.width * .05),
      decoration: BoxDecoration(
        color: AppColor.greenText.withAlpha((.1 * 255).round()),
        borderRadius: BorderRadius.circular(mq.width * .02),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          MyMontserratText(
            text: 'Bid Close',
            fontSize: mq.width * .045,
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
                padding: EdgeInsets.symmetric(horizontal: mq.width * .01),
                child: MyMontserratText(
                  text: ':',
                  color: AppColor.black,
                  fontSize: mq.width * .075,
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
    var mq = MediaQuery.of(context).size;
    return Container(
      width: mq.width * .131,
      height: mq.height * .05,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(mq.width * .02),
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
          fontSize: mq.width * .074,
          fontWeight: FontWeight.w700,
          color: AppColor.white,
        ),
      ),
    );
  }
}

void showTimerEndedBottomSheet(BuildContext context) {
  var mq = MediaQuery.of(context).size;

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(mq.width * .075),
      ),
    ),
    builder: (context) {
      return SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: mq.width * .05,
                vertical: mq.height * .03,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  MyMontserratText(
                    text: 'Bid Close',
                    fontSize: mq.width * .055,
                    color: AppColor.textColor,
                    fontWeight: FontWeight.w700,
                  ),
                  SizedBox(height: mq.height * .02),

                  SvgPicture.asset(AppSvg.alertNotify, height: mq.width * .18),
                  SizedBox(height: mq.height * .02),
                  MyMontserratText(
                    text:
                        'Bidding timer is over. Please create a new delivery to proceed',
                    fontSize: mq.width * .032,
                    color: AppColor.mainBlack,
                    fontWeight: FontWeight.w300,
                    maxLines: 2,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: mq.height * .02),
                  ReusableButton2(
                    onTap: () {
                      final controller = Get.find<BiddingController>();
                      controller.setBiddingAvailable();
                      context.pop();
                    },
                    height: mq.height * .06,
                    width: mq.width,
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
