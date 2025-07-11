import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/utils/components/appbar/custom_app_bar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_strings.dart';
import 'package:seer_app/features/profile/controller/notifcation_screen_controller.dart';

class NotificationScreen extends StatelessWidget {
  NotificationScreen({Key? key}) : super(key: key);
  final NotificationScreenController controller = Get.put(
    NotificationScreenController(),
  );

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            CustomAppBar(
              title: AppStrings.notification,
              height: height,
              width: width,
              onBack: () => context.pop(),
            ),
            SizedBox(height: height * 0.03),

            Obx(
              () => SwitchListTile(
                activeColor: AppColor.white,
                activeTrackColor: AppColor.primaryColor2,
                inactiveTrackColor: AppColor.textfieldColor,
                inactiveThumbColor: AppColor.white,
                title: MyMontserratText(
                  text: "All Notification",
                  fontSize: width * 0.04,
                  fontWeight: FontWeight.w600,
                  color: AppColor.textBlackColor,
                ),
                value: controller.allNotification.value,
                onChanged: (value) => controller.allNotification.value = value,
              ),
            ),

            Obx(
              () => SwitchListTile(
                activeColor: AppColor.white,
                activeTrackColor: AppColor.primaryColor2,
                inactiveTrackColor: AppColor.textfieldColor,
                inactiveThumbColor: AppColor.white,
                title: MyMontserratText(
                  text: "Chat Notifications",
                  fontSize: width * 0.04,
                  fontWeight: FontWeight.w600,
                  color: AppColor.textBlackColor,
                ),
                subtitle: MyMontserratText(
                  text: "Receive notifications when a new message arrives.",
                  fontSize: width * 0.03,
                  fontWeight: FontWeight.w500,
                  color: AppColor.textGreyColor,
                ),
                value: controller.chatNotification.value,
                onChanged: (value) => controller.chatNotification.value = value,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
