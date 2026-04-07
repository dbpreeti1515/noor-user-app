import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class DateInputController extends GetxController {
  final TextEditingController textEditingController = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    textEditingController.dispose();
  }

  final RxString _currentFocusedFieldId = ''.obs;
  RxBool isValidDOB = true.obs;

  String formatDate(String value) {
    // Remove non-digit characters
    String digitsOnly = value.replaceAll(RegExp(r'\D'), '');
    String formatted = '';
    final oldCursorPosition = textEditingController.selection.baseOffset;

    // Apply formatting
    if (digitsOnly.isNotEmpty) {
      formatted += digitsOnly.substring(0, digitsOnly.length.clamp(0, 2));
    }
    if (digitsOnly.length >= 3) {
      formatted += '-${digitsOnly.substring(2, digitsOnly.length.clamp(2, 4))}';
    }
    if (digitsOnly.length >= 5) {
      formatted += '-${digitsOnly.substring(4, digitsOnly.length.clamp(4, 8))}';
    }

    textEditingController.text = formatted;

    int newCursorPosition = oldCursorPosition;
    if (formatted.length > oldCursorPosition &&
        formatted[oldCursorPosition - 1] == '-') {
      newCursorPosition++;
    }
    textEditingController.selection = TextSelection.collapsed(
      offset: newCursorPosition.clamp(0, formatted.length),
    );

    if (formatted.length == 10) {
      try {
        DateFormat('dd-MM-yyyy').parseStrict(formatted);
        isValidDOB.value = true;
      } catch (e) {
        isValidDOB.value = false;
      }
    } else {
      isValidDOB.value = false;
    }

    return formatted;
  }

  Future<void> selectDate(
    BuildContext context, {
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
  }) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: firstDate ?? DateTime.now(),
      lastDate: lastDate ?? DateTime(3000),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
            primaryColor: const Color(0xFF063434),
            cardColor: AppColor.greenText,
            colorScheme: const ColorScheme.light(primary: AppColor.greenText),
            dialogTheme: DialogThemeData(
              backgroundColor: const Color(0xFFE0F7FA),
            ),
          ),
          child: child ?? Container(),
        );
      },
    );

    if (picked != null) {
      textEditingController.text =
          '${picked.day.toString().padLeft(2, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.year}';
    }
  }

  void requestFocus(String uniqueTextInputFieldId) {
    _currentFocusedFieldId.value = uniqueTextInputFieldId;
  }

  void removeFocus() {
    _currentFocusedFieldId.value = '';
  }

  bool isFieldFocused(String uniqueTextInputFieldId) {
    return _currentFocusedFieldId.value == uniqueTextInputFieldId;
  }
}


