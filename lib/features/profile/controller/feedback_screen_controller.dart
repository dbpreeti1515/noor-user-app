import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class FeedbackScreenController extends GetxController {
  var isLoading = false.obs;
  RxInt q1Rating = 1.obs;
  RxBool chatHelpful = true.obs;
  TextEditingController q3FeaturesController = TextEditingController();
  RxInt q4Rating = 1.obs;
  TextEditingController q5CommentsController = TextEditingController();

  @override
  void onClose() {
    q3FeaturesController.dispose();
    q5CommentsController.dispose();
    super.onClose();
  }
}
