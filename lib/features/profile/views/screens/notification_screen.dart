import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/features/profile/controller/notifcation_screen_controller.dart';

class NotificationScreen extends StatelessWidget {
  NotificationScreen({super.key});

  final controller = Get.put(NotificationScreenController());

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return Scaffold(
      appBar: SimpleAppbar(
        title: L10n.tr.notification,
        leadingIcon: Icon(Icons.arrow_back),
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: sizer.w(20),
          vertical: sizer.h(16),
        ),
        children: [
          /// 🔔 Permission Info Banner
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
                      text: L10n.tr.enableNotifications,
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
              title: L10n.tr.allNotification,
              subtitle: '',
              value: controller.allNotification.value,
              onChanged:
                  controller.isNotificationPermissionGranted.value &&
                          !controller.isUpdatingAllNotification.value
                      ? controller.toggleAllNotification
                      : null,
              isLoading: controller.isUpdatingAllNotification.value,
              sizer: sizer,
            ),
          ),

          SizedBox(height: sizer.h(16)),

          Obx(
            () => _NotificationTile(
              title: L10n.tr.chatNotifications,
              subtitle: L10n.tr.chatNotificationDescription,
              value: controller.chatNotification.value,
              onChanged:
                  controller.isNotificationPermissionGranted.value &&
                          !controller.isUpdatingChatNotification.value
                      ? controller.toggleChatNotification
                      : null,
              sizer: sizer,
            ),
          ),
        ],
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final void Function(bool)? onChanged;
  final bool value;
  final bool? isLoading;
  final AppSizer sizer;

  const _NotificationTile({
    required this.title,
    required this.subtitle,
    required this.onChanged,
    required this.sizer,
    required this.value,
    this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyMontserratText(
                text: title,
                fontWeight: FontWeight.w700,
                color: AppColor.black,
                fontSize: sizer.w(14),
              ),
              SizedBox(height: sizer.h(6)),
              MyMontserratText(
                text: subtitle,
                color: AppColor.grey,
                fontSize: sizer.w(12),
                fontWeight: FontWeight.w400,
              ),
            ],
          ),
        ),

        Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: AppColor.primaryColor2,
        ),
      ],
    );
  }
}
