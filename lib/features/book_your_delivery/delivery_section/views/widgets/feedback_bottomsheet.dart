import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/book_your_delivery/delivery_section/controller/feedback_bottomsheet_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

void showFeedbackBottomSheet(BuildContext context) {
  final controller = Get.put(FeedbackController());
  final sizer = AppSizer(context);

  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // Important!
    backgroundColor: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(sizer.w(32))),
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
                    text: 'Share Your Feedback',
                    fontSize: sizer.w(20),
                    color: AppColor.black,
                    textAlign: TextAlign.center,
                    fontWeight: FontWeight.w600,
                  ),

                  MyMontserratText(
                    text:
                        "Please take a moment to rate your experience\nand provide feedback about the Driver",
                    fontSize: sizer.w(14),
                    color: AppColor.textGreyColor2,
                    textAlign: TextAlign.center,
                    fontWeight: FontWeight.w400,
                  ),
                  SizedBox(height: sizer.h(19)),

                  Obx(
                    () => RatingBar.builder(
                      initialRating: controller.rating.value,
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
                        controller.rating.value = value;
                      },
                    ),
                  ),

                  SizedBox(height: sizer.h(9)),
                  CustomTextField(
                    controller: controller.feedbackTextController,
                    hintText: 'Write Feedback',
                    isNotesField: true,
                    labalFontWeight: FontWeight.w500,
                    labalText: 'Feedback Driver',
                    maxLines: 4,
                  ),
                  SizedBox(height: sizer.h(14)),

                  ReusableButton2(
                    onTap: () {
                      debugPrint(controller.feedbackTextController.text);
                      debugPrint(controller.rating.value.toString());
                      context.pop();
                    },
                    height: sizer.h(56),
                    width: sizer.w(430),
                    text: 'Send',
                    isEnable: true,
                    textColor: AppColor.bgColor,
                    borderRadius: 10,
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
