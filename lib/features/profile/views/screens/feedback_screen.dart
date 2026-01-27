import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/features/profile/controller/feedback_screen_controller.dart';

class FeedbackScreen extends StatelessWidget {
  FeedbackScreen({super.key});
  final FeedbackScreenController controller = Get.put(
    FeedbackScreenController(),
  );

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Scaffold(
      appBar: SimpleAppbar(
        title: L10n.tr.feedback,

        leadingIcon: Icon(Icons.arrow_back),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: sizer.w(21),
                vertical: sizer.h(9),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyMontserratText(
                    text: L10n.tr.feedbackQuestion1,
                    fontSize: sizer.w(15),
                    fontWeight: FontWeight.w600,
                    color: AppColor.textBlackColor,
                  ),
                  SizedBox(height: sizer.h(9)),
                  Obx(
                    () => Row(
                      children: List.generate(5, (index) {
                        int value = index + 1;
                        return GestureDetector(
                          onTap: () => controller.q1Rating.value = value,
                          child: Container(
                            margin: EdgeInsets.symmetric(
                              horizontal: sizer.w(13),
                            ),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color:
                                  controller.q1Rating.value == value
                                      ? Colors.green
                                      : Colors.white,
                              border: Border.all(
                                color: AppColor.textfieldColor,
                              ),
                            ),
                            child: MyMontserratText(
                              text: "$value",
                              fontSize: sizer.w(17),
                              fontWeight: FontWeight.w600,
                              color:
                                  controller.q1Rating.value == value
                                      ? AppColor.white
                                      : AppColor.textBlackColor,
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  SizedBox(height: sizer.h(18)),

                  MyMontserratText(
                    text: L10n.tr.feedbackQuestion2,
                    fontSize: sizer.w(15),
                    fontWeight: FontWeight.w600,
                    color: AppColor.textBlackColor,
                  ),
                  SizedBox(height: sizer.h(9)),
                  Obx(
                    () => Row(
                      children: [
                        ElevatedButton(
                          onPressed: () => controller.chatHelpful.value = true,
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                              side: BorderSide(color: AppColor.textfieldColor),
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: sizer.w(9),
                              vertical: sizer.h(9),
                            ),
                            backgroundColor:
                                controller.chatHelpful.value == true
                                    ? Colors.green
                                    : Colors.white,
                          ),
                          child: MyMontserratText(
                            text: L10n.tr.yes,
                            fontSize: sizer.w(17),
                            fontWeight: FontWeight.w500,
                            color:
                                controller.chatHelpful.value == true
                                    ? AppColor.white
                                    : AppColor.textBlackColor,
                          ),
                        ),
                        SizedBox(width: sizer.w(9)),
                        ElevatedButton(
                          onPressed: () => controller.chatHelpful.value = false,
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                              side: BorderSide(color: AppColor.textfieldColor),
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: sizer.w(9),
                              vertical: sizer.h(9),
                            ),
                            backgroundColor:
                                controller.chatHelpful.value == false
                                    ? Colors.green
                                    : Colors.white,
                          ),
                          child: MyMontserratText(
                            text: L10n.tr.no,
                            fontSize: sizer.w(17),
                            fontWeight: FontWeight.w500,
                            color:
                                controller.chatHelpful.value == false
                                    ? AppColor.white
                                    : AppColor.textBlackColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: sizer.h(28)),

                  /// Q3
                  MyMontserratText(
                    text: L10n.tr.feedbackQuestion3,
                    fontSize: sizer.w(15),
                    fontWeight: FontWeight.w600,
                    color: AppColor.textBlackColor,
                  ),
                  SizedBox(height: sizer.h(9)),
                  CustomTextField(
                    controller: controller.q3FeaturesController,
                    maxLines: 6,
                    hintText: "Input should accept up to 500 characters",
                    isNotesField: true,
                  ),

                  SizedBox(height: sizer.h(18)),

                  /// Q4
                  MyMontserratText(
                    text: L10n.tr.feedbackQuestion4,
                    fontSize: sizer.w(15),
                    fontWeight: FontWeight.w600,
                    color: AppColor.textBlackColor,
                  ),
                  SizedBox(height: sizer.h(9)),
                  Obx(
                    () => Row(
                      children: List.generate(5, (index) {
                        int value = index + 1;
                        return GestureDetector(
                          onTap: () => controller.q4Rating.value = value,
                          child: Container(
                            margin: EdgeInsets.symmetric(
                              horizontal: sizer.w(13),
                            ),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color:
                                  controller.q4Rating.value == value
                                      ? Colors.green
                                      : Colors.white,
                              border: Border.all(
                                color: AppColor.textfieldColor,
                              ),
                            ),
                            child: MyMontserratText(
                              text: "$value",
                              fontSize: sizer.w(17),
                              fontWeight: FontWeight.w600,
                              color:
                                  controller.q4Rating.value == value
                                      ? AppColor.white
                                      : AppColor.textBlackColor,
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  SizedBox(height: sizer.h(18)),

                  /// Q5
                  MyMontserratText(
                    text: L10n.tr.feedbackQuestion5,
                    fontSize: sizer.w(15),
                    fontWeight: FontWeight.w600,
                    color: AppColor.textBlackColor,
                  ),
                  SizedBox(height: sizer.h(9)),
                  CustomTextField(
                    controller: controller.q5CommentsController,
                    maxLines: 4,
                    hintText: "Input should accept up to 500 characters",
                    isNotesField: true,
                  ),
                  SizedBox(height: sizer.h(46)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
