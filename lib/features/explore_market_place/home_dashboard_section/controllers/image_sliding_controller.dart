import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class ImageSlidingController extends GetxController {
  final PageController pageController = PageController();
  RxInt currentIndex = 0.obs;
  Timer? _timer;

  List<String> imageAssets = [
    AppSvg.sliderImage,
    AppSvg.sliderImage,
    AppSvg.sliderImage,
  ];

  @override
  void onInit() {
    super.onInit();
    _startAutoPlay();
  }

  void _startAutoPlay() {
    _timer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (pageController.hasClients) {
        int nextPage = (currentIndex.value + 1) % imageAssets.length;
        pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  void onPageChanged(int index) {
    currentIndex.value = index;
  }

  @override
  void onClose() {
    _timer?.cancel();
    pageController.dispose();
    super.onClose();
  }
}
