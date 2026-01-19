import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/onboardign/controller/animation_onboarding_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:video_player/video_player.dart';

class AnimationOnboarding extends StatelessWidget {
  const AnimationOnboarding({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AnimationOnboardingController());
    final sizer = AppSizer(context);
    return Scaffold(
      body: Stack(
        children: [
          Obx(() {
            if (controller.isInitialized.value) {
              return SizedBox.expand(
                child: FittedBox(
                  fit: BoxFit.cover,
                  child: SizedBox(
                    width: controller.videoController.value.size.width,
                    height: controller.videoController.value.size.height,
                    child: VideoPlayer(controller.videoController),
                  ),
                ),
              );
            } else {
              return const Center(child: CircularProgressIndicator());
            }
          }),

          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withAlpha(51), // 0.2 * 255
                  Colors.black.withAlpha(153), // 0.6 * 255
                ],
              ),
            ),
          ),

          // Content
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: sizer.w(24),
                vertical: sizer.h(20),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  MyMontserratText(
                    text: L10n.tr.logisticPartnerTitle,
                    fontSize: sizer.w(32),
                    fontWeight: FontWeight.w700,
                    color: AppColor.primaryColor1,
                  ),

                  SizedBox(height: sizer.w(12)),
                  MyMontserratText(
                    text: L10n.tr.logisticPartnerSubtitle,
                    fontSize: sizer.w(15),
                    fontWeight: FontWeight.w400,
                    color: AppColor.primaryColor1,
                  ),

                  SizedBox(height: sizer.w(50)),
                  ReusableButton2(
                    onTap: () {
                      context.goNamed(RouteConstants.onboarding);
                      controller.videoController.dispose();
                    },
                    text: L10n.tr.getStarted,
                    textColor: AppColor.white,
                    borderRadius: sizer.w(8),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
