import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/onboardign/controller/onboarding_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

// ignore: must_be_immutable
class OnboardingScreen extends StatelessWidget {
  OnboardingScreen({super.key});
  OnbaordingController controller = Get.put(OnbaordingController());

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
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
          horizontal: width * 0.05,
          vertical: height * 0.05,
        ),
        child: Obx(
          () => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: PageView.builder(
                  controller: controller.pageController,
                  onPageChanged: controller.onPageUpdateIndicator,
                  itemCount: controller.heading.length,
                  itemBuilder: (context, index) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: height * 0.01,
                          ),
                          child: SvgPicture.asset(
                            controller.svgList[index],
                            fit: BoxFit.cover,
                            alignment: Alignment.center,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              OnboardingInfo(
                title: controller.heading[controller.currentIndex.value],
                title2: controller.heading2[controller.currentIndex.value],
                description:
                    controller.description[controller.currentIndex.value],
                pageController: controller.pageController,
                pageCount: controller.heading2.length,
                onDotClicked: (index) {
                  controller.pageController.animateToPage(
                    index,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OnboardingInfo extends StatelessWidget {
  final String title;
  final String title2;
  final String description;

  final PageController pageController;
  final int pageCount;
  final Function(int)? onDotClicked;

  const OnboardingInfo({
    super.key,
    required this.title,
    required this.title2,
    required this.description,
    required this.pageController,
    this.pageCount = 3,
    this.onDotClicked,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final controller = Get.find<OnbaordingController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: width * 0.8,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyMontserratText(
                textAlign: TextAlign.start,
                text: title,
                fontSize: width * 0.065,
                fontWeight: FontWeight.w500,
                color: AppColor.textBlackColor,
              ),
              MyMontserratText(
                text: title2,
                fontSize: width * 0.06,
                fontWeight: FontWeight.w700,
                color: AppColor.textBlackColor,
              ),
            ],
          ),
        ),
        SizedBox(height: height * 0.02),
        Text(
          description,
          textAlign: TextAlign.start,
          style: GoogleFonts.montserrat(
            fontSize: width * 0.04,
            fontWeight: FontWeight.w500,
            color: AppColor.textGreyColor,
          ),
        ),
        SizedBox(height: height * 0.05),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SmoothPageIndicator(
              controller: pageController,
              count: pageCount,
              onDotClicked: onDotClicked,
              effect: ExpandingDotsEffect(
                dotHeight: height * 0.012,
                dotWidth: width * 0.035,
                dotColor: AppColor.primaryColor2.withAlpha((0.5 * 255).round()),
                activeDotColor: AppColor.primaryColor2,
                spacing: width * 0.02,
              ),
            ),
            Obx(() {
              final isLastPage = controller.currentIndex.value == pageCount - 1;

              return ReusableButton(
                onTap: () {
                  controller.nextPage(context);
                },
                height: width * 0.11,
                width: width * 0.34,
                text: isLastPage ? L10n.tr.getStarted : L10n.tr.next,
                backgroundColor: AppColor.primaryColor2,
                textColor: AppColor.primaryColor1,
                borderRadius: 50.0,
              );
            }),
          ],
        ),
        SizedBox(height: height * 0.05),
      ],
    );
  }
}
