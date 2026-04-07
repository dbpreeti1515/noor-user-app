import 'package:seer_app/utils/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class AccountVerificationScreen extends StatelessWidget {
  const AccountVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: sizer.w(17),
          vertical: sizer.h(21),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: sizer.h(93)),
            Expanded(
              child: Align(
                alignment: Alignment.center,
                child: SvgPicture.asset(
                  AppSvg.verificationTruck,
                  fit: BoxFit.cover,
                  alignment: Alignment.center,
                  height: sizer.w(455),
                  width: sizer.w(387),
                ),
              ),
            ),
            SizedBox(height: sizer.h(45)),
            MyMontserratText(
              textAlign: TextAlign.start,
              text: L10n.tr.dr_accountVerification,
              fontSize: sizer.w(32),
              fontWeight: FontWeight.w700,
              color: AppColor.textColor,
              maxLines: 1,
            ),
            SizedBox(height: sizer.h(10)),
            MyMontserratText(
              text: L10n.tr.dr_accountVerificationDescription,
              fontSize: sizer.w(16),
              color: AppColor.textGreyColor,
              fontWeight: FontWeight.w500,
              maxLines: 4,
            ),
            SizedBox(height: sizer.h(75)),
            ReusableButton(
              onTap: () {
                context.go(AppRouter.driverBottomBar);
              },
              text: L10n.tr.dr_okay,
              backgroundColor: AppColor.primaryColor2,
              textColor: AppColor.primaryColor1,
            ),
            SizedBox(height: sizer.h(93)),
          ],
        ),
      ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
    );
  }
}
