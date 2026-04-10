import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/common/onboarding/model/on_boarding_model.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class SimpleOnbaordingController extends GetxController {
  //---------------variables/cont/list----------------
  Rx<int> currentIndex = 0.obs;
  final PageController pageController = PageController();

  final List<OnboardingItem> items = [
    OnboardingItem(
      title: L10n.tr.onboardingHeading1_1,
      heading: L10n.tr.onboardingHeading2_1,
      description: L10n.tr.onboardingDesc1,
      svgPath: "assets/svgs/Onboarding_1.svg",
    ),
    OnboardingItem(
      title: L10n.tr.onboardingHeading1_2,
      heading: L10n.tr.onboardingHeading2_2,
      description: L10n.tr.onboardingDesc2,
      svgPath: "assets/svgs/Onboarding_2.svg",
    ),
    OnboardingItem(
      title: L10n.tr.onboardingHeading1_3,
      heading: L10n.tr.onboardingHeading2_3,
      description: L10n.tr.onboardingDesc3,
      svgPath: "assets/svgs/Onboarding_3.svg",
    ),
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
    if (currentIndex.value < items.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      //ashuuuuuuu this replacenamed use for replace old screen with new screen
      context.pushReplacementNamed(RouteConstants.animationOnboarding);
    }
  }
}
