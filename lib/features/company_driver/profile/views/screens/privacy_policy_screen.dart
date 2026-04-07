import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:seer_app/features/company_driver/profile/controller/cms_controller.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/constants/app_json.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CmsController controller = Get.put(CmsController());
    final sizer = AppSizer(context);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.loadPrivacyPolicy();
    });
    return Scaffold(
      appBar: SimpleAppbar(
        title: L10n.tr.dr_privacyPolicy,
        leadingIcon: Icon(Icons.arrow_back),
      ),
      backgroundColor: AppColor.primaryColor1,
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(
            child: CircularProgressIndicator(color: AppColor.greenText),
          );
        }
        if (controller.cmsPrivacyPolicyData.value.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Lottie.asset(AppJson.noData, height: sizer.w(300)),
                MyMontserratText(
                  text: L10n.tr.dr_privacyPolicyNotFound,
                  fontSize: sizer.w(17),
                  fontWeight: FontWeight.w500,
                  color: AppColor.textBlackColor,
                ),
                GestureDetector(
                  onTap: () {
                    controller.loadPrivacyPolicy();
                  },
                  child: MyMontserratText(
                    text: L10n.tr.dr_retry,
                    fontSize: sizer.w(17),
                    fontWeight: FontWeight.w600,
                    color: AppColor.greenText,
                  ),
                ),
              ],
            ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
          );
        }
        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: sizer.w(15),
            vertical: sizer.h(16),
          ),
          child: SafeArea(
            child: Html(
              data: controller.cmsPrivacyPolicyData.value,
            ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
          ),
        );
      }),
    );
  }
}













