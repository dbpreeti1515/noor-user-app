import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/utils/constants/app_strings.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class OnbaordingController extends GetxController {
  //---------------variables/cont/list----------------
  Rx<int> currentIndex = 0.obs;
  final PageController pageController = PageController();

  List<String> heading = [
    AppStrings.onboardingHeading1_1,
    AppStrings.onboardingHeading1_2,
    AppStrings.onboardingHeading1_3,
  ];

  List<String> heading2 = [
    AppStrings.onboardingHeading2_1,
    AppStrings.onboardingHeading2_2,
    AppStrings.onboardingHeading2_3,
  ];

  List<String> description = [
    AppStrings.onboardingDesc1,
    AppStrings.onboardingDesc2,
    AppStrings.onboardingDesc3,
  ];

  final List<String> svgList = [
    "assets/svgs/Onboarding_1.svg",
    "assets/svgs/Onboarding_2.svg",
    "assets/svgs/Onboarding_3.svg",
  ];

  void onPageUpdateIndicator(index) {
    currentIndex.value = index;
  }

  //-----------helper function---------------

  void dotNavigationClick(index) {
    currentIndex.value = index;
    pageController.jumpToPage(index);
  }

  void nextPage(BuildContext context) {
    if (currentIndex.value < svgList.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      //ashuuuuuuu this replacenamed use for replace old screen with new screen
      context.pushReplacementNamed(RouteConstants.signup);
    }
  }
}
