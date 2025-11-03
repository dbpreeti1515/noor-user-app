import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/utils/components/dateFormater/date_input_controller.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class DateInputField extends StatelessWidget {
  final String hintText;
  final String title;
  final double? width;
  final String? Function(String?)? validator;
  final DateInputController controller;

  const DateInputField({
    super.key,
    required this.hintText,
    required this.title,
    required this.controller,
    this.width,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyMontserratText(
          text: title,
          fontSize: mq.width * .035,
          fontWeight: FontWeight.w600,
          color: AppColor.textBlackColor,
        ),
        SizedBox(height: mq.height * .01),
        Obx(() {
          final _ = controller.isValidDOB.value;
          return Container(
            width: width ?? double.infinity,
            height: mq.height * .06,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(mq.width * .023),
              border: Border.all(color: AppColor.textfieldColor, width: 1.5),
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => controller.selectDate(context),
                  icon: Icon(
                    Icons.calendar_month_outlined,
                    color: AppColor.borderColor,
                  ),
                ),
                Expanded(
                  child: TextFormField(
                    readOnly: true,
                    controller: controller.textEditingController,
                    cursorColor: AppColor.borderColor,
                    validator: validator,
                    onChanged: (value) => controller.formatDate(value),
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: mq.width * 0.034,
                      fontWeight: FontWeight.w500,
                    ),
                    decoration: InputDecoration(
                      hintText: hintText,
                      hintStyle: TextStyle(
                        color: AppColor.textGrey,
                        fontSize: mq.width * .034,
                        fontWeight: FontWeight.w400,
                      ),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(
                        vertical: mq.height * .018,
                        horizontal: 4,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}
