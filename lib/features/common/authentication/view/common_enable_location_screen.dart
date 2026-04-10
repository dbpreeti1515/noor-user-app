import 'dart:developer';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/common/authentication/controller/common_location_access_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/constants/enum.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class CommonEnableLocationScreen extends StatelessWidget {
  const CommonEnableLocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final UserPreferences prefs = UserPreferences();
    final String? role = prefs.getRoleSync();
    log("👤 Current User Role: $role");

    if (!Get.isRegistered<CommonLocationAccessController>(
      tag: 'location_controller',
    )) {
      Get.put(
        CommonLocationAccessController(),
        tag: 'location_controller',
        permanent: true,
      );
    }
    final CommonLocationAccessController controller =
        Get.find<CommonLocationAccessController>(tag: 'location_controller');
    final sizer = AppSizer(context);
    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: sizer.w(21),
          vertical: sizer.h(21),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Align(
                alignment: Alignment.center,
                child: SvgPicture.asset(
                  AppSvg.enableLocation,
                  fit: BoxFit.cover,
                  alignment: Alignment.center,
                  height: sizer.w(455),
                  width: sizer.w(387),
                ),
              ),
            ),
            MyMontserratText(
              textAlign: TextAlign.start,
              text: L10n.tr.dr_enableLocation,
              fontSize: sizer.w(32),
              fontWeight: FontWeight.w700,
              color: AppColor.textColor,
              maxLines: 1,
            ),
            SizedBox(height: sizer.h(20)),
            MyMontserratText(
              text: L10n.tr.sd_enableLocationDescription,
              fontSize: sizer.w(16),
              color: AppColor.textGreyColor,
              fontWeight: FontWeight.w500,
            ),
            SizedBox(height: sizer.h(20)),
            ReusableButton(
              onTap: () {
                controller.requestLocationPermission(context);
              },
              text: L10n.tr.dr_enable,
              backgroundColor: AppColor.primaryColor2,
              textColor: AppColor.primaryColor1,
            ),
            SizedBox(height: sizer.h(20)),
            ReusableButton(
              onTap: () {
                if (context.mounted) {
                  if (role == UserType.customer.name) {
                    context.goNamed(RouteConstants.customerhomescreen);
                  } else if (role == UserType.driver.name) {
                    context.goNamed(RouteConstants.driverbottomBar);
                  } else if (role == UserType.company_driver.name) {
                    context.goNamed(RouteConstants.companybottomBar);
                  }
                }
              },
              text: L10n.tr.dr_maybeLater,
              backgroundColor: AppColor.white,
              textColor: AppColor.greenText,
              borderSide: BorderSide(
                width: sizer.w(1),
                color: AppColor.greenText,
              ),
            ),
            SizedBox(height: sizer.h(93)),
          ],
        ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
      ),
    );
  }
}
