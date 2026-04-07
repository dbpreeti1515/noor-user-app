import 'dart:async'; // ✅ ADD THIS

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:seer_app/features/common/banner_section/controllers/banner_controller.dart';
import 'package:seer_app/utils/components/shimmer/app_shimmer_effect.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class ImageSliding extends StatefulWidget {
  const ImageSliding({super.key});

  @override
  State<ImageSliding> createState() => _ImageSlidingState();
}

class _ImageSlidingState extends State<ImageSliding> {
  final PageController _pageController = PageController();
  final RxInt currentIndex = 0.obs;

  Timer? _timer; // ✅ ADD

  @override
  void initState() {
    super.initState();

    // ✅ AUTO SLIDE TIMER
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      final controller = Get.find<BannerController>();

      if (controller.banners.isEmpty) return;

      int nextPage = currentIndex.value + 1;

      if (nextPage >= controller.banners.length) {
        nextPage = 0;
      }

      _pageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); // ✅ IMPORTANT
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BannerController>();
    final sizer = AppSizer(context);

    return Obx(() {
      if (controller.isLoading.value && controller.banners.isEmpty) {
        return AppShimerEffect.buildBannerShimmer(context);
      }

      if (controller.banners.isEmpty) {
        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(sizer.w(10)),
            color: Colors.grey.shade100,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.image_not_supported_outlined,
                size: sizer.w(40),
                color: Colors.grey,
              ),
              SizedBox(height: sizer.h(10)),
              MyMontserratText(
                text: L10n.tr.noBannersAvailable,
                fontSize: sizer.w(12),
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
        );
      }
      final images = controller.banners;

      return Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) => currentIndex.value = index,
              itemCount: images.length,
              itemBuilder: (context, index) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(sizer.w(10)),
                    child: CachedNetworkImage(
                      imageUrl: images[index],
                      fit: BoxFit.cover,
                      placeholder:
                          (_, __) =>
                              AppShimerEffect.buildBannerShimmer(context),
                      errorWidget:
                          (_, __, ___) =>
                              const Icon(Icons.image_not_supported_outlined),
                    ),
                  ),
                );
              },
            ),
          ),

          SizedBox(height: sizer.h(10)),

          Obx(
            () => AnimatedSmoothIndicator(
              // ✅ BETTER INDICATOR
              activeIndex: currentIndex.value,
              count: images.length,
              effect: const WormEffect(
                dotHeight: 10,
                dotWidth: 10,
                activeDotColor: AppColor.greenText,
              ),
            ),
          ),
        ],
      );
    });
  }
}





