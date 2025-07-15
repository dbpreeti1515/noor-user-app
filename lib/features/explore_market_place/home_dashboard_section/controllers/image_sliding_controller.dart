// controllers/onboarding_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class ImageSlidingController extends GetxController {
  final PageController pageController = PageController();
  RxInt currentIndex = 0.obs;

  List<String> imageAssets = [
    AppSvg.sliderImage,
    AppSvg.sliderImage,
    AppSvg.sliderImage,
  ];

  void onPageChanged(int index) {
    currentIndex.value = index;
  }
}
