import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/book_your_delivery/delivery_section/controller/feedback_bottomsheet_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/customeTextField.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

void showFeedbackBottomSheet(BuildContext context) {
  final controller = Get.put(FeedbackController());
  final mq = MediaQuery.of(context).size;

  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // Important!
    backgroundColor: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(mq.width * .075),
      ),
    ),
    builder: (context) {
      return SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: mq.width * .05,
                vertical: mq.height * .03,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  MyMontserratText(
                    text: 'Share Your Feedback',
                    fontSize: mq.width * .046,
                    color: AppColor.black,
                    textAlign: TextAlign.center,
                    fontWeight: FontWeight.w600,
                  ),

                  MyMontserratText(
                    text:
                        "Please take a moment to rate your experience\nand provide feedback about the Driver",
                    fontSize: mq.width * .032,
                    color: AppColor.textGreyColor2,
                    textAlign: TextAlign.center,
                    fontWeight: FontWeight.w400,
                  ),
                  SizedBox(height: mq.height * .02),

                  Obx(
                    () => RatingBar.builder(
                      initialRating: controller.rating.value,
                      minRating: 1,
                      itemPadding: EdgeInsets.all(mq.width * .015),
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
                            height: mq.width * .093,
                          ),
                      onRatingUpdate: (value) {
                        controller.rating.value = value;
                      },
                    ),
                  ),

                  SizedBox(height: mq.height * .01),
                  CustomTextField(
                    controller: controller.feedbackTextController,
                    hintText: 'Write Feedback',
                    isNotesField: true,
                    textFieldHeight: mq.height * .24,
                    labalFontWeight: FontWeight.w500,
                    labalText: 'Feedback Driver',
                    maxLines: 4,
                  ),
                  SizedBox(height: mq.height * .015),

                  ReusableButton2(
                    onTap: () {
                      print(controller.feedbackTextController.text);
                      print(controller.rating.value);
                      context.pop();
                    },
                    height: mq.height * .06,
                    width: mq.width,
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
