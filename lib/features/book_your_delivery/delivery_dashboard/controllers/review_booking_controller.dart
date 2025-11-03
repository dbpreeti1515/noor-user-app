import 'package:get/get.dart';

class ReviewBookingController extends GetxController {
  RxBool showPickupDetails = false.obs;
  RxBool showDropoffDetails = false.obs;

  void togglePickup() {
    showPickupDetails.value = !showPickupDetails.value;
  }

  void toggleDropoff() {
    showDropoffDetails.value = !showDropoffDetails.value;
  }
}
