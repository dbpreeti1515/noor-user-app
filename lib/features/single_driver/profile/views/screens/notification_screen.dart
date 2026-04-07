import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:get/get.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/single_driver/profile/controller/notifcation_screen_controller.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class NotificationScreen extends StatelessWidget {
  NotificationScreen({super.key});

  final controller = Get.put(NotificationScreenController());

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return Scaffold(
      appBar: SimpleAppbar(
        title: L10n.tr.sd_notification,
        leadingIcon: Icon(Icons.arrow_back),
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: sizer.w(20),
          vertical: sizer.h(16),
        ),
        children: [
          /// ðŸ”” Permission Info Banner
          Obx(() {
            if (controller.isNotificationPermissionGranted.value) {
              return const SizedBox.shrink();
            }

            return Container(
              padding: EdgeInsets.all(sizer.w(12)),
              margin: EdgeInsets.only(bottom: sizer.h(16)),
              decoration: BoxDecoration(
                color: AppColor.primaryColor2.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyMontserratText(
                    text:
                        L10n
                            .tr
                            .notificationsAreDisabledEnableNotificationPermissionToReceiveAlerts,
                    fontSize: sizer.w(12),
                    color: AppColor.shelterBlack,
                    fontWeight: FontWeight.w400,
                  ),
                  SizedBox(height: sizer.h(8)),
                  GestureDetector(
                    onTap: controller.openNotificationSettings,
                    child: MyMontserratText(
                      text: L10n.tr.sd_enableNotifications,
                      fontSize: sizer.w(12),
                      fontWeight: FontWeight.w700,
                      color: AppColor.primaryColor2,
                    ),
                  ),
                ],
              ),
            );
          }),

          /// Nearby Incidents
          Obx(
            () => _NotificationTile(
              title: L10n.tr.sd_allNotification,
              value: controller.allNotification.value,
              onChanged: (value) {
                controller.toggleAllNotification(value);
              },
              isLoading: controller.isUpdatingAllNotification.value,
              sizer: sizer,
            ),
          ),

          SizedBox(height: sizer.h(20)),

          Obx(
            () => _NotificationTile(
              title: L10n.tr.sd_chatNotifications,
              subtitle: L10n.tr.sd_chatNotificationDescription,
              value: controller.chatNotification.value,
              onChanged: (value) {
                controller.toggleChatNotification(value);
              },
              sizer: sizer,
            ),
          ),
        ],
      ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final void Function(bool) onChanged;
  final bool value;
  final bool? isLoading;
  final AppSizer sizer;

  const _NotificationTile({
    required this.title,
    this.subtitle,
    required this.onChanged,
    required this.sizer,
    required this.value,
    this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyMontserratText(
                text: title,
                fontWeight: FontWeight.w500,
                color: AppColor.black,
                fontSize: sizer.w(18),
              ),
              subtitle != null
                  ? SizedBox(height: sizer.h(6))
                  : const SizedBox.shrink(),
              subtitle != null
                  ? MyMontserratText(
                    text: subtitle!,
                    color: AppColor.grey,
                    fontSize: sizer.w(14),
                    fontWeight: FontWeight.w400,
                  )
                  : const SizedBox.shrink(),
            ],
          ),
        ),

        FlutterSwitch(
          padding: 1.5,
          width: sizer.w(52),
          height: sizer.w(30),
          toggleSize: sizer.w(26),
          value: value,
          borderRadius: sizer.w(21),
          activeColor: AppColor.primaryColor2,
          inactiveColor: AppColor.textfieldColor,
          toggleColor: AppColor.white,
          onToggle: onChanged,
          showOnOff: false,
        ),
        // Switch(
        //   value: value,
        //   onChanged: onChanged,
        //   activeThumbColor: AppColor.primaryColor2,
        //   padding: EdgeInsets.all(1.5),
        // ),
      ],
    );
  }
}












