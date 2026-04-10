import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/common/onboarding/controller/simpleonboarding_controller.dart';
import 'package:seer_app/features/common/onboarding/model/on_boarding_model.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

// ignore: must_be_immutable
class SimpleOnboardingScreen extends StatelessWidget {
  SimpleOnboardingScreen({super.key});
  SimpleOnbaordingController controller = Get.put(SimpleOnbaordingController());

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    //-----------this line for an appbar colour----------------
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );
    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: sizer.w(22),
          vertical: sizer.h(21),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: PageView.builder(
                controller: controller.pageController,
                onPageChanged: controller.onPageUpdateIndicator,

                itemCount: controller.items.length,
                itemBuilder: (context, index) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Align(
                        alignment: Alignment.center,
                        child: Obx(() {
                          final isActive =
                              controller.currentIndex.value == index;
                          return TweenAnimationBuilder<double>(
                            tween: Tween(begin: 0.0, end: isActive ? 1.0 : 0.0),
                            duration: const Duration(milliseconds: 600),
                            curve: Curves.easeOutBack,
                            builder: (context, value, child) {
                              return Opacity(
                                opacity: value.clamp(0.0, 1.0),
                                child: Transform.scale(
                                  scale: 0.7 + (0.3 * value),
                                  child: child,
                                ),
                              );
                            },
                            child: SvgPicture.asset(
                              controller.items[index].svgPath,
                              fit: BoxFit.cover,
                              alignment: Alignment.center,
                              height: sizer.h(258),
                              width: sizer.w(387),
                            ),
                          );
                        }),
                      ),
                      SizedBox(height: sizer.h(99)),
                      OnboardingInfo(
                        item: controller.items[index],
                        index: index,
                        controller: controller,
                        pageController: controller.pageController,
                        onDotClicked: (index) {
                          controller.pageController.animateToPage(
                            index,
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                      ),
                    ],
                  );
                },
              ),
            ),

            //sSizedBox(height: sizer.h(100)),
            SafeArea(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SmoothPageIndicator(
                    controller: controller.pageController,
                    count: controller.items.length,
                    onDotClicked: (index) {
                      controller.pageController.animateToPage(
                        index,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    },
                    effect: ExpandingDotsEffect(
                      dotHeight: sizer.h(11),
                      dotWidth: sizer.w(15),
                      dotColor: AppColor.primaryColor2.withAlpha(
                        (0.5 * 255).round(),
                      ),
                      activeDotColor: AppColor.primaryColor2,
                      spacing: sizer.w(4),
                    ),
                  ),
                  Obx(() {
                    final isLastPage =
                        controller.currentIndex.value ==
                        controller.items.length - 1;

                    return ReusableButton(
                      onTap: () {
                        controller.nextPage(context);
                      },
                      width: sizer.w(150),
                      borderRadius: sizer.w(25),
                      text: isLastPage ? L10n.tr.getStarted : L10n.tr.next,
                      backgroundColor: AppColor.primaryColor2,
                      textColor: AppColor.primaryColor1,
                    );
                  }),
                ],
              ),
            ),
            SizedBox(height: sizer.h(15)),
          ],
        ),
      ),
    );
  }
}

class OnboardingInfo extends StatelessWidget {
  final OnboardingItem item;
  final int index;
  final SimpleOnbaordingController controller;
  final PageController pageController;
  final int pageCount;
  final Function(int)? onDotClicked;

  const OnboardingInfo({
    super.key,
    required this.item,
    required this.index,
    required this.controller,
    required this.pageController,
    this.pageCount = 3,
    this.onDotClicked,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: sizer.w(344),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(() {
                final isActive = controller.currentIndex.value == index;
                return TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.0, end: isActive ? 1.0 : 0.0),
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeOut,
                  builder: (context, value, child) {
                    return Opacity(
                      opacity: value.clamp(0.0, 1.0),
                      child: Transform.translate(
                        offset: Offset(0, 20 * (1 - value)),
                        child: child,
                      ),
                    );
                  },
                  child: MyMontserratText(
                    textAlign: TextAlign.start,
                    text: item.title,
                    fontSize: sizer.w(32),
                    fontWeight: FontWeight.w500,
                    color: AppColor.textColor,
                    maxLines: 2,
                  ),
                );
              }),
            ],
          ),
        ),
        SizedBox(height: sizer.w(8)),

        Obx(() {
          final isActive = controller.currentIndex.value == index;
          return TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: isActive ? 1.0 : 0.0),
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeOut,
            builder: (context, value, child) {
              return Opacity(
                opacity: value.clamp(0.0, 1.0),
                child: Transform.translate(
                  offset: Offset(0, 15 * (1 - value)),
                  child: child,
                ),
              );
            },
            child: MyMontserratText(
              text: item.heading,
              fontSize: sizer.w(32),
              color: AppColor.textColor,
              fontWeight: FontWeight.w700,
              maxLines: 4,
            ),
          );
        }),
        SizedBox(height: sizer.w(12)),
        Obx(() {
          final isActive = controller.currentIndex.value == index;
          return TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: isActive ? 1.0 : 0.0),
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeOut,
            builder: (context, value, child) {
              return Opacity(
                opacity: value.clamp(0.0, 1.0),
                child: Transform.translate(
                  offset: Offset(0, 15 * (1 - value)),
                  child: child,
                ),
              );
            },
            child: MyMontserratText(
              text: item.description,
              fontSize: sizer.w(15),
              color: AppColor.textGreyColor,
              fontWeight: FontWeight.w500,
              maxLines: 4,
            ),
          );
        }),
      ],
    );
  }
}
