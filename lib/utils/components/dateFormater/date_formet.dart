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
  final TextEditingController? controller;

  DateInputField({
    super.key,
    required this.hintText,
    required this.title,
    this.width,
    this.validator,
    this.controller,
  });

  final DateInputController dateController = Get.put(DateInputController());

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    final focusNode = FocusNode();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyMontserratText(
          text: title,
          fontSize: mq.width * .03,
          fontWeight: FontWeight.w600,
          color: AppColor.textBlackColor,
        ),

        SizedBox(height: mq.height * .01),
        Obx(() {
          final _ = dateController.isValidDOB.value;
          return Container(
            width: width ?? double.infinity,
            height: mq.height * .055,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColor.borderColor, width: 1.5),
            ),
            child: TextFormField(
              controller: controller ?? dateController.textEditingController,
              focusNode: focusNode,
              validator: validator,
              keyboardType: TextInputType.number,
              onChanged: (value) => dateController.formatDate(value),
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: const TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                prefixIcon: IconButton(
                  icon: Icon(
                    Icons.calendar_month_outlined,
                    color: AppColor.borderColor,
                  ),
                  onPressed: () => dateController.selectDate(context),
                ),
              ),
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
          );
        }),
      ],
    );
  }
}


// import 'package:intl/intl.dart';

// String formatDate(String dateStr) {
//   try {
//     DateTime date = DateTime.parse(dateStr);
//     return DateFormat('MMMM dd, yyyy').format(date);
//   } catch (e) {
//     // Return an error message or empty string in case of invalid format
//     return 'Invalid date';
//   }
// }


