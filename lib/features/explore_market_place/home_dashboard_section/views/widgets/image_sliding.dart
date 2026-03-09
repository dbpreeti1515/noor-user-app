import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/controllers/image_sliding_controller.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class ImageSliding extends StatelessWidget {
  final String? tag;
  const ImageSliding({super.key, this.tag});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ImageSlidingController(), tag: tag);
    final sizer = AppSizer(context);

    return Column(
      children: [
        Expanded(
          child: PageView.builder(
            controller: controller.pageController,
            onPageChanged: controller.onPageChanged,
            itemCount: controller.imageAssets.length,
            itemBuilder: (context, index) {
              return Container(
                padding: EdgeInsets.all(sizer.w(26)),
                decoration: BoxDecoration(
                  color: AppColor.containerColor.withAlpha((.1 * 255).round()),
                  borderRadius: BorderRadius.circular(sizer.w(11)),
                ),
                width: sizer.w(150),
                child: SvgPicture.asset(controller.imageAssets[index]),
              ).animate().fade(duration: 500.ms).slideY(begin: 0.1, end: 0);
            },
          ),
        ),
        SizedBox(height: sizer.h(9)),
        Obx(() {
          final _ = controller.currentIndex.value;
          return SmoothPageIndicator(
            controller: controller.pageController,
            count: controller.imageAssets.length,
            effect: WormEffect(
              dotHeight: 10,
              dotWidth: 10,
              activeDotColor: Colors.green,
            ),
            onDotClicked: (index) {
              controller.pageController.animateToPage(
                index,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
              controller.currentIndex.value = index;
            },
          );
        }),
      ],
    );
  }
}
