import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/time_formatter/time_input_field_controller.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class TimeInputField extends StatelessWidget {
  final String title;
  final TextEditingController? controller;
  final String? Function(String?)? validator;

  const TimeInputField({
    super.key,
    required this.title,
    this.controller,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    final TimeInputController timeController = Get.put(TimeInputController());
    final sizer = AppSizer(context);

    return FormField<String>(
      validator: validator,
      initialValue: controller?.text,
      builder: (FormFieldState<String> field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyMontserratText(
              text: title,
              fontSize: sizer.w(15),
              fontWeight: FontWeight.w600,
              color: AppColor.textColor,
            ),
            SizedBox(height: sizer.h(9)),
            Obx(() {
              final String selectedText =
                  timeController.selectedTime.value == null
                      ? (controller?.text.isNotEmpty == true
                          ? controller!.text
                          : "12:00 PM")
                      : timeController.formattedTime;

              return GestureDetector(
                onTap: () async {
                  await timeController.pickTime(
                    context,
                    textController: controller,
                  );
                  field.didChange(controller?.text);
                },
                child: Container(
                  height: sizer.h(56),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color:
                          field.hasError
                              ? AppColor.redIcon
                              : AppColor.textfieldColor,
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(sizer.w(10)),
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: sizer.w(10)),

                        child: Icon(
                          Icons.access_time,
                          size: 20,
                          color:
                              field.hasError
                                  ? AppColor.redIcon
                                  : AppColor.borderColor,
                        ),
                      ),
                      SizedBox(width: sizer.w(4)),
                      MyMontserratText(
                        text: selectedText,
                        color:
                            (timeController.selectedTime.value == null &&
                                    controller?.text.isEmpty == true)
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
            if (field.hasError)
              Padding(
                padding: EdgeInsets.only(top: sizer.w(4), left: sizer.w(14)),
                child: Text(
                  field.errorText ?? '',
                  style: TextStyle(
                    color: AppColor.redAlert,
                    fontSize: sizer.w(12),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
