import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class TimeInputController extends GetxController {
  Rx<TimeOfDay?> selectedTime = Rx<TimeOfDay?>(null);

  Future<void> pickTime(
    BuildContext context, {
    TextEditingController? textController,
  }) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedTime.value ?? TimeOfDay.now(),

      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            timePickerTheme: TimePickerThemeData(
              backgroundColor: AppColor.primaryColor1,
              hourMinuteColor: AppColor.textfieldColor,
              hourMinuteTextColor: AppColor.textBlackColor,
              dialHandColor: AppColor.primaryColor2,
              dialBackgroundColor: AppColor.bgColor,
              entryModeIconColor: AppColor.primaryColor2,
              dayPeriodTextColor: WidgetStateColor.resolveWith(
                (states) =>
                    states.contains(WidgetState.selected)
                        ? AppColor.primaryColor1
                        : AppColor.textGreyColor,
              ),
              dayPeriodColor: WidgetStateColor.resolveWith(
                (states) =>
                    states.contains(WidgetState.selected)
                        ? AppColor.primaryColor2
                        : AppColor.textfieldColor,
              ),
              helpTextStyle: const TextStyle(
                color: AppColor.textBlackColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: AppColor.primaryColor2,
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      selectedTime.value = picked;
      textController?.text = formattedTime;
    }
  }

  String get formattedTime {
    if (selectedTime.value == null) {
      return '';
    }

    final now = DateTime.now();
    final dt = DateTime(
      now.year,
      now.month,
      now.day,
      selectedTime.value!.hour,
      selectedTime.value!.minute,
    );
    return DateFormat('hh:mm a').format(dt);
  }
}


