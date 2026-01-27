import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:seer_app/utils/components/dateFormater/date_input_controller.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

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
    final sizer = AppSizer(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyMontserratText(
          text: title,
          fontSize: sizer.w(15),
          fontWeight: FontWeight.w600,
          color: AppColor.textBlackColor,
        ),
        SizedBox(height: sizer.h(9)),
        InkWell(
          onTap: () {
            controller.selectDate(context);
          },
          child: Container(
            width: width ?? double.infinity,
            height: sizer.h(56),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(sizer.w(10)),
              border: Border.all(color: AppColor.textfieldColor, width: 1.5),
            ),
            child: Row(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: sizer.w(10)),
                  child: Icon(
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
                    onTap: () {
                      controller.selectDate(context);
                    },
                    style: GoogleFonts.montserrat(
                      color: Colors.black,
                      fontSize: sizer.w(15),
                      fontWeight: FontWeight.w500,
                    ),
                    decoration: InputDecoration(
                      hintText: hintText,
                      hintStyle: GoogleFonts.montserrat(
                        color: AppColor.textGrey,
                        fontSize: sizer.w(15),
                        fontWeight: FontWeight.w400,
                      ),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(
                        vertical: sizer.h(17),
                        horizontal: 4,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
