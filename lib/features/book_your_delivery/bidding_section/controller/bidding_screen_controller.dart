import 'package:get/get.dart';

class BiddingController extends GetxController {
  var isBiddingAvailable = true.obs;

  void setBiddingAvailable() {
    isBiddingAvailable.value = !isBiddingAvailable.value;
  }
}
