import 'package:flutter/material.dart';
import 'package:seer_app/utils/components/date_formatter/date_input_controller.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class DateInputField extends StatelessWidget {
  final String hintText;
  final String title;
  final double? width;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final String? Function(String?)? validator;
  final DateInputController controller;

  const DateInputField({
    super.key,
    required this.hintText,
    required this.title,
    required this.controller,
    this.width,
    this.validator,
    this.firstDate,
    this.lastDate,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return FormField<String>(
      validator: validator,
      initialValue: controller.textEditingController.text,
      builder: (FormFieldState<String> field) {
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
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () async {
                await controller.selectDate(
                  context,
                  firstDate: firstDate,
                  lastDate: lastDate,
                );
                field.didChange(controller.textEditingController.text);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                width: width ?? double.infinity,
                height: sizer.h(56),
                decoration: BoxDecoration(
                  color: AppColor.white,
                  borderRadius: BorderRadius.circular(sizer.w(10)),
                  border: Border.all(
                    color:
                        field.hasError
                            ? AppColor.redIcon
                            : AppColor.textfieldColor,
                    width: 1.5,
                  ),
                ),
                child: Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: sizer.w(10)),
                      child: Icon(
                        Icons.calendar_month_outlined,
                        color:
                            field.hasError
                                ? AppColor.redIcon
                                : AppColor.borderColor,
                      ),
                    ),
                    Expanded(
                      child: MyMontserratText(
                        text:
                            controller.textEditingController.text.isEmpty
                                ? hintText
                                : controller.textEditingController.text,
                        fontSize: sizer.w(15),
                        fontWeight: FontWeight.w500,
                        color:
                            controller.textEditingController.text.isEmpty
                                ? AppColor.textGrey
                                : AppColor.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ===== ERROR TEXT =====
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




