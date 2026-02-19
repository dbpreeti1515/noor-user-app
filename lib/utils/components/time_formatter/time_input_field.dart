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
    final TimeInputController timeController = Get.put(TimeInputController());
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
          final String selectedText =
              timeController.selectedTime.value == null
                  ? (controller?.text.isNotEmpty == true
                      ? controller!.text
                      : "12:00 PM")
                  : timeController.formattedTime;

          return GestureDetector(
            onTap:
                () => timeController.pickTime(
                  context,
                  textController: controller,
                ),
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
                  MyMontserratText(
                    text: selectedText,
                    color:
                        timeController.selectedTime.value == null
                            ? AppColor.borderColor
                            : Colors.black,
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
