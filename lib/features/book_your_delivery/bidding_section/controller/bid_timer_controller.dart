import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:async';

import 'package:seer_app/features/book_your_delivery/bidding_section/views/widgets/bid_timer.dart';

class BidTimerController extends GetxController {
  final BuildContext context;
  BidTimerController(this.context);
  RxInt minutes = 20.obs;
  RxInt seconds = 59.obs;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }

  void startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (_) {
      if (minutes.value == 0 && seconds.value == 0) {
        _timer?.cancel();
        showTimerEndedBottomSheet(context);
      } else {
        if (seconds.value == 0) {
          minutes.value--;
          seconds.value = 59;
        } else {
          seconds.value--;
        }
      }
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
