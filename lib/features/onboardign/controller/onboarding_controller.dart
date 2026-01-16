import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class OnbaordingController extends GetxController {
  //---------------variables/cont/list----------------
  Rx<int> currentIndex = 0.obs;
  final PageController pageController = PageController();

  List<String> heading = [
    L10n.tr.onboardingHeading1_1,
    L10n.tr.onboardingHeading1_2,
    L10n.tr.onboardingHeading1_3,
  ];

  List<String> heading2 = [
    L10n.tr.onboardingHeading2_1,
    L10n.tr.onboardingHeading2_2,
    L10n.tr.onboardingHeading2_3,
  ];

  List<String> description = [
    L10n.tr.onboardingDesc1,
    L10n.tr.onboardingDesc2,
    L10n.tr.onboardingDesc3,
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
