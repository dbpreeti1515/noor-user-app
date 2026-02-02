import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/time_formatter/time_input_field_controller.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class TimeInputField extends StatelessWidget {
  final String title;
  final TextEditingController? controller;
  const TimeInputField({super.key, required this.title, this.controller});

  @override
  Widget build(BuildContext context) {
    final TimeInputController controller = Get.put(TimeInputController());
    final sizer = AppSizer(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyMontserratText(
          text: title,
          fontSize: sizer.w(15),
          fontWeight: FontWeight.w600,
          color: AppColor.textColor,
        ),

        const SizedBox(height: 10),
        Obx(() {
          return GestureDetector(
            onTap: () => controller.pickTime(context),
            child: Container(
              height: sizer.h(56),
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                border: Border.all(color: AppColor.textfieldColor, width: 1.5),
                borderRadius: BorderRadius.circular(sizer.w(10)),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.access_time,
                    size: 20,
                    color: AppColor.borderColor,
                  ),
                  SizedBox(width: sizer.w(4)),
                  controller.selectedTime.value == null
                      ? MyMontserratText(
                        text: "12:00 PM",
                        fontSize: sizer.w(15),
                        fontWeight: FontWeight.w500,
                        color: AppColor.borderColor,
                      )
                      : MyMontserratText(
                        text: controller.formattedTime,
                        color: Colors.black,
                        fontSize: sizer.w(15),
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
