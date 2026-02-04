import 'dart:developer';
import 'package:get/get.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/data/services/location_service.dart';

class LocationController extends GetxController {
  var isLoading = false.obs;
  var address = ''.obs;
  var latitude = 0.0.obs;
  var longitude = 0.0.obs;

  @override
  void onInit() {
    fetchLocation();
    super.onInit();
  }

  Future<void> fetchLocation() async {
    try {
      isLoading.value = true;

      final position = await LocationService.getCurrentPosition();
      latitude.value = position.latitude;
      longitude.value = position.longitude;

      address.value = await LocationService.getAddressFromLatLng(
        position.latitude,
        position.longitude,
      );
    } catch (e) {
      log(e.toString());
      address.value = L10n.tr.locationNotFound;
    } finally {
      isLoading.value = false;
    }
  }
}
