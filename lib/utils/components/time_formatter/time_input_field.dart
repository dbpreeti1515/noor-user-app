import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/time_formatter/time_input_field_controller.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class TimeInputField extends StatelessWidget {
  final String title;
  final TextEditingController? controller;
  const TimeInputField({super.key, required this.title, this.controller});

  @override
  Widget build(BuildContext context) {
    final TimeInputController controller = Get.put(TimeInputController());
    var mq = MediaQuery.of(context).size;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyMontserratText(
          text: title,
          fontSize: mq.width * .035,
          fontWeight: FontWeight.w600,
          color: AppColor.textColor,
        ),

        const SizedBox(height: 10),
        Obx(() {
          return GestureDetector(
            onTap: () => controller.pickTime(context),
            child: Container(
              height: mq.height * .06,
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                border: Border.all(color: AppColor.textfieldColor, width: 1.5),
                borderRadius: BorderRadius.circular(mq.width * .023),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.access_time,
                    size: 20,
                    color: AppColor.borderColor,
                  ),
                  SizedBox(width: mq.width * .01),
                  controller.selectedTime.value == null
                      ? MyMontserratText(
                        text: "12:00 PM",
                        fontSize: mq.width * .035,
                        fontWeight: FontWeight.w500,
                        color: AppColor.borderColor,
                      )
                      : MyMontserratText(
                        text: controller.formattedTime,
                        color: Colors.black,
                        fontSize: mq.width * 0.034,
                        fontWeight: FontWeight.w500,
                      ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}
