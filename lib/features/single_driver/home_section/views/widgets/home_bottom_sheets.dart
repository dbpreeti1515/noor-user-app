import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class HomeBottomSheets {
  static void showNoBidBottomSheet(BuildContext context) {
    final sizer = AppSizer(context);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      sheetAnimationStyle: AnimationStyle(
        duration: Duration(milliseconds: 500),
        reverseDuration: Duration(milliseconds: 500),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(sizer.w(25))),
      ),
      builder: (context) {
        return Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: sizer.w(19),
            vertical: sizer.h(40),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              MyMontserratText(
                text: L10n.tr.sd_sorryYouWonT,
                fontSize: sizer.w(23),
                color: AppColor.black,
                maxLines: 1,
              ),
              SizedBox(height: sizer.h(25)),
              SvgPicture.asset(AppSvg.alertNotify),
              SizedBox(height: sizer.h(25)),
              SafeArea(
                child: MyMontserratText(
                  text: L10n.tr.sd_participateInOtherBids,
                  fontSize: sizer.w(14),
                  color: AppColor.mainBlack,
                  textAlign: TextAlign.center,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}











