import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/views/widgets/bid_timer.dart';

class BiddingController extends GetxController {
  // ************************ Controllers ************************
  final TextEditingController cancelController = TextEditingController();

  // ************************ Rx Variables ************************
  var isBiddingAvailable = false.obs;
  RxInt minutes = 20.obs;
  RxInt seconds = 59.obs;
  Timer? _timer;

  void setBiddingAvailable() {
    isBiddingAvailable.value = !isBiddingAvailable.value;
  }

  void startTimer(BuildContext context) {
    _timer = Timer.periodic(Duration(seconds: 1), (_) {
      if (minutes.value == 0 && seconds.value == 0) {
        _timer?.cancel();
        BiddingController().setBiddingAvailable();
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
}
