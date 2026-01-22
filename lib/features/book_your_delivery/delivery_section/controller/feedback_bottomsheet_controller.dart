import 'package:get/get.dart';
import 'package:flutter/material.dart';

class FeedbackController extends GetxController {
  var rating = 0.0.obs;
  TextEditingController feedbackTextController = TextEditingController();

  void submitFeedback() {
    final text = feedbackTextController.text;
    final star = rating.value;

    debugPrint('Rating: $star');
    debugPrint('Feedback: $text');

    Get.back(); // Close bottom sheet
    Get.snackbar("Thank You!", "Your feedback has been submitted.");
  }

  @override
  void onClose() {
    feedbackTextController.dispose();
    super.onClose();
  }
}
