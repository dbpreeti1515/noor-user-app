import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/components/empty_state/empty_state_widget.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_json.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/components/shimmer/app_shimmer_effect.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:get/get.dart';
import 'package:seer_app/features/common/notification/controller/notification_controller.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final controller = Get.put(NotificationController());

    return Scaffold(
      backgroundColor: AppColor.bgColor,
      appBar: SimpleAppbar(
        title: L10n.tr.notification,
        leadingIcon: InkWell(
          onTap: () => Navigator.pop(context),
          child: Icon(Icons.arrow_back),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value && controller.notificationList.isEmpty) {
          return AppShimerEffect.buildNotificationShimmer(context);
        }

        if (controller.notificationList.isEmpty) {
          return Center(
            child: EmptyStateWidget(
              iconPath: AppSvg.alertNotify,
              title: L10n.tr.noNotification,
              description: L10n.tr.noNotificationDescription,
            ),
          );
        }

        return SmartRefresher(
          controller: controller.refreshController,
          enablePullDown: true,
          enablePullUp: false,
          onRefresh: controller.onRefresh,
          header: CustomHeader(
            height: 90,
            builder: (context, mode) {
              return Center(
                child: Lottie.asset(AppJson.refreshTruck, height: 70),
              );
            },
          ),
          child: ListView.separated(
            padding: EdgeInsets.all(sizer.w(16)),
            physics: const BouncingScrollPhysics(),
            itemCount: controller.notificationList.length,
            separatorBuilder: (context, index) => SizedBox(height: sizer.h(12)),
            itemBuilder: (context, index) {
              final notification = controller.notificationList[index];
              return Container(
                padding: EdgeInsets.all(sizer.w(12)),
                decoration: BoxDecoration(
                  color: AppColor.white,
                  borderRadius: BorderRadius.circular(sizer.w(12)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.all(sizer.w(10)),
                      decoration: BoxDecoration(
                        color: AppColor.greenText.withValues(alpha: .1),
                        shape: BoxShape.circle,
                      ),
                      child: SvgPicture.asset(
                        notification.icon,
                        width: sizer.w(24),
                        height: sizer.w(24),
                      ),
                    ),
                    SizedBox(width: sizer.w(12)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: MyMontserratText(
                                  text: notification.title,
                                  fontWeight: FontWeight.w600,
                                  fontSize: sizer.w(14),
                                  color: AppColor.shelterBlack,
                                ),
                              ),
                              MyMontserratText(
                                text: notification.time,
                                fontSize: sizer.w(10),
                                color: AppColor.textGrey,
                                fontWeight: FontWeight.w500,
                              ),
                            ],
                          ),
                          SizedBox(height: sizer.h(4)),
                          MyMontserratText(
                            text: notification.description,
                            fontSize: sizer.w(12),
                            color: AppColor.textGrey,
                            fontWeight: FontWeight.w500,
                            maxLines: 2,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0);
            },
          ),
        );
      }),
    );
  }
}
