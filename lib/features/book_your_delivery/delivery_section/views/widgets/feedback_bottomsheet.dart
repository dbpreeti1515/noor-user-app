import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

void showCustomBottomSheet(
  BuildContext context, {
  required TextEditingController controller,
  double initialRating = 0.0,
  Function(double)? onRatingUpdate,
  Function()? onSendTap,
}) {
  final sizer = AppSizer(context);

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(sizer.w(32))),
    ),
    sheetAnimationStyle: AnimationStyle(
      duration: Duration(milliseconds: 500),
      reverseDuration: Duration(milliseconds: 500),
    ),
    builder: (context) {
      final sizer = AppSizer(context);
      return SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: sizer.w(21),
                vertical: sizer.h(28),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  MyMontserratText(
                    text: L10n.tr.shareYourFeedback,
                    fontSize: sizer.w(20),
                    color: AppColor.black,
                    textAlign: TextAlign.center,
                    fontWeight: FontWeight.w600,
                  ),

                  MyMontserratText(
                    text:
                        L10n
                            .tr
                            .pleaseTakeAMomentToRateYourExperienceAndProvideFeedbackAboutTheDriver,
                    fontSize: sizer.w(14),
                    color: AppColor.textGreyColor2,
                    textAlign: TextAlign.center,
                    fontWeight: FontWeight.w400,
                  ),
                  SizedBox(height: sizer.h(19)),

                  RatingBar.builder(
                    initialRating: initialRating,
                    minRating: 1,
                    itemPadding: EdgeInsets.all(sizer.w(6)),
                    direction: Axis.horizontal,
                    allowHalfRating: false,
                    itemCount: 5,
                    unratedColor: AppColor.ratingIcon,
                    itemBuilder:
                        (context, _) => SvgPicture.asset(
                          AppSvg.ratingStar,
                          colorFilter: ColorFilter.mode(
                            AppColor.hightlightIcon,
                            BlendMode.srcIn,
                          ),
                          height: sizer.w(40),
                        ),
                    onRatingUpdate: (value) {
                      onRatingUpdate?.call(value);
                    },
                  ),

                  SizedBox(height: sizer.h(9)),
                  CustomTextField(
                    controller: controller,
                    hintText: L10n.tr.writeFeedback,
                    isNotesField: true,
                    labalFontWeight: FontWeight.w500,
                    labalText: L10n.tr.feedbackDriver,
                    maxLines: 4,
                  ),
                  SizedBox(height: sizer.h(14)),

                  ReusableButton2(
                    onTap: onSendTap,
                    height: sizer.h(56),
                    width: sizer.w(430),
                    text: L10n.tr.send,
                    isEnable: true,
                    textColor: AppColor.bgColor,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}
