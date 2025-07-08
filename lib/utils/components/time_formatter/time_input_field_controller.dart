import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class TimeInputController extends GetxController {
  Rx<TimeOfDay?> selectedTime = Rx<TimeOfDay?>(null);

  void pickTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedTime.value ?? TimeOfDay.now(),
    );

    if (picked != null) {
      selectedTime.value = picked;
    }
  }

  String get formattedTime {
    if (selectedTime.value == null) {
      return ''; // no time selected yet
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
