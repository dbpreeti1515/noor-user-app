import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/common/profile_section/controller/common_language_controller.dart';
import 'package:seer_app/utils/components/alert_dialog/custom_alert_dialog.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class CommonChangeLanguageScreen extends StatelessWidget {
  CommonChangeLanguageScreen({super.key});
  final CommonLanguageController controller =
      Get.find<CommonLanguageController>();
  @override
  Widget build(BuildContext context) {
    final AppSizer sizer = AppSizer(context);
    return Scaffold(
      appBar: SimpleAppbar(
        title: L10n.tr.changeLanguage,
        leadingIcon: Icon(Icons.arrow_back),
      ),
      body: Padding(
        padding: EdgeInsets.all(sizer.w(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyMontserratText(
              text: L10n.tr.selectLanguage,
              fontSize: sizer.w(16),
              fontWeight: FontWeight.w600,
              color: AppColor.black,
            ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
            SizedBox(height: sizer.h(20)),
            Column(
              children: List.generate(
                controller.languages.length,
                (index) =>
                    _languageTile(controller.languages[index], index, context),
              ),
            ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
          ],
        ),
      ),
    );
  }

  Widget _languageTile(String label, int index, BuildContext context) {
    return Obx(() {
      AppSizer sizer = AppSizer(context);
      final isSelected = controller.selectedLanguageIndex.value == index;
      return ListTile(
        title: MyMontserratText(
          text: label,
          fontSize: sizer.w(15),
          fontWeight: FontWeight.w500,
          color: AppColor.black,
        ),
        trailing:
            isSelected
                ? const Icon(Icons.check_circle, color: AppColor.primaryColor2)
                : null,
        onTap: () {
          CustomAlertPopup.showCustomAlertPopup(
            icon: Icons.language,
            context: context,
            title: L10n.tr.changeLanguage,
            description: L10n.tr.areYouSureChangeLanguage,
            onTapText: L10n.tr.yes,
            onTap: () {
              controller.updateLanguageApi(context, index);
              context.pop();
            },
          );
        },
      );
    });
  }
}
