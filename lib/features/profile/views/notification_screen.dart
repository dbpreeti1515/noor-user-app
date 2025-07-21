import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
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
              () => Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.05,
                  vertical: height * 0.01,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MyMontserratText(
                      text: "All Notification",
                      fontSize: width * 0.04,
                      fontWeight: FontWeight.w600,
                      color: AppColor.textBlackColor,
                    ),
                    FlutterSwitch(
                      padding: 1.5,
                      width: width * .12,
                      height: width * .07,
                      toggleSize: width * .06,
                      value: controller.allNotification.value,
                      borderRadius: width * .05,
                      activeColor: AppColor.primaryColor2,
                      inactiveColor: AppColor.textfieldColor,
                      toggleColor: AppColor.white,
                      onToggle:
                          (value) => controller.allNotification.value = value,
                      showOnOff: false,
                    ),
                  ],
                ),
              ),
            ),

            Obx(
              () => Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.05,
                  vertical: height * 0.02,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MyMontserratText(
                            text: "Chat Notifications",
                            fontSize: width * 0.04,
                            fontWeight: FontWeight.w600,
                            color: AppColor.textBlackColor,
                          ),
                          SizedBox(height: 4),
                          MyMontserratText(
                            text:
                                "Receive notifications when a new message arrives.",
                            fontSize: width * 0.03,
                            fontWeight: FontWeight.w500,
                            color: AppColor.textGreyColor,
                          ),
                        ],
                      ),
                    ),
                    FlutterSwitch(
                      padding: 1.5,
                      width: width * .12,
                      height: width * .07,
                      toggleSize: width * .06,
                      value: controller.chatNotification.value,
                      borderRadius: width * .05,
                      activeColor: AppColor.primaryColor2,
                      inactiveColor: AppColor.textfieldColor,
                      toggleColor: AppColor.white,
                      onToggle:
                          (value) => controller.chatNotification.value = value,
                      showOnOff: false,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
