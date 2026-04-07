import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/constants/enum.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class CommonAccountVerificationScreen extends StatelessWidget {
  const CommonAccountVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final UserPreferences prefs = UserPreferences();
    final String? role = prefs.getRoleSync();

    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: sizer.w(22),
          vertical: sizer.h(21),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              alignment: Alignment.center,
              height: sizer.h(450),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    AppSvg.absherVerification,
                    height: sizer.h(47),
                  ),
                  SizedBox(width: sizer.w(10)),
                  MyMontserratText(
                    textAlign: TextAlign.start,
                    text: L10n.tr.verifyViaAbsher,
                    fontSize: sizer.w(24),
                    fontWeight: FontWeight.w700,
                    color: AppColor.greenText,
                    maxLines: 2,
                  ),
                ],
              ),
            ),

            MyMontserratText(
              text: L10n.tr.abshirAccountVerification,
              fontSize: sizer.w(32),
              color: AppColor.textColor,
              fontWeight: FontWeight.w700,
              maxLines: 4,
            ),

            SizedBox(height: sizer.h(12)),

            MyMontserratText(
              text:
                  L10n
                      .tr
                      .yourAccountIsCurrentlyUnderVerificationByOurTeamyouLlReceiveANotificationOnceTheProcessIsCompletePleaseCheckBackLaterForUpdates,
              fontSize: sizer.w(15),
              color: AppColor.textGreyColor,
              fontWeight: FontWeight.w500,
              maxLines: 4,
            ),
            SizedBox(height: sizer.h(60)),
            SafeArea(
              child: ReusableButton2(
                onTap: () {
                  role == UserType.customer.name
                      ? context.goNamed(RouteConstants.customerhomescreen)
                      : context.goNamed(RouteConstants.enableLocation);
                },
                isEnable: true,
                text: L10n.tr.verifyViaAbsher,
                iconImage: SvgPicture.asset(
                  AppSvg.verifyIcon,
                  fit: BoxFit.scaleDown,
                  height: sizer.h(30),
                ),
                buttonColor: AppColor.primaryColor2,
                textColor: AppColor.primaryColor1,
              ),
            ),
            SizedBox(height: sizer.h(15)),
          ],
        ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
      ),
    );
  }
}
