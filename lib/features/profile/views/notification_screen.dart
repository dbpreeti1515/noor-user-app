import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_strings.dart';
import 'package:seer_app/features/profile/controller/notifcation_screen_controller.dart';

class NotificationScreen extends StatelessWidget {
  NotificationScreen({super.key});
  final NotificationScreenController controller = Get.put(
    NotificationScreenController(),
  );

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    return Scaffold(
      appBar: SimpleAppbar(
        title: AppStrings.notification,
        onTap: () {
          context.pop();
        },
        leadingIcon: Icon(Icons.arrow_back),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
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
