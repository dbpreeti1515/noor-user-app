import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/features/single_driver/home_section/controllers/bid_timer_controller.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class BidTimerWidget extends StatelessWidget {
  final String tag;

  const BidTimerWidget({super.key, required this.tag});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    final controller = Get.find<BidTimerController>(tag: tag);

    return SizedBox(
      child: Row(
        mainAxisSize: MainAxisSize.min, // Use min size
        children: [
          Obx(
            () => _AnimatedTimeBox(
              value: controller.minutes.value,
              color: AppColor.greenText,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: sizer.w(4.3)),
            child: MyMontserratText(
              text: ':',
              color: AppColor.black,
              fontSize: sizer.w(32.25),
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
      width: sizer.w(45),
      height: sizer.h(42),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(sizer.w(8.6)),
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
          fontWeight: FontWeight.w700,
          color: AppColor.white,
        ),
      ),
    );
  }
}











