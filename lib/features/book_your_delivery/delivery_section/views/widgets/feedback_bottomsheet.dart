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
  var mq = MediaQuery.of(context).size;
  final controller = Get.put(FeedbackController());

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(mq.width * .075),
      ),
    ),
    builder: (context) {
      return SingleChildScrollView(
        child: Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: StatefulBuilder(
            builder: (context, setState) {
              return Padding(
                padding: EdgeInsets.only(
                  left: mq.width * .05,
                  right: mq.width * .05,
                  bottom: mq.height * 0.03,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: mq.height * .04),
                    MyMontserratText(
                      text: 'Share Your Feedback',
                      fontSize: mq.width * .046,
                      color: AppColor.black,
                      textAlign: TextAlign.center,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: mq.height * .01),
                    MyMontserratText(
                      text:
                          "Please take a moment to rate your experience\nand provide feedback about the Driver",
                      fontSize: mq.width * .032,
                      color: AppColor.textGreyColor2,
                      textAlign: TextAlign.center,
                      fontWeight: FontWeight.w400,
                    ),
                    SizedBox(height: mq.height * .015),

                    // ⭐ Rating Bar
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
                              color: AppColor.hightlightIcon,
                              height: mq.width * .093,
                            ),
                        onRatingUpdate: (value) {
                          controller.rating.value = value;
                        },
                      ),
                    ),

                    SizedBox(height: mq.height * .015),

                    // 📝 Feedback Field
                    CustomTextField(
                      controller: controller.feedbackTextController,
                      hintText: 'Write Feedback',
                      isNotesField: true,
                      textFieldHeight: mq.height * .24,
                      labalFontWeight: FontWeight.w500,
                      labalText: 'Feedback Driver',
                      maxLines: 4,
                    ),

                    // ✅ Submit Button
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: mq.width * .05),
                      child: ReusableButton2(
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
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      );
    },
  );
}

// void showFeedbackBottomSheet() {
//   final controller = Get.put(FeedbackController());

//   Get.bottomSheet(
//     Container(
//       padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
//       decoration: const BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
//       ),
//       child: SingleChildScrollView(
//         child: Column(
//           children: [
//             Container(
//               height: 5,
//               width: 40,
//               margin: const EdgeInsets.only(bottom: 16),
//               decoration: BoxDecoration(
//                 color: Colors.grey[300],
//                 borderRadius: BorderRadius.circular(10),
//               ),
//             ),
//             const Text(
//               "Share Your Feedback",
//               style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               "Please take a moment to rate your experience\nand provide feedback about the Driver",
//               textAlign: TextAlign.center,
//               style: TextStyle(color: Colors.grey[600], fontSize: 14),
//             ),
//             const SizedBox(height: 20),

//             // ⭐ Star Rating

//             const SizedBox(height: 24),

//             // 📝 TextField
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 "Feedback Driver",
//                 style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15),
//               ),
//             ),
//             const SizedBox(height: 8),
//             TextField(
//               controller: controller.feedbackTextController,
//               maxLines: 4,
//               decoration: InputDecoration(
//                 hintText: "Write Feedback",
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//             ),

//             const SizedBox(height: 20),

//             // ✅ Submit Button
//             SizedBox(
//               width: double.infinity,
//               height: 50,
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.green,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//                 onPressed: controller.submitFeedback,
//                 child: const Text(
//                   "Send",
//                   style: TextStyle(color: Colors.white),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 16),
//           ],
//         ),
//       ),
//     ),
//     isScrollControlled: true,
//   );
// }
